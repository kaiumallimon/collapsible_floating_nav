import 'package:material_ui/material_ui.dart';

/// Shared theme for both example entrypoints (main and go_router),
/// so the pages match the bottom navbar's look: accent seed color,
/// Material 3, and no surface tint anywhere.
ThemeData exampleTheme(
  Brightness brightness, {
  Color seedColor = const Color(0xFF7C3AED),
}) {
  final scheme =
      ColorScheme.fromSeed(
        seedColor: seedColor,
        brightness: brightness,
      ).copyWith(
        surfaceTint: Colors.transparent,
        surface: brightness == Brightness.dark
            ? const Color(0xFF121212)
            : Colors.white,
      );
  return ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    scaffoldBackgroundColor: brightness == Brightness.dark
        ? const Color(0xFF121212)
        : Colors.white,
    appBarTheme: const AppBarTheme(surfaceTintColor: Colors.transparent),
    cardTheme: CardThemeData(
      surfaceTintColor: Colors.transparent,
      color: brightness == Brightness.dark
          ? const Color(0xFF171717)
          : Colors.white,
    ),
  );
}
