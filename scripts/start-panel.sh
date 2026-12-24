#!/bin/sh

cd "$HOME/cosmic-dev/cosmic-panel" || exit 1

export XDG_DATA_DIRS=/usr/local/share:/usr/share
export PATH="$HOME/.local/bin:$PATH"

MESA="$HOME/cosmic-dev/mesa-install"

exec dbus-run-session -- env \
    LD_LIBRARY_PATH="$MESA/lib" \
    LIBGL_DRIVERS_PATH="$MESA/lib/dri" \
    ./target/debug/cosmic-panel
