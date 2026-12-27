#!/bin/sh

gdbus call --session \
    --dest org.freedesktop.Notifications \
    --object-path /org/freedesktop/Notifications \
    --method org.freedesktop.Notifications.Notify \
    'OpenBSD' 0 '' \
    'Shared D-Bus session working!' \
    'Applications can now communicate with COSMIC services.' \
    '[]' '{}' 15000 \
    > "$HOME/shared-dbus-test.log" 2>&1
