#!/bin/sh
export COSMIC_SWAY_SOCKET="${SWAYSOCK:-/tmp/run/user/$(id -u)/sway-ipc.$(id -u).$(pgrep -x sway | head -n 1).sock}"
cd "$HOME/cosmic-dev/cosmic-panel" || exit 1

export XDG_DATA_DIRS=/usr/local/share:/usr/share
export PATH="$HOME/.local/bin:$PATH"
export RUST_LOG=info,cosmic_launcher=debug
export COSMIC_LAUNCHER_KEEP_OPEN=1
export RUST_BACKTRACE=1
unset WAYLAND_DEBUG

MESA="$HOME/cosmic-dev/mesa-install"

echo "Testing private Mesa at $MESA" > "$HOME/cosmic-panel.log"

dbus-run-session -- env \
    LD_LIBRARY_PATH="$MESA/lib" \
    LIBGL_DRIVERS_PATH="$MESA/lib/dri" \
    python3 "$HOME/.local/bin/cosmic-session-openbsd.py" >> "$HOME/cosmic-panel.log" 2>&1

rc=$?
echo "Panel exit status: $rc" >> "$HOME/cosmic-panel.log"
exit "$rc"
