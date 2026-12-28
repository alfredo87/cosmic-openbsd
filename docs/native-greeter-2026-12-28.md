# Native COSMIC graphical login on OpenBSD

Date: 28 December 2026

## Milestone

Native COSMIC graphical login is now working on
OpenBSD 8.0 amd64 on the GEEKOM test machine.

COSMIC Greeter runs directly under the native COSMIC
compositor using the KMS backend and greetd.

Sway is not required for graphical login.

## Successfully tested

- Native graphical greeter.
- Mouse and keyboard interaction.
- Clock display.
- User selection.
- Password entry and authentication.
- Login into the native COSMIC desktop.
- Logout back to the graphical greeter.
- Repeated graphical login.
- Automatic graphical login screen after reboot.

## OpenBSD compatibility changes

The COSMIC Greeter patch includes:

- Recognition of the OpenBSD _greetd service account.
- OpenBSD-specific platform implementation.
- System timezone support.
- Child surface handling required for the greeter UI.

The associated Iced patch avoids Linux-specific sysfs
GPU identification on OpenBSD.

This workaround does not disable GPU acceleration.

## Source revisions and patches

COSMIC Greeter:

    patches/projects/cosmic-greeter.commit
    patches/projects/cosmic-greeter.patch

libcosmic:

    patches/dependencies/libcosmic-41009aea1d72760b-be7937d.commit

Iced submodule:

    patches/dependencies/iced/iced-be7937d.commit
    patches/dependencies/iced/iced-be7937d.patch

The Iced patch belongs to the Iced submodule of the
libcosmic be7937d Cargo Git checkout.

Apply each patch against its recorded upstream revision.

## Tested build commands

From the patched cosmic-greeter source directory:

    PAM_SYS_IMPL=OPENPAM cargo check --locked --offline --no-default-features --bin cosmic-greeter -j 2

    PAM_SYS_IMPL=OPENPAM cargo build --locked --offline --no-default-features --bin cosmic-greeter -j 2

The offline build assumes that all required dependencies
have already been downloaded.

Default Linux-oriented features must remain disabled
for this tested OpenBSD build.

The greeter background must be a valid PNG image,
not a Git LFS pointer.

## Runtime configuration

The tested installation uses:

- greetd 0.10.3p6
- OpenPAM and pam_bsdauth
- Native COSMIC compositor
- Custom Mesa libraries
- D-Bus session isolation
- Virtual terminal 5 (ttyC4)

The greeter runs as the dedicated _greetd account.

The custom Mesa installation is located at:

    /usr/local/lib/cosmic-mesa

The system Mesa installation is not replaced.

The greeter launcher preserves GREETD_SOCK and
creates an independent D-Bus session.

## Repository configuration files

    scripts/start-cosmic-greeter
    config/greetd-config.toml.example
    config/fbtab.example
    config/cosmic.desktop

The tested installation locations are:

    /usr/local/bin/cosmic-greeter
    /usr/local/bin/cosmic-comp
    /usr/local/bin/start-cosmic-greeter
    /etc/greetd/config.toml
    /usr/local/share/wayland-sessions/cosmic.desktop

The system binaries and greeter launcher are owned
by root:wheel.

The existing native desktop startup scripts are
unchanged from the previous milestone.

## Authentication and device permissions

The existing OpenBSD system PAM configuration
was retained.

The existing /etc/fbtab configuration was retained.

The supplied fbtab example documents the tested
machine configuration. It must not blindly replace
another machine's device permission configuration.

No blanket relaxation of device permissions was
required for the successful login test.

## Automatic startup

After successful interactive testing, greetd was enabled:

    doas rcctl enable greetd

The machine was rebooted and the graphical login
and native desktop were successfully tested.

## Current limitations

- The session desktop entry contains a machine-specific
  home directory and must be adapted for other users.
- The custom Mesa installation remains a prerequisite.
- The exact tested greeter wallpaper is retained locally
  and is not redistributed pending licence verification.
- Clean-install reproducibility has not yet been verified.
- Automated packaging and installation are future work.

## Build environment

See greeter-build-environment-2026-12-28.txt for the
tested software versions and upstream source revisions.

## Conclusion

This milestone establishes a working native graphical
login, desktop session, logout and return to the greeter
on OpenBSD without relying on Sway.

It represents a significant step towards a complete
native COSMIC desktop environment on OpenBSD.
