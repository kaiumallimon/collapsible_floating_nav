import 'package:collapsible_floating_nav_example/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('example shows control panel and nav bar', (tester) async {
    await tester.pumpWidget(const ExampleApp());
    expect(find.text('Control panel'), findsOneWidget);
    expect(find.text('Home'), findsWidgets);
    expect(find.text('Notifications'), findsOneWidget);
  });
}
