#!/usr/bin/env python3

import os
import socket
import subprocess
import signal
from pathlib import Path

home = Path.home()

env = os.environ.copy()

bus_file = Path(env["XDG_RUNTIME_DIR"]) / "cosmic-nested-session-bus"

fd = os.open(bus_file, os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o600)
with os.fdopen(fd, "w") as f:
    f.write(env["DBUS_SESSION_BUS_ADDRESS"])

panel_sock, daemon_sock = socket.socketpair()

daemon_env = env.copy()
daemon_env["DAEMON_NOTIFICATIONS_FD"] = str(daemon_sock.fileno())

panel_env = env.copy()
panel_env["PANEL_NOTIFICATIONS_FD"] = str(panel_sock.fileno())

daemon = None
panel = None

def stop(signum, frame):
    raise SystemExit(0)

signal.signal(signal.SIGTERM, stop)

try:
    with open(home / "cosmic-nested-notifications.log", "w") as log:
        daemon = subprocess.Popen(
            [str(home / ".local/bin/cosmic-notifications")],
            env=daemon_env,
            pass_fds=(daemon_sock.fileno(),),
            stdout=log,
            stderr=subprocess.STDOUT,
        )

        panel = subprocess.Popen(
            [str(home / "cosmic-dev/cosmic-panel/target/debug/cosmic-panel")],
            env=panel_env,
            pass_fds=(panel_sock.fileno(),),
        )

        daemon_sock.close()
        panel_sock.close()

        raise SystemExit(panel.wait())

finally:
    daemon_sock.close()
    panel_sock.close()

    for process in (panel, daemon):
        if process is not None and process.poll() is None:
            process.terminate()
            try:
                process.wait(timeout=3)
            except subprocess.TimeoutExpired:
                process.kill()
                process.wait()

    bus_file.unlink(missing_ok=True)
