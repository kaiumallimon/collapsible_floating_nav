import 'package:floating_bottom_navbar/floating_bottom_navbar.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

void main() => runApp(const ExampleApp());

/// Example app demonstrating floating_bottom_navbar.
class ExampleApp extends StatefulWidget {
  /// Creates the example app.
  const ExampleApp({super.key});

  @override
  State<ExampleApp> createState() => _ExampleAppState();
}

class _ExampleAppState extends State<ExampleApp> {
  ThemeMode _themeMode = ThemeMode.light;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'floating_bottom_navbar example',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF7C3AED)),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7C3AED),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: DemoPage(
        isDark: _themeMode == ThemeMode.dark,
        onThemeChanged: (dark) => setState(
          () => _themeMode = dark ? ThemeMode.dark : ThemeMode.light,
        ),
      ),
    );
  }
}

/// Demo page with a control panel and scrollable content.
class DemoPage extends StatefulWidget {
  /// Creates the demo page.
  const DemoPage({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  /// Whether dark mode is on.
  final bool isDark;

  /// Called when the dark mode switch changes.
  final ValueChanged<bool> onThemeChanged;

  @override
  State<DemoPage> createState() => _DemoPageState();
}

class _DemoPageState extends State<DemoPage> {
  final _controller = FloatingBottomNavbarController();
  int _index = 0;
  int _badge = 3;
  bool _glass = false;
  bool _fade = true;
  bool _nested = false;
  FloatingNavLabelVisibility _labels = FloatingNavLabelVisibility.always;
  Color _accent = const Color(0xFF7C3AED);

  static const _accents = [
    Color(0xFF7C3AED),
    Color(0xFF0EA5E9),
    Color(0xFFF43F5E),
    Color(0xFF16A34A),
    Color(0xFFF97316),
  ];

  List<FloatingBottomNavItem> get _items => [
    const FloatingBottomNavItem(
      icon: FluentIcons.home_24_regular,
      selectedIcon: FluentIcons.home_24_filled,
      label: 'Home',
    ),
    const FloatingBottomNavItem(
      icon: FluentIcons.stethoscope_24_regular,
      selectedIcon: FluentIcons.stethoscope_24_filled,
      label: 'Doctors',
    ),
    const FloatingBottomNavItem(
      icon: FluentIcons.pill_24_regular,
      selectedIcon: FluentIcons.pill_24_filled,
      label: 'Medicines',
    ),
    FloatingBottomNavItem(
      icon: FluentIcons.chat_24_regular,
      selectedIcon: FluentIcons.chat_24_filled,
      label: 'Messages',
      badgeCount: _badge,
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final allItems = _items;
    final visibleItems = _nested
        ? [
            for (int i = 0; i < allItems.length; i++)
              if (i != _index) allItems[i],
          ]
        : allItems;
    final visibleIndices = _nested
        ? [
            for (int i = 0; i < allItems.length; i++)
              if (i != _index) i,
          ]
        : [for (int i = 0; i < allItems.length; i++) i];

    return Scaffold(
      extendBody: true,
      appBar: AppBar(title: const Text('floating_bottom_navbar')),
      body: NotificationListener<ScrollNotification>(
        onNotification: _controller.handleScrollNotification,
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 140),
          itemCount: 31,
          itemBuilder: (context, i) {
            if (i == 0) return _controlPanel(context);
            return Card(
              child: ListTile(
                leading: CircleAvatar(child: Text('$i')),
                title: Text('${allItems[_index].label} item $i'),
                subtitle: const Text(
                  'Scroll down: the bar shrinks to a circle. '
                  'Scroll up: it comes back.',
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: ValueListenableBuilder<bool>(
        valueListenable: _controller.collapsed,
        builder: (context, collapsed, _) {
          return FloatingBottomNavbar(
            items: visibleItems,
            selectedIndex: _nested ? null : _index,
            collapsed: collapsed,
            onExpand: _controller.expand,
            onBack: _nested ? () => setState(() => _nested = false) : null,
            onDestinationSelected: (visiblePos) {
              setState(() {
                _index = visibleIndices[visiblePos];
                _nested = false;
              });
              _controller.reset();
            },
            style: FloatingBottomNavbarStyle(
              selectedColor: _accent,
              surfaceMode: _glass
                  ? FloatingNavSurfaceMode.glass
                  : FloatingNavSurfaceMode.solid,
              labelVisibility: _labels,
              showFadeGradient: _fade,
              enableHaptics: true,
            ),
          );
        },
      ),
    );
  }

  Widget _controlPanel(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Control panel',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Dark mode'),
              value: widget.isDark,
              onChanged: widget.onThemeChanged,
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Glass surface (blur)'),
              subtitle: const Text('Off = solid, best performance'),
              value: _glass,
              onChanged: (v) => setState(() => _glass = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Fade gradient behind bar'),
              subtitle: const Text('Off = content shows through fully'),
              value: _fade,
              onChanged: (v) => setState(() => _fade = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Nested route (detached back button)'),
              value: _nested,
              onChanged: (v) => setState(() => _nested = v),
            ),
            const SizedBox(height: 8),
            const Text('Labels'),
            const SizedBox(height: 6),
            SegmentedButton<FloatingNavLabelVisibility>(
              segments: const [
                ButtonSegment(
                  value: FloatingNavLabelVisibility.always,
                  label: Text('Always'),
                ),
                ButtonSegment(
                  value: FloatingNavLabelVisibility.selectedOnly,
                  label: Text('Selected'),
                ),
                ButtonSegment(
                  value: FloatingNavLabelVisibility.never,
                  label: Text('Never'),
                ),
              ],
              selected: {_labels},
              onSelectionChanged: (s) => setState(() => _labels = s.first),
            ),
            const SizedBox(height: 12),
            const Text('Accent color'),
            const SizedBox(height: 6),
            Row(
              children: [
                for (final color in _accents)
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: GestureDetector(
                      onTap: () => setState(() => _accent = color),
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor: color,
                        child: _accent == color
                            ? const Icon(
                                Icons.check,
                                size: 16,
                                color: Colors.white,
                              )
                            : null,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Text('Messages badge'),
                const Spacer(),
                IconButton(
                  onPressed: () =>
                      setState(() => _badge = _badge > 0 ? _badge - 1 : 0),
                  icon: const Icon(Icons.remove_circle_outline),
                ),
                Text('$_badge'),
                IconButton(
                  onPressed: () => setState(() => _badge++),
                  icon: const Icon(Icons.add_circle_outline),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
