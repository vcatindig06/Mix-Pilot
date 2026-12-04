# Build and Validation

## CI validation

The Flutter CI workflow performs these steps in order:

1. Generate Android and iOS platform runner projects using the repository's Flutter package name and application identifier.
2. Restore checked-in Dart source and project configuration so the scaffolder cannot replace application code.
3. Resolve dependencies and create the application dependency lockfile.
4. Format Dart sources.
5. Run Flutter static analysis with infos treated as failures.
6. Run unit and widget tests.
7. Build a debug APK for Android.
8. Upload the APK as a short-lived GitHub Actions artifact.
9. Commit generated Android/iOS runner projects and the dependency lockfile only after the preceding checks pass.

For pull requests opened from a branch in this same repository, the workflow commits generated platform files back to the PR branch. For a push to main, it commits them to main. Fork pull requests do not receive write access.

## Local commands

Use Flutter 3.50 or newer:

    flutter create --platforms=android,ios --project-name=mix_pilot --org=com.mixpilot --no-pub .
    flutter pub get
    dart format lib test
    flutter analyze --fatal-infos
    flutter test --reporter expanded
    flutter build apk --debug

The iOS simulator/device build requires macOS and Xcode:

    flutter build ios --no-codesign

## Scope of CI evidence

A successful Flutter CI run proves that the current Dart package analyzes, its automated tests pass, and the Android debug APK compiles. Generated iOS project files are not equivalent to a validated iOS build. Neither Android nor iOS CI proves audio recording quality, real-time DSP performance, external USB audio compatibility, or physical Ui12 protocol compatibility. Those require dedicated device and hardware tests.
