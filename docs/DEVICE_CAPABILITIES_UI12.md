# Soundcraft Ui12 Capability Profile

**Evidence status:** product-level features below are based on Soundcraft's published Ui12 specifications and the Ui12/Ui16 user guide. The profile has not yet been checked against a physical unit or a firmware-specific protocol session.

## Product-level profile

| Capability | Ui12 profile |
|---|---|
| Mixer input-channel count | 12 mixer channels |
| Analog mic preamp inputs | 8 |
| Analog sockets | 4 XLR/combo mic-line inputs + 4 XLR mic inputs |
| Hi-Z | 2 selectable Hi-Z/instrument inputs on the first two combo channels; not extra channels |
| Stereo RCA line input | 2 channels |
| USB media player | 2-channel playback |
| USB stereo recording | Not supported on Ui12 |
| Multitrack recording | Not supported on Ui12 |
| Main output | Stereo L/R, with XLR and 1/4-inch connectors |
| Physical AUX outputs | 2 balanced XLR outputs |
| Built-in Lexicon effects | 3 processors: Reverb, Delay, Chorus |
| Input EQ | 4-band parametric EQ and HPF |
| Input dynamics | Gate, compressor, de-esser |
| Output EQ | 31-band graphic EQ |
| Output dynamics | Noise gate and compressor on outputs |
| Group features | Subgroups, mute groups, view groups |
| Recall | Shows/snapshots and channel recall safes |
| Remote control network | Built-in Wi-Fi and Ethernet |
| Simultaneous control devices | Up to 10 |

The 12-channel mixer count includes eight analog mic/preamp channels, stereo RCA line input, and stereo USB media-player channels. The two Hi-Z selections share the first two combo input channels. The two AUX outputs are the only physical monitor outputs on the Ui12; do not generate AUX 3 or AUX 4.

## Explicit exclusions

- Do not model the Ui12 as having 12 independent microphone preamps.
- Do not model four physical AUX outputs.
- Do not create a fourth built-in FX processor.
- Do not claim direct USB stereo recording or multitrack recording by the mixer.
- Do not claim Ui24R-only input low-pass filter or filter-slope controls for the Ui12.
- Do not assume an FX algorithm/type can be changed through the current community adapter.
- Do not assume every Show/Snapshot file can be exported or imported as a compatible file.

## Central profile policy

The app's capability registry is a product-level feature catalogue, not a guarantee that every command is writable over the network. Each transport operation needs a separate protocol-support status and a physical-hardware test result.

Parameter ranges are deliberately not embedded in this first profile. Add them only after checking the current owner guide and observing readback from a real Ui12.

## Sources

- Soundcraft, [Ui12 product specifications](https://www.soundcraft.com/en-US/products/ui12/specifications).
- Soundcraft, [Ui Series user guides and downloads](https://www.soundcraft.com/en-US/get-started/ui-series).
- Harman/Soundcraft, [Ui12/Ui16 user manual](https://www.harmanaudio.com/on/demandware.static/-/Sites-masterCatalog_Harman/default/dw7e1f8a21/pdfs/Soundcraft_UserManual_Ui1216.pdf).

This document is intentionally conservative. If later firmware or a physical device contradicts a product-page detail, update the profile and its tests before enabling the feature.
