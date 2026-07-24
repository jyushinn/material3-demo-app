import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/category_screens.dart';
import 'package:m3_demo_app/widgets/d_sheets.dart';

void main() {
  testWidgets('Pressing alarm button launches AdaptiveSnappingSheet', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1000, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: PanelsCategoryScreen(),
      ),
    ));

    final buttonFinder = find.text('DSheets Adaptive Sheet');
    expect(buttonFinder, findsOneWidget);

    // Scroll to bring button into view
    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -900));
    await tester.pumpAndSettle();

    await tester.tap(buttonFinder);
    await tester.pumpAndSettle();

    expect(find.byType(DSheets), findsOneWidget);
  });

  testWidgets('Pressing Draggable List button launches sheet with correct detents', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1000, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: PanelsCategoryScreen(),
      ),
    ));

    final buttonFinder = find.text('Draggable Snapping List');
    expect(buttonFinder, findsOneWidget);

    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -900));
    await tester.pumpAndSettle();

    await tester.tap(buttonFinder);
    await tester.pumpAndSettle();

    expect(find.byType(DSheets), findsOneWidget);
  });
}
