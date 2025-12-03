// test/widget_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:capstone/main.dart';
import 'package:capstone/providers/theme_provider.dart';

void main() {
  testWidgets('Chat screen shows app bar', (WidgetTester tester) async {
    // Create ThemeProvider instance for testing
    final themeProvider = ThemeProvider();

    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp(themeProvider: themeProvider));

    // Verify that app bar with title exists
    expect(find.text('AI Chat'), findsOneWidget);

    // Verify that input field exists
    expect(find.byType(TextField), findsOneWidget);

    // Verify that send button exists
    expect(find.byIcon(Icons.send), findsOneWidget);
  });
}
