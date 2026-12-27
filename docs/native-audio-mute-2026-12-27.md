# Native COSMIC audio breakthrough on OpenBSD

Date: 27 December 2026

## Test platform

- GEEKOM A8
- OpenBSD 8.0 amd64
- Realtek ALC269VC
- BOGASING G6 speaker connected via AUX

## Diagnostic results

Testing was conducted independently of COSMIC.

- Direct mono hardware playback: audible.
- Identical stereo channels: silent.
- Left-only playback: audible.
- Right-only playback: audible.
- Opposite-phase stereo playback: audible.
- sndiod monitor capture confirmed valid mixed audio.

These results strongly suggest channel cancellation.
The underlying cause has not yet been established.

## Working sndiod configuration

As root:

    rcctl set sndiod flags -f rsnd/0 -c 0:0 -s default
    rcctl restart sndiod

This provides a single-channel playback workaround.

## COSMIC audio applet

Implemented software mute when no hardware mute
control is exposed by sndioctl.

- Previous nonzero volume remembered per device.
- Muting sets the output volume to zero.
- Unmuting restores the previous volume.
- Hardware mute support retained.
- Linux audio implementation unchanged.

## Validation

- Console audio playback: PASS.
- Software volume adjustment: PASS.
- Zero-volume silence: PASS.
- COSMIC software mute and restoration: PASS.
- Compilation and runtime testing: PASS.

## Remaining work

- Investigate stereo channel cancellation.
- Test alternative AUX cables and headphones.
- Validate hardware mute and device switching regressions.

No kernel patches, driver modifications or sndiod
source changes were required.
