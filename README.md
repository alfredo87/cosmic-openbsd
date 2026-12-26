# COSMIC on OpenBSD

An experimental native port of the System76 COSMIC desktop
environment to OpenBSD.

## Test platform

- GEEKOM A8
- AMD Ryzen processor
- AMD Radeon 780M graphics
- OpenBSD 8.0 amd64
- COSMIC Epoch 1.8.0 sources
- Mesa 25.0.7
- LLVM 22.1.6
- Rust 1.98.1
- Sway Wayland compositor

## Progress

Status as of 24 December 2026:

| Component | Status |
|---|---|
| COSMIC Terminal | Working |
| COSMIC Editor | Working |
| COSMIC Files | Working |
| COSMIC Settings | Working with platform limitations |
| COSMIC Launcher | Working |
| Pop Launcher | Working with patches |
| Mesa Wayland EGL | Built and tested |
| COSMIC Panel | Working under Sway |
| Clock and calendar | Working |
| Panel launcher button | Working |
| COSMIC App Library | Pending |
| Remaining panel applets | Pending |
| COSMIC Compositor | Pending |
| Complete COSMIC session | Pending |

## Approach

The objective is a native OpenBSD port, not Linux emulation.

A separately compiled Wayland-enabled Mesa installation is
used without replacing OpenBSD's original graphics libraries.

The patches address platform differences in libcosmic,
Iced, Smithay, COSMIC Panel, COSMIC Settings and Pop Launcher.

## Limitations

This is an experimental development project, not an official
OpenBSD or System76 release.

Currently, COSMIC applications and the panel run under Sway.
A complete native COSMIC desktop session has not yet been achieved.

## Acknowledgements

- Alfredo Vogel — porting, compilation, testing and documentation.
- ChatGPT — collaborative debugging and technical assistance.
- System76 and the COSMIC developers.
- The OpenBSD, Mesa, Rust, Wayland, Smithay and Sway communities.

All upstream software remains subject to its respective
copyright and license terms.

## Boxing Day milestone

See [26 December 2026 development notes](docs/boxing-day-2026.md) for native sndio audio support and panel improvements.
