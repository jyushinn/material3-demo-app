import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/displays_screen.dart';

void main() {
  testWidgets('DisplaysScreen renders grouped and reorderable lists', (WidgetTester tester) async {
    // Scrollbar needs an explicit size context
    tester.view.physicalSize = const Size(1000, 1500);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: DisplaysScreen(),
      ),
    ));

    await tester.pump(const Duration(milliseconds: 500));

    // Verify sections exist
    expect(find.text('Grouped Segmented List (M3 Expressive 打组与分段间距设计)'), findsOneWidget);
    expect(find.text('Ungrouped List (未打组列表 - 间隙分割)'), findsOneWidget);
    expect(find.text('Reorderable List Demo (拖拽列表演示)'), findsOneWidget);

    // Verify checkbox and radio controls exist
    expect(find.text('Multi-choice Item (Checkbox)'), findsOneWidget);
    expect(find.text('Single-choice Item (Radio)'), findsOneWidget);

    // Verify drag handle icon exists
    expect(find.byIcon(Icons.drag_handle), findsWidgets);
  });
}
