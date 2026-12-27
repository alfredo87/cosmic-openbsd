# Native COSMIC Settings and wallpapers

27 December 2026

COSMIC Settings successfully launched on the standalone
OpenBSD 8.0 COSMIC desktop.

The matching cosmic-bg 1.5.0 source compiled successfully
without additional OpenBSD portability patches.

Verified:

- COSMIC Settings application registration.
- Desktop and Appearance settings.
- Native wallpaper service.
- Live wallpaper selection and background changes.
- Official COSMIC wallpaper collection.

Git LFS pointer files were resolved by downloading the
actual images from upstream GitHub media storage.
Downloads were validated against their recorded sizes
and SHA-256 checksums.

Wallpaper images are not redistributed in this repository.

The native startup manager now includes cosmic-bg.

Outstanding:

- Verify automatic wallpaper startup after restarting.
- Wallpaper thumbnail loading performance.
- File-chooser portal integration.
- Audio playback and default keyboard shortcuts.
