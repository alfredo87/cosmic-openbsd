# Native COSMIC audio on OpenBSD

## 27 December 2026

### Applet improvements

- sndio output device discovery and selection.
- Display of actual audio device names.
- Support for devices without microphone volume controls.
- Successful audio applet compilation on OpenBSD 8.0.

### Hardware testing

GEEKOM A8, OpenBSD 8.0 amd64.

#### UGREEN-BT501

- USB ID: 0a12:4007
- Firmware revision: 29.26
- Audio playback confirmed through sndio.
- Per-application software attenuation and muting confirmed.
- Hardware master volume and mute report changes but do
  not affect audible playback.
- Limitation reproduced independently of COSMIC.

#### Realtek ALC269VC

- Codec ID: 0x10ec0269
- Subsystem ID: 0x1f551001
- Headphone jack detected by OpenBSD.
- Analog playback currently silent under OpenBSD.
- Analog playback confirmed under Manjaro on the same hardware.
- Experimental mixer changes were restored.

### Status

Audio device selector implemented and displayed successfully.
Complete master volume, mute and device-switching validation
remains pending.

No OpenBSD kernel modifications or sndiod replacements required
for the COSMIC applet implementation.
