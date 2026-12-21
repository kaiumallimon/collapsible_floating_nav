import 'package:collapsible_floating_nav/collapsible_floating_nav.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _app(Widget bar) {
  return MaterialApp(
    home: Scaffold(
      extendBody: true,
      body: const SizedBox(),
      bottomNavigationBar: bar,
    ),
  );
}

const _items = [
  CollapsibleFloatingNavItem(
    icon: Icons.home_outlined,
    selectedIcon: Icons.home,
    label: 'Home',
  ),
  CollapsibleFloatingNavItem(
    icon: Icons.search,
    label: 'Search',
    badgeCount: 120,
  ),
  CollapsibleFloatingNavItem(icon: Icons.person_outline, label: 'Profile'),
];

void main() {
  testWidgets('renders items and capped badge', (tester) async {
    await tester.pumpWidget(
      _app(
        CollapsibleFloatingNav(
          items: _items,
          selectedIndex: 0,
          onDestinationSelected: (_) {},
        ),
      ),
    );
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Search'), findsOneWidget);
    expect(find.text('99+'), findsOneWidget);
  });

  testWidgets('tap fires destination callback', (tester) async {
    int? tapped;
    await tester.pumpWidget(
      _app(
        CollapsibleFloatingNav(
          items: _items,
          selectedIndex: 0,
          onDestinationSelected: (i) => tapped = i,
        ),
      ),
    );
    await tester.tap(find.text('Profile'));
    expect(tapped, 2);
  });

  testWidgets('collapsed tap expands instead of navigating', (tester) async {
    var expanded = false;
    int? tapped;
    await tester.pumpWidget(
      _app(
        CollapsibleFloatingNav(
          items: _items,
          selectedIndex: 0,
          collapsed: true,
          onExpand: () => expanded = true,
          onDestinationSelected: (i) => tapped = i,
        ),
      ),
    );
    await tester.tap(find.byIcon(Icons.home).last);
    expect(expanded, isTrue);
    expect(tapped, isNull);
  });

  testWidgets('back button shows and fires', (tester) async {
    var backed = false;
    await tester.pumpWidget(
      _app(
        CollapsibleFloatingNav(
          items: _items,
          selectedIndex: null,
          onBack: () => backed = true,
          onDestinationSelected: (_) {},
        ),
      ),
    );
    await tester.tap(find.byIcon(Icons.chevron_left));
    expect(backed, isTrue);
  });

  testWidgets('bar hugs the bottom, does not expand to fill height', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        CollapsibleFloatingNav(
          items: _items,
          selectedIndex: 0,
          onDestinationSelected: (_) {},
        ),
      ),
    );
    final size = tester.getSize(find.byType(CollapsibleFloatingNav));
    final bottom = tester.getBottomLeft(find.byType(CollapsibleFloatingNav)).dy;
    expect(size.height, lessThan(150));
    expect(bottom, closeTo(600, 1));
  });

  testWidgets('toggling back button does not overflow', (tester) async {
    Widget bar(bool nested) => _app(
      CollapsibleFloatingNav(
        items: _items,
        selectedIndex: nested ? null : 0,
        onBack: nested ? () {} : null,
        onDestinationSelected: (_) {},
      ),
    );
    await tester.pumpWidget(bar(false));
    await tester.pumpWidget(bar(true));
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.takeException(), isNull);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(bar(false));
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.takeException(), isNull);
  });

  testWidgets('nested collapsed shows only back, tap expands first', (
    tester,
  ) async {
    var backed = false;
    var expanded = false;
    await tester.pumpWidget(
      _app(
        CollapsibleFloatingNav(
          items: _items,
          selectedIndex: null,
          collapsed: true,
          onExpand: () => expanded = true,
          onBack: () => backed = true,
          onDestinationSelected: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    // Only the back chevron is visible; the collapsed circle is gone.
    expect(find.byIcon(Icons.chevron_left), findsOneWidget);
    // Pill is shrunk to zero width behind the back button.
    final pill = find.byType(AnimatedContainer).last;
    expect(tester.getSize(pill).width, 0);
    await tester.tap(find.byIcon(Icons.chevron_left));
    expect(expanded, isTrue);
    expect(backed, isFalse);
  });

  test('fewer than 2 items is rejected', () {
    expect(
      () => CollapsibleFloatingNav(
        items: const [
          CollapsibleFloatingNavItem(icon: Icons.circle, label: 'Only'),
        ],
        selectedIndex: 0,
        onDestinationSelected: (_) {},
      ),
      throwsAssertionError,
    );
  });

  test('more than 5 items is rejected', () {
    expect(
      () => CollapsibleFloatingNav(
        items: List.generate(
          6,
          (i) =>
              CollapsibleFloatingNavItem(icon: Icons.circle, label: 'Item $i'),
        ),
        selectedIndex: 0,
        onDestinationSelected: (_) {},
      ),
      throwsAssertionError,
    );
  });
}
