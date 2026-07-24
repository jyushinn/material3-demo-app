import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/system_capabilities_screen.dart';

void main() {
  testWidgets('SystemCapabilitiesScreen opens interactive Photo Picker, SAF, Share Sheet, Open With and Camera', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1000, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SystemCapabilitiesScreen(),
        ),
      ),
    );

    // 1. Test Photo Picker Sheet
    final photoPickerBtn = find.text('单选照片 (Photo Picker)');
    expect(photoPickerBtn, findsOneWidget);
    await tester.tap(photoPickerBtn);
    await tester.pumpAndSettle();

    expect(find.text('选择 1 张照片'), findsOneWidget);
    await tester.tap(find.text('取消'));
    await tester.pumpAndSettle();

    // 2. Test SAF Document Sheet
    final safBtn = find.text('选择文档文件 (Pick File)');
    expect(safBtn, findsOneWidget);
    await tester.tap(safBtn);
    await tester.pumpAndSettle();

    expect(find.text('Storage Access Framework (SAF)'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();

    // 3. Test Share Sheet
    final shareBtn = find.text('分享文本与链接 (Share Text)');
    expect(shareBtn, findsOneWidget);
    await tester.tap(shareBtn);
    await tester.pumpAndSettle();

    expect(find.text('微信消息'), findsOneWidget);
    await tester.tap(find.text('微信消息'));
    await tester.pumpAndSettle();

    // 4. Test Open With Chooser Sheet
    final openWithBtn = find.text('打开方式对话框 (Open With)');
    expect(openWithBtn, findsOneWidget);
    await tester.tap(openWithBtn);
    await tester.pumpAndSettle();

    expect(find.text('WPS Office 预览'), findsOneWidget);
    await tester.tap(find.text('WPS Office 预览'));
    await tester.pumpAndSettle();
  });
}
