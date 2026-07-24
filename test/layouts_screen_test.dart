import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/layouts_screen.dart';

void main() {
  testWidgets('LayoutsCategoryScreen renders sections and triggers dialogs', (WidgetTester tester) async {
    // Set a larger surface size so all layout components are visible in test
    tester.view.physicalSize = const Size(1200, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: LayoutsCategoryScreen(),
        ),
      ),
    );

    // Verify section titles exist
    expect(find.text('布局 (Layouts & Dialog Positioning)'), findsOneWidget);
    expect(find.text('1. 全屏布局 (Full-Screen Layout)'), findsOneWidget);
    expect(find.text('2. 分栏布局 (Split-Screen / Multi-Pane Layout)'), findsOneWidget);
    expect(find.text('3. 分栏布局安卓实现方式 (Android Jetpack Compose)'), findsOneWidget);

    // Verify Full-Screen dialog trigger button
    final fullScreenDialogBtn = find.text('触发全屏 Dialog');
    expect(fullScreenDialogBtn, findsOneWidget);

    // Tap full screen dialog button
    await tester.tap(fullScreenDialogBtn);
    await tester.pumpAndSettle();

    // Verify dialog appeared
    expect(find.text('全屏布局 Dialog'), findsOneWidget);

    // Dismiss dialog
    await tester.tap(find.text('关闭 (Close)'));
    await tester.pumpAndSettle();

    // Scroll to split screen section
    final leftBtn = find.text('左栏弹框');
    expect(leftBtn, findsOneWidget);

    // Tap Left Pane Dialog button
    await tester.tap(leftBtn);
    await tester.pumpAndSettle();

    expect(find.text('Left Pane (左栏) 全局 Dialog'), findsOneWidget);
    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();
  });
}
