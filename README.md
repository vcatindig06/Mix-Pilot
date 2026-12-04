# Mix Pilot

Mix Pilot is a cross-platform audio analysis and live-mixing companion, initially targeting the **Soundcraft Ui12**. It is being built to turn recordings into evidence-based mixing recommendations and carefully validated scene proposals, then apply only supported changes after the operator reviews and approves them.

> **Development status:** foundation stage. The current application shell and Ui12 capability profile are not yet a working recorder, DSP engine, AI classifier, or hardware controller. Do not connect this build to a live show expecting automated mixing.

## Product principles

- Audio measurements come from DSP, not LLM guesswork.
- A stereo mix is not treated as isolated channel stems.
- Unknown or unsupported mixer parameters remain unavailable; they are never filled with invented values.
- Local analysis is the baseline. Cloud AI is optional and consent-based.
- Mixer writes require read-before-write backup, explicit approval, range validation, guarded sequencing, and post-write readback.
- The operator stays in control. Auto mode is a later, opt-in feature with strict limits.

## Technology

- Flutter / Dart shared application.
- Riverpod for application state.
- Standalone Material UI package for Flutter 3.50+.
- Native Android (Kotlin) and iOS (Swift) bridges only where platform audio/network APIs require them.
- Local DSP and local persistence as the default.
- A mixer adapter boundary between application code and the Ui12 protocol.
- Optional replaceable cloud AI provider.

## Foundation workflow

GitHub Actions generates the Android and iOS platform projects using Flutter, resolves dependencies, formats and analyzes Dart code, runs widget/unit tests, and builds an Android debug APK. Platform scaffolding and the dependency lockfile are committed to main only after the validation steps succeed. The Android debug APK is uploaded as a short-lived Actions artifact.

iOS project files are generated during the same workflow, but an iOS simulator/device build still requires a macOS validation job and is not claimed as complete yet.

## Documentation

- [Architecture](docs/ARCHITECTURE.md)
- [Ui12 capability profile](docs/DEVICE_CAPABILITIES_UI12.md)
- [Ui12 protocol research](docs/UI12_PROTOCOL_RESEARCH.md)
- [Development roadmap](docs/ROADMAP.md)

## Hardware support disclaimer

The Ui12 protocol adapter is not implemented or validated against a physical mixer yet. Soundcraft documentation is the source of truth for the hardware feature profile. The community-maintained soundcraft-ui-connection project is used only as a protocol research reference; it is not an official Soundcraft SDK and does not guarantee every control is writable or safe on every firmware version.

## License

No project license has been added yet. Third-party protocol references retain their own licenses; see the linked upstream project before reusing code.
