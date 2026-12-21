import 'package:material_ui/material_ui.dart';

import 'demo_page.dart';
import 'theme.dart';

/// Example app demonstrating collapsible_floating_nav.
class ExampleApp extends StatefulWidget {
  /// Creates the example app.
  const ExampleApp({super.key});

  @override
  State<ExampleApp> createState() => _ExampleAppState();
}

class _ExampleAppState extends State<ExampleApp> {
  ThemeMode _themeMode = ThemeMode.light;
  Color _accent = const Color(0xFF7C3AED);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'collapsible_floating_nav example',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: exampleTheme(Brightness.light, seedColor: _accent),
      darkTheme: exampleTheme(Brightness.dark, seedColor: _accent),
      home: DemoPage(
        isDark: _themeMode == ThemeMode.dark,
        accent: _accent,
        onAccentChanged: (color) => setState(() => _accent = color),
        onThemeChanged: (dark) => setState(
          () => _themeMode = dark ? ThemeMode.dark : ThemeMode.light,
        ),
      ),
    );
  }
}
