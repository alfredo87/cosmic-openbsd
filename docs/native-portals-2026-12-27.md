# Native COSMIC desktop portals on OpenBSD

## 27 December 2026

Tested on GEEKOM A8 with OpenBSD 8.0 amd64.

### Portal integration

Required OpenBSD packages:

- xdg-desktop-portal
- xdg-desktop-portal-gtk
- xdg-user-dirs

GTK selected as the interim desktop portal backend.
The native startup script now updates the D-Bus activation
environment after discovering the Wayland display.

Install cosmic-portals.conf under XDG_CONFIG_HOME/xdg-desktop-portal/.

FileChooser interface version 4 confirmed via D-Bus.

### COSMIC Settings build

cargo build --locked --offline -p cosmic-settings \
    --no-default-features --features wayland,xdg-portal -j 2

Install the rebuilt executable in ~/.local/bin/cosmic-settings.

### Compositor stability fix

A file chooser operation exposed an Option::unwrap() panic
during Iced window destruction in src/utils/iced/mod.rs.

The registration token is optional, but the destructor previously
assumed that it was always present.

The patch conditionally removes the token and logs event-loop
registration failures.

### Verified functionality

- Graphical file chooser.
- Custom wallpaper folder selection.
- Individual wallpaper image selection.
- Personal photographs displayed as wallpaper.
- Successful runtime retest after the compositor fix.

### Remaining limitations

The COSMIC-specific portal backend is not yet ported.
The underlying cause of the missing registration token has not
been established. The destructor panic has been addressed.
Broader portal and compositor regression testing remains necessary.
