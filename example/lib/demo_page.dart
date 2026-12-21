import 'package:collapsible_floating_nav/collapsible_floating_nav.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:material_ui/material_ui.dart';

class DemoPage extends StatefulWidget {
  /// Creates the demo page.
  const DemoPage({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
    required this.accent,
    required this.onAccentChanged,
  });

  /// Whether dark mode is on.
  final bool isDark;

  /// Called when the dark mode switch changes.
  final ValueChanged<bool> onThemeChanged;

  /// Current accent color, shared with the app theme.
  final Color accent;

  /// Called when the accent color changes.
  final ValueChanged<Color> onAccentChanged;

  @override
  State<DemoPage> createState() => _DemoPageState();
}

class _DemoPageState extends State<DemoPage> {
  final _controller = CollapsibleFloatingNavController();
  int _index = 0;
  int _badge = 3;
  bool _glass = false;
  bool _fade = true;
  bool _collapseEnabled = true;
  bool _nested = false;
  bool _outerBorder = false;
  bool _selectedBorder = false;
  double _fadeHeight = 0;
  Color? _barBackground;
  double _borderThickness = 1.2;
  double _borderOpacity = 0.45;
  double _selectedBorderThickness = 1.2;
  double _selectedBorderOpacity = 1;
  CollapsibleFloatingNavLabelVisibility _labels =
      CollapsibleFloatingNavLabelVisibility.always;

  static const _accents = [
    Color(0xFF7C3AED),
    Color(0xFF0EA5E9),
    Color(0xFFF43F5E),
    Color(0xFF16A34A),
    Color(0xFFF97316),
  ];

  List<CollapsibleFloatingNavItem> get _items => [
    const CollapsibleFloatingNavItem(
      icon: FluentIcons.home_24_regular,
      selectedIcon: FluentIcons.home_24_filled,
      label: 'Home',
    ),
    const CollapsibleFloatingNavItem(
      icon: FluentIcons.search_24_regular,
      selectedIcon: FluentIcons.search_24_filled,
      label: 'Search',
    ),
    CollapsibleFloatingNavItem(
      icon: FluentIcons.alert_24_regular,
      selectedIcon: FluentIcons.alert_24_filled,
      label: 'Notifications',
      badgeCount: _badge,
    ),
    const CollapsibleFloatingNavItem(
      icon: FluentIcons.person_24_regular,
      selectedIcon: FluentIcons.person_24_filled,
      label: 'Profile',
    ),
    const CollapsibleFloatingNavItem(
      icon: FluentIcons.heart_24_regular,
      selectedIcon: FluentIcons.heart_24_filled,
      label: 'Favorites',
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
      appBar: AppBar(title: const Text('Collapsible Floating Nav')),
      body: NotificationListener<ScrollNotification>(
        onNotification: _controller.handleScrollNotification,
        child: ListView.builder(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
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
          return CollapsibleFloatingNav(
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
            style: CollapsibleFloatingNavStyle(
              selectedColor: widget.accent,
              backgroundColor: _barBackground,
              surfaceMode: _glass
                  ? CollapsibleFloatingNavSurfaceMode.glass
                  : CollapsibleFloatingNavSurfaceMode.solid,
              labelVisibility: _labels,
              showFadeGradient: _fade,
              fadeHeight: _fadeHeight,
              borderColor: _outerBorder ? widget.accent : null,
              borderWidth: _borderThickness,
              borderOpacity: _borderOpacity,
              indicatorBorderColor: _selectedBorder ? widget.accent : null,
              indicatorBorderWidth: _selectedBorderThickness,
              indicatorBorderOpacity: _selectedBorderOpacity,
              badgeBorderColor: _outerBorder ? Colors.white : null,
              badgeBorderWidth: 1.5,
              backButtonBorderColor: _outerBorder
                  ? widget.accent.withValues(alpha: 0.45)
                  : null,
              backButtonBorderWidth: 1.2,
              enableHaptics: true,
            ),
          );
        },
      ),
    );
  }

  Widget _sliderRow(
    String label,
    double value,
    double max,
    ValueChanged<double> onChanged,
  ) {
    return Row(
      children: [
        SizedBox(width: 130, child: Text(label)),
        Expanded(
          child: Slider(value: value, max: max, onChanged: onChanged),
        ),
        SizedBox(
          width: 36,
          child: Text(value.toStringAsFixed(2), textAlign: TextAlign.end),
        ),
      ],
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
              title: const Text('Scroll collapse'),
              subtitle: const Text('Shrink to one item while scrolling'),
              value: _collapseEnabled,
              onChanged: (v) => setState(() {
                _collapseEnabled = v;
                _controller.enabled = v;
              }),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Outer border'),
              subtitle: const Text('Pill, back button and badge border'),
              value: _outerBorder,
              onChanged: (v) => setState(() => _outerBorder = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Selected item border'),
              value: _selectedBorder,
              onChanged: (v) => setState(() => _selectedBorder = v),
            ),
            _sliderRow(
              'Outer thickness',
              _borderThickness,
              4,
              (v) => setState(() => _borderThickness = v),
            ),
            _sliderRow(
              'Outer opacity',
              _borderOpacity,
              1,
              (v) => setState(() => _borderOpacity = v),
            ),
            _sliderRow(
              'Selected thickness',
              _selectedBorderThickness,
              4,
              (v) => setState(() => _selectedBorderThickness = v),
            ),
            _sliderRow(
              'Selected opacity',
              _selectedBorderOpacity,
              1,
              (v) => setState(() => _selectedBorderOpacity = v),
            ),
            Row(
              children: [
                const Text('Fade height'),
                Expanded(
                  child: Slider(
                    value: _fadeHeight,
                    max: 80,
                    divisions: 8,
                    label: '${_fadeHeight.round()}',
                    onChanged: (v) => setState(() => _fadeHeight = v),
                  ),
                ),
                Text('${_fadeHeight.round()}'),
              ],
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
            SegmentedButton<CollapsibleFloatingNavLabelVisibility>(
              segments: const [
                ButtonSegment(
                  value: CollapsibleFloatingNavLabelVisibility.always,
                  label: Text('Always'),
                ),
                ButtonSegment(
                  value: CollapsibleFloatingNavLabelVisibility.selectedOnly,
                  label: Text('Selected'),
                ),
                ButtonSegment(
                  value: CollapsibleFloatingNavLabelVisibility.never,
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
                      onTap: () => widget.onAccentChanged(color),
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor: color,
                        child: widget.accent == color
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
            const Text('Navbar background'),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final entry in <(String, Color?)>[
                  ('Default', null),
                  ('White', Colors.white),
                  ('Black', Colors.black),
                  ('Accent tint', widget.accent.withValues(alpha: 0.15)),
                ])
                  ChoiceChip(
                    label: Text(entry.$1),
                    selected: _barBackground == entry.$2,
                    onSelected: (_) =>
                        setState(() => _barBackground = entry.$2),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Text('Notifications badge'),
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
