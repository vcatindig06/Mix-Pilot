# Mix Pilot Development Roadmap

Feature status must reflect checked-in code and test evidence, not the intended product design.

Status key: [x] implemented and validated; [~] started or partially implemented; [ ] planned or not implemented.

## Milestone 1 — Project Foundation

- [x] Initialize Flutter package manifest and lint rules.
- [x] Add Riverpod application root and Material 3 dark shell.
- [x] Add Home, Analyze, Mixer, Scenes, and Settings navigation destinations.
- [x] Add centralized Ui12 product capability profile.
- [x] Document architecture, safety invariants, protocol research, and roadmap.
- [x] Add capability unit tests and application smoke test.
- [x] Migrate to the standalone Material UI package for Flutter 3.50+.
- [~] Generate Android and iOS project scaffolding in CI.
- [ ] Confirm clean Flutter analysis and passing widget/unit tests.
- [ ] Confirm Android debug APK build and retain generated platform files on main.

**Milestone status: in progress.** The project shell and device profile are committed. Native project generation, CI validation, and Android build confirmation are being completed before moving to audio acquisition.

## Milestone 2 — Audio Recording and Upload
- [ ] Audio capture abstraction; Android/iOS microphone and supported external-interface input.
- [ ] File picker and metadata validation for WAV, FLAC, AIFF, MP3, M4A/AAC.
- [ ] Bounded-memory decoding, large-file handling, recording library and deletion.
- [ ] Explicit local/cloud processing and consent controls.

## Milestone 3 — Audio DSP Engine
- [ ] FFT, calibrated frequency axis, spectrum averaging and spectrogram.
- [ ] RMS, peak, clipping, crest factor, LUFS and true-peak with reference tests.
- [ ] Stereo balance, correlation, mono compatibility and noise diagnostics.

## Milestone 4 — AI Audio Intelligence
- [ ] Source classifier with confidence scores and user correction.
- [ ] Explicit source-to-mixer-channel mapping.
- [ ] Optional source separation with artifact/confidence reporting.
- [ ] DSP-evidence-based mixing recommendations.

## Milestone 5 — Soundcraft Ui12 Integration
- [ ] Manual IP connection, discovery investigation, diagnostics and reconnect.
- [ ] Read-only transport and state synchronization.
- [ ] Fake mixer for deterministic tests.
- [ ] Protocol mapping and physical Ui12 readback validation.
- [ ] No write controls before device verification.

## Milestone 6 — AI Mixing Engine
- [ ] Source-aware EQ/dynamics recommendations with evidence and confidence.
- [ ] Safe gain-staging guidance separated from recorded sample levels.
- [ ] Canonical scene parameter model, compiler and firmware-aware validation.

## Milestone 7 — Complete Scene Generator
- [ ] Scene library, versions, comparison and diff preview.
- [ ] Approval, backup, guarded application and readback verification.
- [ ] Rollback where supported; JSON export/import and settings report.

## Milestone 8 — AUX and Effects
- [ ] AUX 1 and AUX 2 monitor mixes.
- [ ] Main L/R and output processing.
- [ ] Three Ui12 FX processors, exposing only verified writable parameters.

## Milestone 9 — Venue and PA Calibration
- [ ] Venue/PA profiles, measurement microphone workflow, room response analysis.
- [ ] Speaker/room recommendations and measurement history.

## Milestone 10 — Live Mixing Assistant
- [ ] Live telemetry and clipping/signal alerts.
- [ ] Monitor and Assisted modes.
- [ ] Auto mode only after strict safety-limit design and hardware validation.

## Milestone 11 — Safety and Reliability
- [ ] Emergency stop, write-queue cancellation and controlled transitions.
- [ ] Disconnect/partial-apply recovery and rollback validation.
- [ ] Long-session, network-interruption and physical-mixer test suite.

## Milestone 12 — Production Readiness
- [ ] Android/iOS release builds and device compatibility checks.
- [ ] Local data encryption, retention and deletion audit.
- [ ] Performance, battery and accessibility profiling.
- [ ] Privacy, troubleshooting, release pipeline and signed builds.
