# Native COSMIC compositor on OpenBSD

## 27 December 2026

Successfully compiled and tested cosmic-comp 1.0.0
on OpenBSD 8.0 amd64 using the nested winit backend.

Hardware: GEEKOM mini PC with AMD Radeon 780M graphics.

### Portability changes

- Disable unsupported DRM syncobj eventfd functionality
  in Smithay on OpenBSD.
- Correct DRM device-path resolution in drm 0.14.1.
- Correct DRM minor-number calculation.
- Build cosmic-comp without default systemd features.
- Increase the staff login class soft data limit to 8 GiB
  to permit compilation.

### Runtime results

- Wayland socket creation successful.
- EGL 1.5 initialisation successful.
- OpenGL ES 3.2 with Mesa 25.0.7.
- Hardware-accelerated graphics context.
- COSMIC Terminal running inside cosmic-comp.
- COSMIC Panel and Dock running inside cosmic-comp.
- Keyboard and mouse interaction tested.
- Window management, minimisation and maximisation tested.
- Original COSMIC workspace and application-list backends.

### Known limitations

The compositor is currently nested inside Sway.

An EGL BAD_SURFACE message and missing configuration
warnings were observed, but application rendering worked.

Standalone DRM/KMS operation remains to be tested.

Build command:

    cargo build --locked --offline --no-default-features -j 2
