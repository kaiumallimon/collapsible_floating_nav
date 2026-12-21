import 'package:flutter/material.dart';

/// Shared theme for both example entrypoints (main and go_router),
/// so the pages match the bottom navbar's look: accent seed color,
/// Material 3, and no surface tint anywhere.
ThemeData exampleTheme(Brightness brightness) {
  final scheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF7C3AED),
    brightness: brightness,
  ).copyWith(surfaceTint: Colors.transparent);
  return ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    appBarTheme: const AppBarTheme(surfaceTintColor: Colors.transparent),
    cardTheme: const CardThemeData(surfaceTintColor: Colors.transparent),
  );
}
