class MixerCapabilityProfile {
  const MixerCapabilityProfile({
    required this.modelName,
    required this.totalInputChannels,
    required this.analogMicPreampInputs,
    required this.comboMicLineSockets,
    required this.dedicatedXlrMicSockets,
    required this.hiZSelectableChannels,
    required this.stereoRcaInputChannels,
    required this.usbPlaybackChannels,
    required this.auxOutputCount,
    required this.fxProcessorCount,
    required this.inputEqBandCount,
    required this.outputGraphicEqBandCount,
    required this.supportsInputHighPassFilter,
    required this.supportsInputGate,
    required this.supportsInputCompressor,
    required this.supportsInputDeEsser,
    required this.supportsOutputGate,
    required this.supportsOutputCompressor,
    required this.supportsSubgroups,
    required this.supportsMuteGroups,
    required this.supportsViewGroups,
    required this.supportsShowsAndSnapshots,
    required this.supportsChannelRecallSafes,
    required this.supportsWifiControl,
    required this.supportsEthernetControl,
    required this.maximumControlDevices,
    required this.supportsUsbPlayback,
    required this.supportsUsbRecording,
    required this.supportsMultitrackRecording,
  });

  final String modelName;
  final int totalInputChannels;
  final int analogMicPreampInputs;
  final int comboMicLineSockets;
  final int dedicatedXlrMicSockets;
  final int hiZSelectableChannels;
  final int stereoRcaInputChannels;
  final int usbPlaybackChannels;
  final int auxOutputCount;
  final int fxProcessorCount;
  final int inputEqBandCount;
  final int outputGraphicEqBandCount;
  final bool supportsInputHighPassFilter;
  final bool supportsInputGate;
  final bool supportsInputCompressor;
  final bool supportsInputDeEsser;
  final bool supportsOutputGate;
  final bool supportsOutputCompressor;
  final bool supportsSubgroups;
  final bool supportsMuteGroups;
  final bool supportsViewGroups;
  final bool supportsShowsAndSnapshots;
  final bool supportsChannelRecallSafes;
  final bool supportsWifiControl;
  final bool supportsEthernetControl;
  final int maximumControlDevices;
  final bool supportsUsbPlayback;
  final bool supportsUsbRecording;
  final bool supportsMultitrackRecording;
}

class MixerCapabilityRegistry {
  const MixerCapabilityRegistry._();

  static const MixerCapabilityProfile soundcraftUi12 =
      MixerCapabilityProfile(
    modelName: 'Soundcraft Ui12',
    totalInputChannels: 12,
    analogMicPreampInputs: 8,
    comboMicLineSockets: 4,
    dedicatedXlrMicSockets: 4,
    hiZSelectableChannels: 2,
    stereoRcaInputChannels: 2,
    usbPlaybackChannels: 2,
    auxOutputCount: 2,
    fxProcessorCount: 3,
    inputEqBandCount: 4,
    outputGraphicEqBandCount: 31,
    supportsInputHighPassFilter: true,
    supportsInputGate: true,
    supportsInputCompressor: true,
    supportsInputDeEsser: true,
    supportsOutputGate: true,
    supportsOutputCompressor: true,
    supportsSubgroups: true,
    supportsMuteGroups: true,
    supportsViewGroups: true,
    supportsShowsAndSnapshots: true,
    supportsChannelRecallSafes: true,
    supportsWifiControl: true,
    supportsEthernetControl: true,
    maximumControlDevices: 10,
    supportsUsbPlayback: true,
    supportsUsbRecording: false,
    supportsMultitrackRecording: false,
  );

  static MixerCapabilityProfile? forModel(String modelName) {
    final String normalized = modelName
        .toLowerCase()
        .replaceAll(' ', '')
        .replaceAll('-', '');

    if (normalized == 'soundcraftui12' || normalized == 'ui12') {
      return soundcraftUi12;
    }

    return null;
  }
}
