import 'package:flutter_test/flutter_test.dart';
import 'package:mix_pilot/features/mixer/domain/mixer_capabilities.dart';

void main() {
  group('Soundcraft Ui12 capability profile', () {
    const profile = MixerCapabilityRegistry.soundcraftUi12;

    test('does not confuse mixer channels with mic preamp inputs', () {
      expect(profile.totalInputChannels, 12);
      expect(profile.analogMicPreampInputs, 8);
      expect(profile.hiZSelectableChannels, 2);
    });

    test('models exactly two physical AUX outputs and three FX processors',
        () {
      expect(profile.auxOutputCount, 2);
      expect(profile.fxProcessorCount, 3);
    });

    test('uses the documented input and output EQ topology', () {
      expect(profile.inputEqBandCount, 4);
      expect(profile.outputGraphicEqBandCount, 31);
      expect(profile.supportsInputHighPassFilter, isTrue);
    });

    test('does not claim Ui12 USB recording or multitrack capture', () {
      expect(profile.supportsUsbPlayback, isTrue);
      expect(profile.supportsUsbRecording, isFalse);
      expect(profile.supportsMultitrackRecording, isFalse);
    });

    test('resolves only the explicitly supported mixer model', () {
      expect(MixerCapabilityRegistry.forModel('Ui12'), same(profile));
      expect(
        MixerCapabilityRegistry.forModel('Soundcraft Ui12'),
        same(profile),
      );
      expect(MixerCapabilityRegistry.forModel('Ui24R'), isNull);
    });
  });
}
