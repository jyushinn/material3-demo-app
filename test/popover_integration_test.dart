import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/category_screens.dart';
import 'package:m3_demo_app/widgets/d_sheets.dart';

void main() {
  testWidgets('Popover trigger button exists and launches popover', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1000, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: PanelsCategoryScreen(),
      ),
    ));

    final buttonFinder = find.text('Pick Color (Popover)');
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

    expect(find.byType(DSheets), findsOneWidget);
  });
}
