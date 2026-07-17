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
    expect(find.textContaining('Token (Design Tokens'), findsOneWidget);
    expect(find.text('Live Render Preview'), findsOneWidget);

    // Tap Restore UI Design button
    await tester.tap(find.text('Restore UI Design'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Figma MCP: Connected'), findsOneWidget);
    expect(find.textContaining('Design Tokens (绑定变量'), findsOneWidget);
  });

  testWidgets('FigmaMcpScreen restores SynthNote Desktop Dashboard for MCP 测试画板 T', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: FigmaMcpScreen(),
        ),
      ),
    );

    // Tap MCP 测试画板 T preset chip
    final chip = find.text('MCP 测试画板 T (0:1)');
    expect(chip, findsOneWidget);
    await tester.ensureVisible(chip);
    await tester.tap(chip, warnIfMissed: false);
    await tester.pumpAndSettle();

    // Verify restored SynthNote elements
    expect(find.text('SYNTH_NOTE_V1'), findsOneWidget);
    expect(find.text('OPERATOR_01'), findsOneWidget);
    expect(find.text('MEMO_2026_07_12.OPUS'), findsOneWidget);
    expect(find.text('IDE_BRAINSTORM_SESSION.OPUS'), findsOneWidget);
  });

  testWidgets('FigmaMcpScreen restores currently selected Basic Dialog Spec Node 60858:4804', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: FigmaMcpScreen(),
        ),
      ),
    );

    // Verify default selected preset is Basic Dialog Specs & Interaction Rules
    expect(find.text('Weather Update'), findsOneWidget);
    expect(find.textContaining('This dialog offers you the most up-to-date weather details'), findsOneWidget);
    expect(find.textContaining('Show Forecast Details for Next 7 Days'), findsOneWidget);
    expect(find.text('Show me later'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
    expect(find.textContaining('已还原的节点视觉规则与交互逻辑'), findsOneWidget);
  });
}



