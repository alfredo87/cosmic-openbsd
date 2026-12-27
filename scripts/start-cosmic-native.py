#!/usr/bin/env python3

import os
import re
import sys
import time
import signal
import subprocess
import socket
import tempfile
from pathlib import Path

home = Path.home()
runtime = Path(os.environ["XDG_RUNTIME_DIR"])

comp_log = home / "cosmic-native-comp.log"
panel_log = home / "cosmic-native-panel.log"

compositor = None
panel = None
background = None

def stop_signal(signum, frame):
    raise SystemExit(0)

signal.signal(signal.SIGTERM, stop_signal)

def stop_process(process):
    if process is not None and process.poll() is None:
        process.terminate()
        try:
            process.wait(timeout=8)
        except subprocess.TimeoutExpired:
            process.kill()
            process.wait()

logout_dir = tempfile.TemporaryDirectory(
    prefix="cosmic-logout-", dir=runtime
)
logout_path = Path(logout_dir.name) / "request"
logout_listener = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)

try:
    logout_listener.bind(str(logout_path))
    logout_listener.listen(1)
    logout_listener.settimeout(1)
    os.environ["COSMIC_NATIVE_LOGOUT_SOCKET"] = str(logout_path)

    with comp_log.open("w") as log:
        compositor = subprocess.Popen(
            [str(home / "cosmic-dev/cosmic-comp/target/debug/cosmic-comp")],
            stdout=log,
            stderr=subprocess.STDOUT,
        )

        deadline = time.monotonic() + 45
        display = None

        while time.monotonic() < deadline:
            if compositor.poll() is not None:
                raise RuntimeError("COSMIC compositor exited")

            contents = comp_log.read_text(errors="replace")
            match = re.search(r'Listening on "([^"]+)"', contents)

            if match:
                candidate = match.group(1)

                if ((runtime / candidate).is_socket()
                        and "Creating new wl_output" in contents):
                    display = candidate
                    break

            time.sleep(0.5)

        if display is None:
            raise RuntimeError("COSMIC display startup timed out")

        env = os.environ.copy()
        env["WAYLAND_DISPLAY"] = display

        # Supply the discovered display to D-Bus activated services.
        activation = subprocess.run(
            ["/usr/local/bin/dbus-update-activation-environment",
             "WAYLAND_DISPLAY", "XDG_CURRENT_DESKTOP",
             "XDG_SESSION_DESKTOP", "XDG_SESSION_TYPE",
             "XDG_CONFIG_HOME", "XDG_DATA_DIRS", "PATH"],
            env=env,
        )
        if activation.returncode != 0:
            print("Warning: D-Bus activation environment update failed",
                  file=sys.stderr)


        time.sleep(1)

        bg_bin = home / "cosmic-dev/cosmic-bg/target/debug/cosmic-bg"

        if bg_bin.is_file():
            with (home / "cosmic-native-bg.log").open("w") as bg_log:
                background = subprocess.Popen(
                    [str(bg_bin)],
                    env=env,
                    stdout=bg_log,
                    stderr=subprocess.STDOUT,
                )

        with panel_log.open("w") as log:
            panel = subprocess.Popen(
                [sys.executable,
                 str(home / ".local/bin/cosmic-session-openbsd.py")],
                env=env,
                stdout=log,
                stderr=subprocess.STDOUT,
            )

            while compositor.poll() is None and panel.poll() is None:
                try:
                    conn, _ = logout_listener.accept()
                except socket.timeout:
                    continue

                conn.close()
                print("Native COSMIC logout requested", flush=True)
                break

finally:
    try:
        stop_process(panel)
        stop_process(background)
        stop_process(compositor)
    finally:
        logout_listener.close()
        logout_dir.cleanup()
