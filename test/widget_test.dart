import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:calling_app/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    final navigatorKey = GlobalKey<NavigatorState>();

    // Build app with required navigatorKey
    await tester.pumpWidget(MyApp(navigatorKey: navigatorKey));

    // Verify initial counter text
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify counter increment
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
