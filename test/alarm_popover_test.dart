import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/category_screens.dart';

void main() {
  testWidgets('Alarm form popover trigger button launches alarm form popover', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1000, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: PanelsCategoryScreen(),
      ),
    ));

    final buttonFinder = find.text('新建闹钟窗口 (Popup Alarm Form)');
    expect(buttonFinder, findsOneWidget);

    final scrollableFinder = find.byType(SingleChildScrollView);
    await tester.dragUntilVisible(
      buttonFinder,
      scrollableFinder,
      const Offset(0, -200),
    );
    await tester.pumpAndSettle();

    await tester.tap(buttonFinder);
    await tester.pumpAndSettle();

    // Verify New Alarm form is rendered inside popover
    expect(find.text('New Alarm'), findsOneWidget);
    expect(find.byIcon(Icons.check), findsOneWidget);
  });
}
