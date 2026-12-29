# Native COSMIC screen-lock integration on OpenBSD

29 December 2026

## Overview

Following the successful native BSD Authentication and
graphical screen-lock tests on 28 December, native screen
locking has now been integrated into the COSMIC desktop.

The experimental implementation no longer requires
manual invocation of the locker from a terminal.

## Desktop integration

The OpenBSD power applet now provides four actions:

- Lock Screen
- Log out
- Restart
- Power off

Screen locking is also available through the native
COSMIC keyboard shortcut Super+Escape.

The shortcut configuration was updated successfully
without recompiling or restarting the compositor.

## Lock launcher

The native lock launcher validates the authentication
helper, its ownership and permissions, the user identity,
the locker executable and the native session sockets.

If the experimental authentication helper is unavailable,
the launcher refuses to initiate screen locking.

## Lock supervisor

A Python supervisor uses an exclusive advisory file lock
within the native session directory to prevent concurrent
locker instances.

The lock descriptor is inherited by the locker process,
allowing the exclusion mechanism to remain effective if
the supervisor terminates while the locker is running.

Isolated tests verified normal completion, duplicate
invocation rejection, child termination and supervisor
termination while a child retained the lock descriptor.

## Verified desktop behaviour

- Screen locking from the COSMIC power menu.
- Screen locking using Super+Escape.
- Graphical wallpaper, clock and password prompt.
- Incorrect password rejection.
- Correct password authentication and desktop restoration.
- Rejection of a concurrent locker invocation.
- Release of the exclusion lock after normal unlocking.
- Refusal to lock when the authentication helper is absent.

The compositor and panel remained running during
successful locking and unlocking.

## Repository files

- patches/projects/cosmic-applets.patch
- scripts/cosmic-openbsd-lock
- scripts/cosmic-openbsd-lock-supervisor
- config/shortcuts-system_actions

The cumulative applets patch retains its existing
upstream revision:

    b933e538c043fbece3f6ecc432538608b3382819

## Graphical session handover

An intermittent failure returning from the native
desktop to the graphical greeter was observed.

Restarting greetd restored the graphical login without
requiring a system reboot.

Persistent greeter diagnostic logging was introduced.
Four subsequent login and logout tests succeeded.

The underlying cause has not been established.
No speculative compositor or Smithay fixes were applied.

## Outstanding limitations

- Independent authentication security review.
- Automatic idle locking.
- Full locker and supervisor failure testing.
- Reliable graphical session handover.
- Operational verification of restart and power off.
- Clean-build and patch reproducibility.
- Wider hardware compatibility.

The temporary privileged authentication helper was
removed after testing.

This remains an experimental development implementation
and is not intended for production security use.

## Acknowledgements

Alfredo Vogel and ChatGPT, with acknowledgement of
System76 and the COSMIC, OpenBSD, Mesa, Rust, Wayland
and Smithay development communities.
