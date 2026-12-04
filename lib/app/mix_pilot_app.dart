import 'package:material_ui/material_ui.dart';

import 'mix_pilot_theme.dart';
import 'navigation/mix_pilot_shell.dart';

class MixPilotApp extends StatelessWidget {
  const MixPilotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mix Pilot',
      debugShowCheckedModeBanner: false,
      theme: MixPilotTheme.dark,
      home: const MixPilotShell(),
    );
  }
}
