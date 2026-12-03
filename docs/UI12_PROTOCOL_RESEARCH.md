# Ui12 Protocol Research

## Reference implementation

The principal reference is [soundcraft-ui-connection](https://github.com/fmalcher/soundcraft-ui), an MIT-licensed, community-maintained TypeScript/JavaScript library for Ui12, Ui16, and Ui24R mixers. Its documentation explicitly says it is not associated with Soundcraft. It is not an official SDK.

The upstream package version inspected for this work is 7.1.0. This makes it a useful reference, but not evidence that Mix Pilot's future Dart transport has been validated against the user's firmware.

## What the reference documents

- Connection is created using a mixer IP address; connect/disconnect/reconnect operations are asynchronous.
- Connection status is exposed as a stream, including open, close, error, and reconnecting states.
- Channel and bus feedback is exposed as observable streams. The documented VU processor exposes per-channel pre/post/post-fader levels for mixer channels.
- Ui12 input channels have four parametric EQ bell bands and a high-pass filter. The documented EQ ranges are 20–22,050 Hz, Q 0.05–15, gain -20 to +20 dB, and HPF 20–1,000 Hz.
- The Ui12 does not expose the Ui24R-only input low-pass filter or its filter-slope controls.
- Hardware-input objects expose gain and phantom-power feedback/control.
- Show/snapshot/cue names and current selection can be read. The reference exposes load/save operations, but its saveSnapshot method can overwrite an existing snapshot without a confirmation prompt.
- FX type and BPM information can be observed. The reference's current FX interface exposes at most six generic 0..1 parameters; those values are not converted to physical effect units, and its documentation says the FX type itself cannot be changed through that interface.
- The Ui12 hardware has three dedicated Lexicon processors. Do not confuse the Ui24R's additional FX capability with Ui12 hardware.

## Implementation consequences

1. Keep mixer communication behind a MixerTransport interface.
2. Build a protocol state decoder and typed command map from upstream source, not guessed endpoint strings.
3. Treat library-observed values as protocol reference evidence only; confirm readback and command behavior on the actual Ui12 and firmware.
4. Avoid snapshot save/overwrite in automated flows. Check available show/snapshot names first and require a deliberate user action for overwrite.
5. Do not offer FX-type switching or parameter labels in physical units until the adapter can prove the mapping for each effect algorithm.
6. Keep discovery separate from connection. Manual IP entry is the fallback; discovery is not a prerequisite for offline DSP.
7. Do not send hardware writes in the foundation milestone.

## Reference links

- [Upstream source and releases](https://github.com/fmalcher/soundcraft-ui).
- [Connection and status documentation](https://fmalcher.github.io/soundcraft-ui/usage/connection).
- [Channel EQ documentation](https://fmalcher.github.io/soundcraft-ui/features/eq).
- [FX documentation](https://fmalcher.github.io/soundcraft-ui/features/fx-settings).
- [Show/snapshot documentation](https://fmalcher.github.io/soundcraft-ui/features/shows).
- [VU meter documentation](https://fmalcher.github.io/soundcraft-ui/features/vu).
