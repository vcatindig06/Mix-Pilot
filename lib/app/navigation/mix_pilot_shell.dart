import 'package:material_ui/material_ui.dart';

import '../../features/home/presentation/home_section.dart';
import 'section_landing.dart';

class MixPilotShell extends StatefulWidget {
  const MixPilotShell({super.key});

  @override
  State<MixPilotShell> createState() => _MixPilotShellState();
}

class _MixPilotShellState extends State<MixPilotShell> {
  int _selectedIndex = 0;

  static const List<String> _titles = <String>[
    'Home',
    'Analyze',
    'Mixer',
    'Scenes',
    'Settings',
  ];

  static const List<Widget> _sections = <Widget>[
    HomeSection(),
    SectionLanding(
      icon: Icons.graphic_eq,
      title: 'Audio analysis',
      description:
          'Recording, file import, signal measurements, and source analysis '
          'will be added in the audio acquisition and DSP milestones.',
      status: 'Planned · Milestones 2–4',
    ),
    SectionLanding(
      icon: Icons.tune,
      title: 'Soundcraft Ui12',
      description:
          'The mixer profile is documented, but network connection, live '
          'telemetry, and hardware writes are not enabled in this build.',
      status: 'Protocol adapter not implemented',
    ),
    SectionLanding(
      icon: Icons.layers_outlined,
      title: 'Scene library',
      description:
          'Scenes will be stored as versioned, validated configurations. '
          'No generated scene is currently available to apply.',
      status: 'Planned · Milestone 7',
    ),
    SectionLanding(
      icon: Icons.settings_outlined,
      title: 'Settings',
      description:
          'Venue, recording, privacy, and mixer connection settings will be '
          'introduced with their respective functional modules.',
      status: 'Foundation only',
    ),
  ];

  static const List<NavigationDestination> _destinations =
      <NavigationDestination>[
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home),
      label: 'Home',
    ),
    NavigationDestination(
      icon: Icon(Icons.graphic_eq_outlined),
      selectedIcon: Icon(Icons.graphic_eq),
      label: 'Analyze',
    ),
    NavigationDestination(
      icon: Icon(Icons.tune_outlined),
      selectedIcon: Icon(Icons.tune),
      label: 'Mixer',
    ),
    NavigationDestination(
      icon: Icon(Icons.layers_outlined),
      selectedIcon: Icon(Icons.layers),
      label: 'Scenes',
    ),
    NavigationDestination(
      icon: Icon(Icons.settings_outlined),
      selectedIcon: Icon(Icons.settings),
      label: 'Settings',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _selectedIndex,
          children: _sections,
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        destinations: _destinations,
        onDestinationSelected: (int index) {
          setState(() => _selectedIndex = index);
        },
      ),
    );
  }
}
