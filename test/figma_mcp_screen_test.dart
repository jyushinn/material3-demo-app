import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/figma_mcp_screen.dart';

void main() {
  testWidgets('FigmaMcpScreen parses URL and updates restoration console', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: FigmaMcpScreen(),
        ),
      ),
    );

    expect(find.text('Restore UI Design'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Restoration Console Logs'), findsOneWidget);
    expect(find.text('Live Render Preview'), findsOneWidget);

    // Tap Restore UI Design button
    await tester.tap(find.text('Restore UI Design'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Figma MCP: Connected'), findsOneWidget);
    expect(find.textContaining('[URL] Parsed fileKey'), findsOneWidget);
  });
}
