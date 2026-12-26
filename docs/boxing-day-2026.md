# Boxing Day milestone — 26 December 2026

The experimental COSMIC desktop port on OpenBSD 8.0
has gained native audio controls and improved usability
under Sway.

## Native sndio audio applet

The OpenBSD backend reads volume and mute status using
sndioctl and refreshes the COSMIC applet model every
second. Volume and mute changes are applied through
the same native OpenBSD utility.

Output volume and speaker mute were verified against
sndioctl on real hardware. The microphone level was
also displayed correctly.

No PipeWire or PulseAudio installation was required.

The implementation is experimental and currently uses
the default sndio input and output. Advanced routing,
per-application volume and the full Sound Settings
page are not implemented.

## Launcher

An opt-in OpenBSD workaround prevents the Launcher
from hiding on a loss of keyboard focus under Sway.

Enable it with:

    export COSMIC_LAUNCHER_KEEP_OPEN=1

The Launcher can be dismissed using its panel button.
Escape may not work after keyboard focus is lost.

## Panel and Dock icons

The OpenBSD panel button bypasses the icon tooltip
popup, which otherwise caused a libcosmic panic.

The supplied configuration enables icon presentation
for both the Panel and Dock.

## Building the updated components

Apply the patches to the exact revisions recorded in
patches/projects before building.

From cosmic-applets:

    cargo build --locked --offline -p cosmic-panel-button -j 2
    cargo build --locked --offline -p cosmic-applet-audio -j 2

From cosmic-launcher:

    cargo build --locked --offline -j 2

Install the resulting executables, relevant desktop
entries and SVG icons in the user's local directories.

The config directory contains example configurations.
Back up existing configuration files before using them.

The scripts/start-panel-sway.sh script enables the
private Mesa installation and Launcher workaround.

## Acknowledgements

Alfredo Vogel — implementation, compilation, testing
and project publication, with technical assistance
from ChatGPT.

Thanks to the developers of COSMIC, OpenBSD, sndio,
Mesa, Sway and the wider open-source community.

## Afternoon session

### Workspace applet

Implemented an OpenBSD backend using Sway IPC and swaymsg.

- Reads actual workspace information.
- Displays numbered workspaces.
- Supports workspace switching.
- Provides a plus button for creating workspaces.
- Preserves the original COSMIC backend.

Workspace switching and creation were tested successfully.

### Native power applet

Implemented OpenBSD-specific power controls without
requiring Linux systemd-logind.

- Logout through Sway IPC.
- Restart and shutdown through /sbin/shutdown.
- Explicit confirmation and cancellation.
- Desktop and applets remain unprivileged.

Shutdown permission is granted by the system administrator.

As root:

    usermod -G _shutdown USERNAME

The user must log out completely and log back in
for supplementary group membership to take effect.

### Hardware verification

OpenBSD 8.0 amd64 on the GEEKOM mini PC.

On 26 December 2026, shutdown from the COSMIC power
applet successfully powered off the physical machine.

Cancellation was also tested successfully.
Restart remains to be tested.
Suspend and screen locking are not yet implemented
by the OpenBSD power backend.

The port remains experimental and currently uses
Sway as its Wayland compositor.

## Evening session

### Native OpenBSD network applet

Implemented a separate OpenBSD network backend using
the system route and ifconfig utilities.

The applet displays:

- Ethernet link status.
- Active network interface.
- IPv4 address.
- Default gateway.
- Negotiated Ethernet speed and duplex mode.

NetworkManager dependencies are excluded from the
OpenBSD backend. The original Linux backend is preserved.

The status is refreshed every three seconds.

Successfully compiled and visually tested on the
GEEKOM running OpenBSD 8.0 amd64 with Gigabit Ethernet.

The initial implementation is read-only and requires
no root privileges. Wi-Fi management, IPv6-only networks
and connection configuration remain future work.
Automatic refresh has not been independently tested.

## Native COSMIC notifications

Successfully ported the COSMIC notification daemon
and notification applet to OpenBSD.

- Extended libcosmic and Iced Wayland platform conditions
  to include OpenBSD.
- Corrected WGPU device-number portability.
- Built the daemon without the default systemd feature.
- Implemented a Python session launcher with a shared
  D-Bus session and native Unix socket pair.

A real desktop notification was sent over D-Bus and
successfully displayed on the GEEKOM on 26 December 2026.

### Installation

Build cosmic-notifications using its recorded revision
and the corresponding dependency patches:

    cargo build --locked --no-default-features -j 2

Install the daemon and notification applet, including
the applet desktop entry and icons.

Install the session launcher from the port repository:

    install -m 755 scripts/cosmic-session-openbsd.py ~/.local/bin/

Use the updated start-panel-sway.sh startup script.

Python 3 is required. No root privileges or systemd
are needed for notifications.

Applications outside the private D-Bus session require
additional session environment integration.
