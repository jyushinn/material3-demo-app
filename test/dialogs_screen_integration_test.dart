import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/dialogs_screen.dart';
import 'package:m3_demo_app/widgets/adaptive_panel.dart';

void main() {
  testWidgets('Pressing alarm button launches AdaptiveSnappingSheet', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1000, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: DialogsScreen(
          seedColor: Colors.deepPurple,
          onSeedColorChanged: (c) {},
        ),
      ),
    ));

    final buttonFinder = find.text('Create Alarm (iOS Adaptive Sheet)');
    expect(buttonFinder, findsOneWidget);

    // Scroll to bring button into view
    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -900));
    await tester.pumpAndSettle();

    await tester.tap(buttonFinder);
    await tester.pumpAndSettle();

    expect(find.byType(AdaptivePanel), findsOneWidget);
  });

  testWidgets('Pressing Draggable List button launches sheet with correct detents', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1000, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: DialogsScreen(
          seedColor: Colors.deepPurple,
          onSeedColorChanged: (c) {},
        ),
      ),
    ));

    final buttonFinder = find.text('Draggable List (Medium/Large Only)');
    expect(buttonFinder, findsOneWidget);

    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -900));
    await tester.pumpAndSettle();

    await tester.tap(buttonFinder);
    await tester.pumpAndSettle();

    final sheetFinder = find.byType(AdaptivePanel);
    expect(sheetFinder, findsOneWidget);
    
    final AdaptivePanel sheet = tester.widget(sheetFinder);
    expect(sheet.detents, equals([0.5, 0.88]));
    expect(sheet.isDraggable, isTrue);
  });

  testWidgets('Pressing Fixed Fullscreen List button launches non-draggable sheet', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1000, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: DialogsScreen(
          seedColor: Colors.deepPurple,
          onSeedColorChanged: (c) {},
        ),
      ),
    ));

    final buttonFinder = find.text('Fixed Fullscreen List (No Resize)');
    expect(buttonFinder, findsOneWidget);

    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -900));
    await tester.pumpAndSettle();

    await tester.tap(buttonFinder);
    await tester.pumpAndSettle();

    final sheetFinder = find.byType(AdaptivePanel);
    expect(sheetFinder, findsOneWidget);
    
    final AdaptivePanel sheet = tester.widget(sheetFinder);
    expect(sheet.detents, equals([1.0]));
    expect(sheet.isDraggable, isFalse);
  });
}
