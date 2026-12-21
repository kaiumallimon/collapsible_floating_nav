import 'package:floating_bottom_navbar/floating_bottom_navbar.dart';
import 'package:flutter/material.dart';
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
  FloatingBottomNavItem(
    icon: Icons.home_outlined,
    selectedIcon: Icons.home,
    label: 'Home',
  ),
  FloatingBottomNavItem(icon: Icons.search, label: 'Search', badgeCount: 120),
  FloatingBottomNavItem(icon: Icons.person_outline, label: 'Profile'),
];

void main() {
  testWidgets('renders items and capped badge', (tester) async {
    await tester.pumpWidget(
      _app(
        FloatingBottomNavbar(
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
        FloatingBottomNavbar(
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
        FloatingBottomNavbar(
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
        FloatingBottomNavbar(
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

  testWidgets('bar hugs the bottom, does not expand to fill height',
      (tester) async {
    await tester.pumpWidget(
      _app(
        FloatingBottomNavbar(
          items: _items,
          selectedIndex: 0,
          onDestinationSelected: (_) {},
        ),
      ),
    );
    final size = tester.getSize(find.byType(FloatingBottomNavbar));
    final bottom = tester.getBottomLeft(find.byType(FloatingBottomNavbar)).dy;
    expect(size.height, lessThan(150));
    expect(bottom, closeTo(600, 1));
  });

  testWidgets('toggling back button does not overflow', (tester) async {
    Widget bar(bool nested) => _app(
          FloatingBottomNavbar(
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
}
