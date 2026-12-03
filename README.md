# Mix Pilot

Mix Pilot is a cross-platform audio analysis and live-mixing companion, initially targeting the **Soundcraft Ui12**. The goal is to turn recordings into evidence-based mixing recommendations and carefully validated scene proposals, then apply only supported changes after the operator reviews and approves them.

> **Development status:** foundation work only. The current application shell and Ui12 capability profile are not a working recorder, DSP engine, AI classifier, or hardware controller yet. Never connect this build to a live show expecting automated mixing.

## Product principles

- Audio measurements come from DSP, not LLM guesswork.
- A stereo mix is not treated as isolated channel stems.
- Unknown or unsupported mixer parameters remain unavailable; they are never filled with invented values.
- Local analysis is the baseline. Cloud AI is optional and consent-based.
- Mixer writes require read-before-write backup, explicit approval, range validation, guarded sequencing, and post-write readback.
- The operator stays in control. Auto mode is a later, opt-in feature with strict limits.

## Technology direction

- Flutter / Dart shared application.
- Riverpod for application state.
- Native Android (Kotlin) and iOS (Swift) bridges only where platform audio/network APIs require them.
- Local DSP and local persistence as the default.
- A mixer adapter boundary between application code and the Ui12 protocol.
- Optional replaceable cloud AI provider.

## Current repository status

Milestone 1 has started with a Material 3 dark application shell, five top-level work areas, a centralized Ui12 capability profile, architecture and protocol research, a roadmap, unit/widget tests, and a Flutter CI workflow.

The native Android and iOS project folders are not generated yet. On a machine with Flutter installed, initialize them once from the repository root:

    flutter create --platforms=android,ios --project-name=mix_pilot --org=com.mixpilot .

Then run:

    flutter pub get
    dart format lib test
    flutter analyze
    flutter test

The generated platform folders should be committed as part of the platform-bootstrap follow-up before native recording or release work begins. iOS builds require macOS and Xcode.

## Documentation

- [Architecture](docs/ARCHITECTURE.md)
- [Ui12 capability profile](docs/DEVICE_CAPABILITIES_UI12.md)
- [Ui12 protocol research](docs/UI12_PROTOCOL_RESEARCH.md)
- [Development roadmap](docs/ROADMAP.md)

## Hardware support disclaimer

The Ui12 protocol adapter is not implemented or validated against a physical mixer yet. Soundcraft documentation is the source of truth for the hardware feature profile. The community-maintained soundcraft-ui-connection project is used only as a protocol research reference; it is not an official Soundcraft SDK and does not guarantee every control is writable or safe on every firmware version.

## License

No project license has been added yet. Third-party protocol references retain their own licenses; see the linked upstream project before reusing code.
