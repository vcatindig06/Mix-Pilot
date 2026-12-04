import 'package:material_ui/material_ui.dart';

class MixPilotTheme {
  const MixPilotTheme._();

  static const Color background = Color(0xFF0B1014);
  static const Color surface = Color(0xFF151C22);
  static const Color raisedSurface = Color(0xFF1D262E);
  static const Color accent = Color(0xFF61D8BE);
  static const Color mutedText = Color(0xFF9AA8B2);

  static ThemeData get dark {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: accent,
      brightness: Brightness.dark,
    ).copyWith(
      primary: accent,
      secondary: const Color(0xFFE5B96D),
      surface: surface,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      dividerColor: const Color(0xFF2B353E),
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        foregroundColor: Colors.white,
        centerTitle: false,
        elevation: 0,
      ),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: Color(0xFF25443F),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
      textTheme: const TextTheme(
        bodyMedium: TextStyle(color: Color(0xFFD7E0E6)),
        bodySmall: TextStyle(color: mutedText),
        titleLarge: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
        titleMedium: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
