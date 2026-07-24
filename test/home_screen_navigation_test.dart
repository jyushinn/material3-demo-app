import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/main.dart';

void main() {
  testWidgets('HomeScreen drawer contains M3 category destinations and Design System', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('标题栏 (App Bars)'), findsWidgets);
    expect(find.text('按钮 (Buttons)'), findsWidgets);
    expect(find.text('弹框 (Dialogs)'), findsWidgets);

    // Scroll down the drawer scrollable to find offscreen items
    final drawerScrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('设计系统 (Tokens Audit)'),
      100.0,
      scrollable: drawerScrollable,
    );

    expect(find.text('设计系统 (Tokens Audit)'), findsWidgets);
  });
}
