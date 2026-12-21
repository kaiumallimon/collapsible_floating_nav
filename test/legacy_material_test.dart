// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:collapsible_floating_nav/collapsible_floating_nav.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as mui;

void main() {
  testWidgets('works inside a legacy material.dart app', (tester) async {
    var backed = false;
    await tester.pumpWidget(
      legacy.MaterialApp(
        home: legacy.Scaffold(
          extendBody: true,
          body: const legacy.SizedBox.expand(),
          bottomNavigationBar: CollapsibleFloatingNav(
            selectedIndex: null,
            onBack: () => backed = true,
            onDestinationSelected: (_) {},
            items: const [
              CollapsibleFloatingNavItem(
                icon: mui.Icons.home,
                label: 'Home',
                tooltip: 'Go home',
              ),
              CollapsibleFloatingNavItem(
                icon: mui.Icons.search,
                label: 'Search',
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.tap(find.byIcon(mui.Icons.chevron_left));
    expect(backed, isTrue);
  });

  testWidgets('collapsed and dark inside a legacy material.dart app', (
    tester,
  ) async {
    await tester.pumpWidget(
      legacy.MaterialApp(
        theme: legacy.ThemeData.dark(),
        home: legacy.Scaffold(
          extendBody: true,
          body: const legacy.SizedBox.expand(),
          bottomNavigationBar: CollapsibleFloatingNav(
            selectedIndex: 1,
            collapsed: true,
            onExpand: () {},
            onDestinationSelected: (_) {},
            items: const [
              CollapsibleFloatingNavItem(icon: mui.Icons.home, label: 'Home'),
              CollapsibleFloatingNavItem(
                icon: mui.Icons.search,
                label: 'Search',
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byIcon(mui.Icons.search), findsWidgets);
  });
}
