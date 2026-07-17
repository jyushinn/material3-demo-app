import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/px_vs_dp_screen.dart';

void main() {
  testWidgets('PxVsDpScreen renders concepts, controls, formulas and visual frames', (WidgetTester tester) async {
    // Set a wide surface size so both preview cards can render side by side
    tester.view.physicalSize = const Size(1200, 1600);
    tester.view.devicePixelRatio = 1.0;

    await tester.pumpWidget(
      const MaterialApp(
        home: PxVsDpScreen(),
      ),
    );

    // Verify Title and concept text
    expect(find.text('PX vs DP 核心原理解析'), findsOneWidget);
    expect(find.text('PX (Pixel)'), findsOneWidget);
    expect(find.text('DP / DIP (Density-Independent Pixel)'), findsOneWidget);

    // Verify Formula card
    expect(find.textContaining('当前模拟屏动态换算结果'), findsOneWidget);

    // Verify Visual Demonstration headers
    expect(find.text('同屏视觉渲染效果对比 Demo Showcase'), findsOneWidget);
    expect(find.textContaining('❌ 设计图若直接使用 PX 数值'), findsOneWidget);
    expect(find.textContaining('✅ 设计图使用 DP / DIP 数值'), findsOneWidget);

    // Test switching SegmentedButton to M3 Button mode
    await tester.tap(find.text('M3 按钮'));
    await tester.pumpAndSettle();

    // Verify Tap Area buttons are rendered
    expect(find.text('Tap Area'), findsNWidgets(2));

    // Reset view size
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}
