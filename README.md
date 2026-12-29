# COSMIC on OpenBSD

An experimental native port of the System76 COSMIC desktop
environment to OpenBSD.

## Latest milestone — 29 December 2026

**Native COSMIC screen locking is now integrated into the OpenBSD desktop.**

The experimental native screen locker can be activated
from the COSMIC power menu or by pressing Super+Escape.

A dedicated launcher validates the authentication backend
and session environment. A supervisor prevents concurrent
locker instances.

Native graphical login, desktop operation, locking and
unlocking have been successfully tested on OpenBSD.

Sway is no longer required for the tested native session.

Intermittent graphical greeter recovery remains under
investigation.

## Test platform

- GEEKOM A8
- AMD Ryzen processor
- AMD Radeon 780M graphics
- OpenBSD 8.0 amd64
- COSMIC Epoch 1.8.0 sources
- Mesa 25.0.7
- LLVM 22.1.6
- Rust 1.98.1
- greetd 0.10.3p6
- Native COSMIC compositor with KMS backend
- Sway retained as an alternative development environment

## Progress

Status as of 29 December 2026:

| Component | Status |
|---|---|
| COSMIC Terminal | Working |
| COSMIC Editor | Working |
| COSMIC Files | Working |
| COSMIC Settings | Working with platform limitations |
| COSMIC Launcher | Working |
| Pop Launcher | Working with patches |
| Mesa Wayland EGL | Built and tested |
| COSMIC Panel | Working in native session |
| Clock and calendar | Working |
| Panel launcher button | Working |
| COSMIC App Library | Further verification required |
| Remaining panel applets | Partial support |
| COSMIC Compositor | Native KMS working |
| Native wallpaper | Working |
| Native sndio audio | Working |
| Software mute and volume restoration | Working |
| Desktop portals | Initial native integration |
| Native desktop session | Working on test machine |
| Native logout | Working; intermittent greeter recovery failure |
| COSMIC Greeter | Working |
| PAM authentication | Working |
| Graphical login after reboot | Working |
| Native BSD screen-lock authentication | Experimentally verified |
| Graphical screen locking and unlocking | Experimentally verified |
| Locker failure recovery | Tested successfully |
| Power menu screen locking | Experimentally verified |
| Super+Escape screen locking | Experimentally verified |
| Concurrent locker prevention | Tested successfully |
| Authentication helper availability checks | Tested successfully |
| Reliable graphical session handover | Under investigation |
| Restart and power off | Implemented; operational testing pending |
| Automatic idle locking | Pending |
| Authentication security review | Pending |
| Automated installation | Pending |
| Clean-install reproducibility | Pending |

## Approach

The objective is a native OpenBSD port, not Linux emulation.

A separately compiled Wayland-enabled Mesa installation is
used without replacing OpenBSD's original graphics libraries.

The patches address platform differences in libcosmic,
Iced, Smithay, COSMIC Panel, COSMIC Settings, Pop Launcher,
COSMIC Compositor and COSMIC Greeter.

## Development milestones

- [26 December — Boxing Day development notes](docs/boxing-day-2026.md)
- [27 December — Development notes](docs/27-december-2026.md)
- [Native compositor](docs/native-compositor-2026-12-27.md)
- [Native KMS backend](docs/native-kms-2026-12-27.md)
- [Native wallpaper](docs/native-wallpaper-2026-12-27.md)
- [Native sndio audio](docs/native-audio-2026-12-27.md)
- [Native logout](docs/native-logout-2026-12-27.md)
- [Native desktop portals](docs/native-portals-2026-12-27.md)
- [Software mute and volume restoration](docs/native-audio-mute-2026-12-27.md)
- [28 December — Native graphical login](docs/native-greeter-2026-12-28.md)
- [28 December — Native screen locking](docs/native-lock-2026-12-28.md)
- [29 December — Native screen-lock integration](docs/native-lock-integration-2026-12-29.md)
- [Tested greeter build environment](docs/greeter-build-environment-2026-12-28.txt)

## Building and testing

See [BUILD.md](BUILD.md) for build instructions and
[the Mesa build instructions](mesa/build-instructions.md)
for the private graphics library installation.

The repository contains compatibility patches, upstream
revision records, startup scripts and reference
configuration files.

## Limitations

This is an experimental development project, not an official
OpenBSD or System76 release.

Native graphical login and desktop operation have been
successfully tested on the GEEKOM A8.

Full feature parity, wider hardware compatibility,
clean-install reproducibility and automated packaging
have not yet been established.

Some configuration files contain machine-specific paths
and device settings that must be adapted before use.

## Acknowledgements

- Alfredo Vogel — porting, compilation, testing and documentation.
- ChatGPT — collaborative debugging and technical assistance.
- System76 and the COSMIC developers.
- The OpenBSD, Mesa, Rust, Wayland, Smithay and Sway communities.

All upstream software remains subject to its respective
copyright and license terms.
