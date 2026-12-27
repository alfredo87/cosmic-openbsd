#!/bin/sh

# Fall back to a private bus if started outside our desktop session.
if [ -z "${DBUS_SESSION_BUS_ADDRESS:-}" ]; then
    exec dbus-run-session -- sh "$0" "$@"
fi

export COSMIC_SWAY_SOCKET="${SWAYSOCK:-/tmp/run/user/$(id -u)/sway-ipc.$(id -u).$(pgrep -x sway | head -n 1).sock}"

cd "$HOME/cosmic-dev/cosmic-panel" || exit 1

export PATH="$HOME/.local/bin:$PATH"
export XDG_DATA_DIRS=/usr/local/share:/usr/share
export RUST_LOG=info,cosmic_launcher=debug
export COSMIC_LAUNCHER_KEEP_OPEN=1
export RUST_BACKTRACE=1

unset WAYLAND_DEBUG

MESA="$HOME/cosmic-dev/mesa-install"

dbus-update-activation-environment \
    WAYLAND_DISPLAY DISPLAY SWAYSOCK XDG_SESSION_TYPE \
    XDG_CURRENT_DESKTOP PATH XDG_DATA_DIRS

echo "Starting COSMIC with shared D-Bus session" > "$HOME/cosmic-panel.log"

env \
    LD_LIBRARY_PATH="$MESA/lib" \
    LIBGL_DRIVERS_PATH="$MESA/lib/dri" \
    python3 "$HOME/.local/bin/cosmic-session-openbsd.py" \
    >> "$HOME/cosmic-panel.log" 2>&1

rc=$?
echo "Panel exit status: $rc" >> "$HOME/cosmic-panel.log"
exit "$rc"
