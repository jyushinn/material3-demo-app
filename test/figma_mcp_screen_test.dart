import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/figma_mcp_screen.dart';

void main() {
  testWidgets('FigmaMcpScreen renders Agent-Ready Spec sub-tab by default', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: FigmaMcpScreen(),
      ),
    );

    expect(find.text('Design to Code'), findsOneWidget);
    expect(find.text('Agent-Ready Spec (Astryx)'), findsOneWidget);
    expect(find.text('Figma MCP Restorer'), findsOneWidget);

    // Verify Agent-Ready Spec content
    expect(find.text('Astryx-Aligned Agent-Ready Component Spec System'), findsOneWidget);
    expect(find.text('1. Live Component Preview & Controls'), findsOneWidget);
    expect(find.text('2. Usage & Best Practices (Astryx BestPractice Rules)'), findsOneWidget);
    expect(find.text('3. AI Agent Machine-Readable Spec (JSON)'), findsOneWidget);

    // Verify DO / DONT cards
    expect(find.text('DO'), findsWidgets);
    expect(find.text('DON\'T'), findsWidgets);
  });

  testWidgets('FigmaMcpScreen switches to Figma MCP Restorer tab and restores basic dialog', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: FigmaMcpScreen(),
      ),
    );

    await tester.tap(find.text('Figma MCP Restorer'));
    await tester.pumpAndSettle();

    expect(find.text('Restore UI Design'), findsOneWidget);
    expect(find.text('Weather Update'), findsOneWidget);
    expect(find.textContaining('This dialog offers you the most up-to-date weather details'), findsOneWidget);
    expect(find.textContaining('Show Forecast Details for Next 7 Days'), findsOneWidget);
    expect(find.text('Show me later'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
    expect(find.textContaining('已还原的节点视觉规则与交互逻辑'), findsOneWidget);
  });
}
