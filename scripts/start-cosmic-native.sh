#!/bin/sh

if [ ! -t 0 ] || [ -n "${SSH_CONNECTION:-}" ]; then
    echo "Start COSMIC from the physical console."
    exit 1
fi

if pgrep -x sway >/dev/null ||
   pgrep -x cosmic-comp >/dev/null; then
    echo "A compositor is already running."
    exit 1
fi

export PATH="$HOME/.local/bin:$PATH"
export XDG_DATA_DIRS=/usr/local/share:/usr/share
export XDG_SESSION_TYPE=wayland
export XDG_CURRENT_DESKTOP=COSMIC
export XDG_SESSION_DESKTOP=cosmic
export XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/tmp/run/user/$(id -u)}"
export XDG_CONFIG_HOME="$HOME/cosmic-kms-config"

export COSMIC_BACKEND=kms
export RUST_LOG=info
export RUST_BACKTRACE=1

MESA="$HOME/cosmic-dev/mesa-install"

export LD_LIBRARY_PATH="$MESA/lib"
export LIBGL_DRIVERS_PATH="$MESA/lib/dri"

unset DISPLAY WAYLAND_DISPLAY WAYLAND_SOCKET
unset SWAYSOCK COSMIC_SWAY_SOCKET DBUS_SESSION_BUS_ADDRESS

mkdir -p "$XDG_CONFIG_HOME"

# Preserve the preceding session logs for startup diagnostics.
for name in cosmic-native-comp cosmic-native-panel cosmic-native-bg cosmic-notifications
do
    if [ -f "$HOME/$name.log" ]; then
        mv -f "$HOME/$name.log" "$HOME/$name.log.previous"
    fi
done

exec dbus-run-session -- python3 "$HOME/start-cosmic-native.py"
