#!/bin/sh

export PATH="$HOME/.local/bin:$PATH"
export XDG_DATA_DIRS=/usr/local/share:/usr/share
export XDG_SESSION_TYPE=wayland

exec dbus-run-session -- sway "$@"
