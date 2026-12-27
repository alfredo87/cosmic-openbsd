#!/bin/sh

MESA="$HOME/cosmic-dev/mesa-install"

export LD_LIBRARY_PATH="$MESA/lib"
export LIBGL_DRIVERS_PATH="$MESA/lib/dri"

export COSMIC_BACKEND=winit
export RUST_LOG=info
export RUST_BACKTRACE=1

export XDG_CONFIG_HOME="$HOME/cosmic-nested-config"
mkdir -p "$XDG_CONFIG_HOME"

unset DISPLAY

exec dbus-run-session -- \
    "$HOME/cosmic-dev/cosmic-comp/target/debug/cosmic-comp" \
    > "$HOME/cosmic-comp-runtime.log" 2>&1
