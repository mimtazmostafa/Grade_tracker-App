import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:grade_tracker/main.dart';

void main() {
  testWidgets('App boots and shows the Add Subject title', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GradeTrackerApp());
    await tester.pumpAndSettle();

    // The first screen's AppBar title is "Add Subject".
    expect(find.text('Add Subject'), findsOneWidget);

    // Bottom nav destinations are rendered.
    expect(find.text('Add'), findsOneWidget);
    expect(find.text('Subjects'), findsOneWidget);
    expect(find.text('Summary'), findsOneWidget);
  });

  testWidgets('Theme toggle flips between light and dark mode', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GradeTrackerApp());
    await tester.pumpAndSettle();

    // Light mode icon initially.
    expect(find.byIcon(Icons.dark_mode), findsOneWidget);

    // Tap to toggle to dark.
    await tester.tap(find.byIcon(Icons.dark_mode));
    await tester.pumpAndSettle();

    // Dark mode icon now showing.
    expect(find.byIcon(Icons.light_mode), findsOneWidget);
  });
}
