# Mix Pilot Architecture

## System boundaries

The application is split into independent modules so measurement, interpretation, scene generation, and hardware control can be tested without a physical mixer.

1. **Audio acquisition** — mobile microphone and supported external-interface capture, imported files, multitrack selection, recording metadata, and permission/consent handling.
2. **Audio decoding** — format detection, bounded-memory decoding, sample-rate/channel metadata, and decode errors.
3. **DSP analysis** — FFT and spectrogram generation, RMS/peak/true-peak where supported, loudness, crest factor, clipping, noise estimates, stereo correlation, and phase diagnostics.
4. **Source classification** — optional local classifier and optional user-consented cloud classifier. Every label carries confidence and can be corrected by the user.
5. **Mix intelligence** — transforms measured features plus explicit source mappings, venue context, and the chosen sound profile into conservative recommendations.
6. **Canonical scene model** — mixer-neutral intent and typed values, with source evidence, provenance, confidence, and warnings.
7. **Ui12 scene compiler** — converts only supported canonical values into Ui12-specific parameters.
8. **Validation and safety** — validates capability, ranges, dependencies, user approval, safe transition order, readback, and rollback strategy.
9. **Mixer transport** — owns discovery, connection status, protocol messages, state streams, and reconnect policy. UI and AI code never create raw mixer commands.
10. **Persistence and reports** — local database for recordings, analyses, scenes, versions, venues, device records, and audit logs. Encryption and retention controls are required before sensitive audio is persisted.
11. **Presentation** — responsive Flutter screens; native platform bridges remain behind narrow interfaces.

## Dependency direction

Presentation → application use cases → domain models and interfaces.

Adapters implement domain interfaces for file/audio capture, DSP, local/cloud model providers, SQLite, and Ui12 transport. The domain layer must not import Flutter widgets, platform-specific code, an LLM SDK, or protocol-library implementation details.

## Scene lifecycle

Recording → Analysis → User-corrected source map → Recommendations → Canonical scene → Capability compilation → Validation → Diff preview → User approval → Backup/read-before-write → Apply → Readback verification → Saved scene version.

A failed validation blocks the write. A lost connection aborts the remaining sequence. Partial application is reported explicitly; rollback is attempted only when its safety and protocol support are established.

## Safety invariants

- No mixer writes from conversational AI or a screen widget.
- Every write is represented by a typed command and checked against the connected model and firmware profile.
- Phantom power is never enabled by an automatically generated scene. Any future change requires explicit per-input confirmation.
- Master output changes are constrained and applied conservatively; no sudden master-level increase is allowed.
- Existing snapshots are not overwritten silently.
- Unsupported or unverified values stay unavailable, with a reason.
- A recording's sample peak or loudness is not treated as the live microphone preamp level.
- DSP measurements and model inferences are stored separately.
- Local-only processing must work without network access; cloud processing requires explicit consent.

## State and storage

Riverpod is the application state boundary. SQLite will own durable local records; repository interfaces will be introduced with the storage milestone. Large media files are stored as managed files, not SQLite blobs. The database stores paths, checksums, metadata, and deletion state.

## Test strategy

- Pure Dart tests for capabilities, validation, scene compilation, and DSP math.
- Golden/reference-signal tests for deterministic DSP behavior.
- Fake mixer adapter tests for command ordering, disconnects, readback mismatch, and abort behavior.
- Physical Ui12 integration tests on a non-live setup before any hardware feature is marked verified.
- Android/iOS device tests for permissions, external audio interfaces, network changes, and long recordings.
