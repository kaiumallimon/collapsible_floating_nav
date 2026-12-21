import 'package:collapsible_floating_nav_example/go_router_example.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('go_router example nested route shows back button', (
    tester,
  ) async {
    await tester.pumpWidget(const GoRouterExampleApp());
    await tester.pumpAndSettle();
    expect(find.text('Open nested page'), findsOneWidget);

    await tester.tap(find.text('Open nested page'));
    await tester.pumpAndSettle();
    expect(find.text('Home details'), findsOneWidget);
    expect(find.byIcon(Icons.chevron_left), findsOneWidget);

    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();
    expect(find.text('Open nested page'), findsOneWidget);
  });
}
