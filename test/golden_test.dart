import 'package:collapsible_floating_nav/collapsible_floating_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const _items = [
  FloatingBottomNavItem(
    icon: Icons.home_outlined,
    selectedIcon: Icons.home,
    label: 'Home',
  ),
  FloatingBottomNavItem(icon: Icons.search, label: 'Search'),
  FloatingBottomNavItem(
    icon: Icons.notifications_outlined,
    selectedIcon: Icons.notifications,
    label: 'Alerts',
    badgeCount: 3,
  ),
  FloatingBottomNavItem(
    icon: Icons.person_outline,
    selectedIcon: Icons.person,
    label: 'Profile',
  ),
];

Widget _scene({
  required Brightness brightness,
  bool collapsed = false,
  bool nested = false,
  FloatingBottomNavbarStyle? style,
}) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: brightness,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF7C3AED),
        brightness: brightness,
      ),
      useMaterial3: true,
    ),
    home: Scaffold(
      extendBody: true,
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 12,
        itemBuilder: (context, i) => Card(
          child: ListTile(title: Text('Item $i')),
        ),
      ),
      bottomNavigationBar: FloatingBottomNavbar(
        items: nested ? _items.sublist(1) : _items,
        selectedIndex: nested ? null : 0,
        collapsed: collapsed,
        onExpand: () {},
        onBack: nested ? () {} : null,
        onDestinationSelected: (_) {},
        style: style ??
            const FloatingBottomNavbarStyle(
              selectedColor: Color(0xFF7C3AED),
            ),
      ),
    ),
  );
}

void main() {
  Future<void> pumpScene(WidgetTester tester, Widget scene) async {
    tester.view.physicalSize = const Size(390, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(scene);
    await tester.pumpAndSettle();
  }

  testWidgets('golden light', (tester) async {
    await pumpScene(tester, _scene(brightness: Brightness.light));
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/light.png'),
    );
  });

  testWidgets('golden dark', (tester) async {
    await pumpScene(tester, _scene(brightness: Brightness.dark));
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/dark.png'),
    );
  });

  testWidgets('golden collapsed', (tester) async {
    await pumpScene(
      tester,
      _scene(brightness: Brightness.light, collapsed: true),
    );
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/collapsed.png'),
    );
  });

  testWidgets('golden nested back', (tester) async {
    await pumpScene(
      tester,
      _scene(brightness: Brightness.light, nested: true),
    );
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/nested.png'),
    );
  });

  testWidgets('golden glass', (tester) async {
    await pumpScene(
      tester,
      _scene(
        brightness: Brightness.light,
        style: const FloatingBottomNavbarStyle(
          selectedColor: Color(0xFF7C3AED),
          surfaceMode: FloatingNavSurfaceMode.glass,
        ),
      ),
    );
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/glass.png'),
    );
  });
}
