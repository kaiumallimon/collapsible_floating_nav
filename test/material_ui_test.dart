import 'package:collapsible_floating_nav/collapsible_floating_nav.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _items = [
  CollapsibleFloatingNavItem(
    icon: Icons.home_outlined,
    selectedIcon: Icons.home,
    label: 'Home',
  ),
  CollapsibleFloatingNavItem(icon: Icons.search, label: 'Search'),
  CollapsibleFloatingNavItem(icon: Icons.person_outline, label: 'Profile'),
];

Widget _app({
  required Widget bar,
  ThemeData? theme,
  ThemeData? darkTheme,
  ThemeMode themeMode = ThemeMode.system,
}) {
  return MaterialApp(
    theme: theme,
    darkTheme: darkTheme,
    themeMode: themeMode,
    home: Scaffold(
      extendBody: true,
      body: const SizedBox.expand(),
      bottomNavigationBar: bar,
    ),
  );
}

void main() {
  testWidgets('follows app ColorScheme and dark mode under material_ui', (
    tester,
  ) async {
    const scheme = ColorScheme.dark(primary: Color(0xFF00FF00));
    await tester.pumpWidget(
      _app(
        themeMode: ThemeMode.dark,
        darkTheme: ThemeData(colorScheme: scheme, useMaterial3: true),
        bar: CollapsibleFloatingNav(
          items: _items,
          selectedIndex: 0,
          onDestinationSelected: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    final icon = tester.widget<Icon>(find.byIcon(Icons.home).first);
    expect(icon.color, scheme.primary);
    expect(tester.takeException(), isNull);
  });

  testWidgets('theme extension works under material_ui', (tester) async {
    await tester.pumpWidget(
      _app(
        theme: ThemeData(
          useMaterial3: true,
          extensions: const [
            CollapsibleFloatingNavTheme(
              style: CollapsibleFloatingNavStyle(
                selectedColor: Color(0xFFFF0000),
              ),
            ),
          ],
        ),
        bar: CollapsibleFloatingNav(
          items: _items,
          selectedIndex: 1,
          onDestinationSelected: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    final icon = tester.widget<Icon>(find.byIcon(Icons.search).first);
    expect(icon.color, const Color(0xFFFF0000));
  });

  testWidgets('back button renders and works under material_ui', (
    tester,
  ) async {
    var backed = false;
    await tester.pumpWidget(
      _app(
        bar: CollapsibleFloatingNav(
          items: _items,
          selectedIndex: null,
          onBack: () => backed = true,
          onDestinationSelected: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.chevron_left), findsOneWidget);
    await tester.tap(find.byIcon(Icons.chevron_left));
    expect(backed, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('collapsed button shows selected tab under material_ui', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        bar: CollapsibleFloatingNav(
          items: _items,
          selectedIndex: 1,
          collapsed: true,
          onExpand: () {},
          onDestinationSelected: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    final search = tester.widget<Icon>(find.byIcon(Icons.search).last);
    expect(search.size, 24);
  });
}
