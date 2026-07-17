import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/figma_mcp_screen.dart';

void main() {
  testWidgets('FigmaMcpScreen renders MCP connection status and presets', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: FigmaMcpScreen(),
        ),
      ),
    );

    expect(find.textContaining('Figma Desktop MCP'), findsOneWidget);
    expect(find.textContaining('Connected'), findsOneWidget);
    expect(find.text('Live Render Preview'), findsOneWidget);
    expect(find.text('Generated Flutter M3 Code'), findsOneWidget);
  });
}
