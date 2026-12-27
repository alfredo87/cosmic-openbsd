# COSMIC on OpenBSD — 27 December 2026

## Application dock

The original COSMIC App Tray was adapted for OpenBSD
using a temporary-file fallback for memfd_create.

A separate Sway IPC backend was implemented to provide
window management while Sway is used as the compositor.

Implemented and tested:

- Running application icons.
- Window focusing and switching.
- Automatic removal of closed, unpinned applications.
- Grouping multiple windows with a window count.
- Active application highlighting.
- Persistent pinned applications.
- Application launching through COSMIC desktop entries.
- Right-click context menus.
- Pinning, unpinning and closing application windows.

The original COSMIC backend remains available.

## Terminal integration

An XTerm desktop entry was added because the OpenBSD
installation did not provide one in the application
search directories.

Install it with:

    install -m 644 config/xterm.desktop ~/.local/share/applications/

Example favourites configuration is provided under config/.

## Verification

Tested on OpenBSD 8.0 amd64 on the GEEKOM mini PC.

Minimising, restoring, window previews and precise
per-icon popup positioning remain future work.

The Sway backend is a transitional implementation
towards a complete native COSMIC desktop.

## Shared desktop D-Bus session

Moved D-Bus session creation above Sway so the compositor,
COSMIC panel, applets, notification daemon and desktop
applications share a common session bus.

The panel retains a private-bus fallback when started
outside the normal desktop session.

The session launcher continues to establish the native
Unix socket pair required by COSMIC notifications.

Install the startup scripts:

    install -m 755 scripts/start-cosmic.sh ~/start-cosmic.sh
    install -m 755 scripts/start-panel-sway.sh ~/panel-start.sh

Start the desktop from the physical console:

    sh ~/start-cosmic.sh

Verified by launching a notification test directly through
Sway using gdbus call --session, without specifying a
D-Bus address.

The notification appeared successfully and returned ID 1.

