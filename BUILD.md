# OpenBSD porting and build notes

This repository contains experimental compatibility patches
and build instructions, not complete upstream source trees.

## Applying patches

Each patch has an associated commit file identifying the
upstream revision against which it was generated.

Check out that revision before applying the relevant patch.

From the root of the matching upstream repository:

    git apply --check /path/to/component.patch
    git apply /path/to/component.patch

## Iced and libcosmic

Iced is a Git submodule inside libcosmic.

The patches under patches/dependencies/iced must be applied
inside the Iced checkout, not the libcosmic repository root.

The filenames identify the associated libcosmic revision.
The accompanying commit files identify the Iced revision.

The captured changes address Wayland window attributes,
OpenBSD device number types and Linux-specific GPU
identification.

## Smithay

The Smithay patch addresses Linux-specific eventfd usage
and EGL dynamic library loading on OpenBSD.

After modifying cached Cargo dependencies, clean the
affected Cargo packages before rebuilding to ensure Cargo
does not reuse older compiled objects.

## Mesa

See mesa/build-instructions.md.

Keep the private Mesa installation separate from OpenBSD's
system libraries.

## COSMIC Panel

From the patched cosmic-panel repository:

    cargo build --locked --offline -p cosmic-panel-bin -j 2

## Clock and launcher button

From the patched cosmic-applets repository:

    cargo build --offline -p cosmic-applet-time -j 2
    cargo build --offline -p cosmic-panel-button -j 2

Install the resulting executables into ~/.local/bin and
their desktop entries into ~/.local/share/applications.

The launcher button additionally requires cosmic-launcher,
pop-launcher and the COSMIC Launcher desktop entry.

## Native COSMIC compositor

Native KMS operation has been successfully tested.

See:

- docs/native-compositor-2026-12-27.md
- docs/native-kms-2026-12-27.md
- docs/native-wallpaper-2026-12-27.md

The native desktop startup scripts are:

    scripts/start-cosmic-native.sh
    scripts/start-cosmic-native.py
    scripts/cosmic-session-openbsd.py

## COSMIC Greeter

Apply the COSMIC Greeter patch against the revision in:

    patches/projects/cosmic-greeter.commit

Apply the associated Iced patch inside the matching
libcosmic Iced submodule:

    patches/dependencies/iced/iced-be7937d.patch

The greeter requires a valid background PNG image rather
than an unresolved Git LFS pointer.

From the patched cosmic-greeter repository:

    PAM_SYS_IMPL=OPENPAM cargo check --locked --offline --no-default-features --bin cosmic-greeter -j 2

    PAM_SYS_IMPL=OPENPAM cargo build --locked --offline --no-default-features --bin cosmic-greeter -j 2

The offline commands assume that dependencies have
already been downloaded.

## Graphical login

The tested graphical login uses greetd, OpenPAM,
pam_bsdauth and the native COSMIC compositor.

The relevant repository files are:

    scripts/start-cosmic-greeter
    config/greetd-config.toml.example
    config/fbtab.example
    config/cosmic.desktop

The private Mesa installation used by the greeter is:

    /usr/local/lib/cosmic-mesa

Review all configuration files and adapt machine-specific
paths and device settings before installation.

Do not replace the system fbtab configuration blindly.

Do not start greetd while another compositor is using
the required console and graphics devices.

After successful interactive testing, automatic startup
can be enabled with:

    doas rcctl enable greetd

See the detailed graphical login development notes:

    docs/native-greeter-2026-12-28.md

See the recorded build environment:

    docs/greeter-build-environment-2026-12-28.txt

## Experimental native screen locking

The cumulative COSMIC Greeter patch includes an
OpenBSD-specific BSD Authentication backend and
graphical lockscreen rendering corrections.

The additional Rust dependency is zeroize 1.9.0,
recorded in the patched Cargo.lock.

The tested authentication helper source is:

    helpers/cosmic-auth-native-test.c

The helper is restricted to UID 1000 and requires
a separate security review before deployment.

Native locking, incorrect password rejection,
correct password authentication, locker replacement
and desktop restoration were successfully tested.

The temporary privileged helper was removed after
testing. Do not initiate experimental screen locking
without a reviewed and functioning authentication
backend and an independent recovery connection.

No automatic privileged helper installation is provided.

See:

    docs/native-lock-2026-12-28.md

## Native screen-lock desktop integration

From the patched cosmic-applets repository:

    cargo build --locked --offline -p cosmic-applet-power -j 2

The experimental desktop integration uses:

    scripts/cosmic-openbsd-lock
    scripts/cosmic-openbsd-lock-supervisor
    config/shortcuts-system_actions

The launcher and supervisor are intended for ~/.local/bin
and must retain their executable permissions.

Review the launcher paths, user identity requirements and
session configuration before use.

The shortcut configuration belongs under the active
XDG_CONFIG_HOME in:

    cosmic/com.system76.CosmicSettings.Shortcuts/v1/system_actions

Merge the supplied actions with any existing configuration
rather than overwriting unrelated custom actions.

Screen locking is available through the power menu and
Super+Escape when the reviewed authentication backend
is available.

The launcher refuses to lock when the experimental
authentication helper is absent.

The privileged helper remains experimental and is not
automatically installed.

See:

    docs/native-lock-integration-2026-12-29.md

## Testing

Two development paths are available:

### Sway-based testing

Start Sway and run scripts/start-panel.sh inside the
graphical session.

### Native COSMIC testing

Use the native startup scripts from a physical console,
or the configured greetd graphical login.

Native login, logout, repeated login and graphical
startup after reboot have been successfully tested.

Intermittent failures returning to the graphical greeter
have also been observed. Restarting greetd restored the
graphical login. The underlying cause remains unresolved.

## Current limitations

A complete build from a clean OpenBSD installation has not
yet been verified. The patches were developed and tested
incrementally, using the recorded dependency revisions.

The native COSMIC compositor, desktop session and graphical
login are working on the test machine.

Full hardware compatibility, complete feature parity,
automated installation and packaging remain future work.
