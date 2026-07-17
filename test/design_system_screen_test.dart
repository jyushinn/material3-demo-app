import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/design_system_screen.dart';

void main() {
  testWidgets('DesignSystemScreen renders 56 total tokens summary and audit cards', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(useMaterial3: true),
        home: const Scaffold(
          body: DesignSystemScreen(),
        ),
      ),
    );

    // Verify Title and Summary Banner
    expect(find.text('Design System Visualizer & Token Audit'), findsOneWidget);
    expect(find.text('Design Tokens Overview'), findsOneWidget);
    expect(find.text('56'), findsOneWidget);
    expect(find.text('TOTAL TOKENS'), findsOneWidget);

    // Verify Section Titles and Badges
    expect(find.text('Color Palette Tokens'), findsOneWidget);
    expect(find.text('Typography Scale Tokens'), findsOneWidget);
    expect(find.text('Border Radius & Elevation Shapes'), findsOneWidget);

    // Verify Color Tokens count badge
    expect(find.text('30 Tokens'), findsOneWidget);
    // Verify Typography Tokens count badge
    expect(find.text('15 Tokens'), findsOneWidget);
    // Verify Radius Tokens count badge
    expect(find.text('5 Tokens'), findsOneWidget);
    // Verify Elevation Tokens count badge
    expect(find.text('6 Tokens'), findsOneWidget);
  });
}
