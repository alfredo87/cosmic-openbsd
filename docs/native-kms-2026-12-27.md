# Standalone COSMIC on OpenBSD

27 December 2026

Successfully launched cosmic-comp with its native KMS
backend on OpenBSD 8.0 amd64 without Sway.

Hardware: GEEKOM mini PC, AMD Radeon 780M.

## Verified functionality

- Native DRM atomic modesetting at 1920x1080.
- Libseat session management.
- Native keyboard and mouse input.
- COSMIC Terminal and Firefox.
- COSMIC Panel and Dock.
- Application launcher and application library.
- Native workspace switching.
- Window management, minimisation and maximisation.
- Calendar, network status and sndio volume controls.
- Notification history and D-Bus notification delivery.

## Unified startup

The native session manager automatically starts
the compositor, panel and notification daemon
within one shared D-Bus session.

The complete desktop was successfully restarted
using the new startup script.

No Sway process was running.

## Remaining work

- Audio playback verification.
- Wallpaper and desktop configuration.
- Default keyboard shortcuts.
- Logout and shutdown verification in native mode.
- System-wide installation and OpenBSD packaging.
- Testing on additional hardware.
