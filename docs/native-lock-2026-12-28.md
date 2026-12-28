# Native COSMIC screen locking on OpenBSD

Date: 28 December 2026

## Milestone

Native COSMIC graphical screen locking and unlocking
have been successfully demonstrated on OpenBSD 8.0 amd64
using the native KMS compositor on the GEEKOM A8.

The existing desktop session is preserved throughout
the locking and unlocking process.

## Implementation

The OpenBSD locker uses native BSD Authentication
rather than the Linux-oriented PAM authentication path.

Graphical login through greetd continues to use the
existing OpenPAM and pam_bsdauth configuration.

The experimental authentication helper is preserved in:

    helpers/cosmic-auth-native-test.c

The cumulative COSMIC Greeter patch includes:

- OpenBSD-specific native authentication backend.
- Password transfer through standard input using a pipe.
- Explicit password buffer clearing in the C helper.
- Zeroize 1.9.0 for selected Rust password buffers.
- Authentication helper timeout handling.
- Sequential authentication retry delay.
- Improved password submission handling.
- OpenBSD-specific lockscreen surface rendering.
- Wallpaper and authentication menu rendering.

The existing graphical login changes are retained.

## Successfully tested

- Correct password accepted by the native helper.
- Incorrect password rejected.
- Empty password rejected.
- Embedded NUL rejected.
- Oversized passwords rejected.
- Incomplete password input timed out.
- Native Wayland session locking.
- Existing desktop concealed.
- Desktop remained concealed after locker termination.
- Replacement locker accepted by the compositor.
- Wallpaper, clock, date and password field displayed.
- Incorrect graphical password rejected.
- Subsequent authentication attempt permitted.
- Correct graphical password accepted.
- Original desktop restored.
- Original compositor and panel processes preserved.
- Locker exited automatically after successful unlocking.

## Authentication helper

The tested helper was compiled from source in a
root-owned protected build directory.

It was temporarily installed with root ownership,
auth group ownership and set-group-ID permissions.

The helper is restricted to the experimental test
account with UID 1000.

It does not run with effective root user privileges.

The temporary privileged executable was removed
after successful testing.

No privileged executable is distributed in this repository.

## Source verification

Authentication helper source SHA256:

    e148f751390b5adb1853b985c2c8cf75d01309bf6096c7e882f80bbe12d42f96

The exported source matches the source used for the
protected root-owned build.

## Security limitations

This is an experimental implementation and must not
yet be relied upon as a production security boundary.

The successful locker termination test provides
evidence of fail-closed behaviour in the tested scenario,
not a comprehensive security guarantee.

Outstanding work includes:

- Independent security review.
- System-wide authentication rate limiting.
- Complete password memory lifecycle review.
- Authentication timeout and child-process cleanup tests.
- Expired password and account policy review.
- Keyboard layout and locale compatibility.
- Multiple-monitor testing.
- Repeated lock and unlock cycles.
- Automatic idle locking.
- Desktop lock shortcut integration.
- Suspend and resume integration.
- Recovery from additional locker failure scenarios.
- Clean-install reproducibility.
- Production packaging.

The helper input timeout was tested successfully.
The complete authentication timeout path requires
additional testing.

The temporary helper must not be installed on another
system without reviewing its source, account restrictions
and security implications.

## Remaining graphical warnings

The successful experiment retained warnings concerning
locale detection, keyboard layout discovery, missing
user avatars, blur actions and surface rectangles.

These did not prevent successful authentication
and restoration of the existing desktop.

## Conclusion

Native graphical screen locking and unlocking have
been demonstrated on OpenBSD without restarting
the compositor or terminating the desktop session.

Together with native graphical login and logout,
this establishes an important foundation for the
COSMIC desktop session lifecycle on OpenBSD.
