import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/dialogs_screen.dart';
import 'package:m3_demo_app/widgets/adaptive_panel.dart';
import 'package:m3_demo_app/widgets/color_picker_content.dart';

void main() {
  testWidgets('Popover trigger button exists and launches popover', (WidgetTester tester) async {
    // Set a large viewport height to avoid popover off-screen positioning in test environment
    tester.view.physicalSize = const Size(1000, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    Color? updatedColor;
    
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: DialogsScreen(
          seedColor: Colors.deepPurple,
          onSeedColorChanged: (c) => updatedColor = c,
        ),
      ),
    ));

    final buttonFinder = find.text('Pick Color (iOS Popover)');
    expect(buttonFinder, findsOneWidget);

    // Scroll precisely until the target button is visible
    final scrollableFinder = find.byType(SingleChildScrollView);
    await tester.dragUntilVisible(
      buttonFinder,
      scrollableFinder,
      const Offset(0, -200),
    );
    await tester.pumpAndSettle();

    await tester.tap(buttonFinder);
    await tester.pumpAndSettle();

    // Verify popover exists in overlay
    expect(find.byType(AdaptivePanel), findsOneWidget);
    expect(find.byType(ColorPickerContent), findsOneWidget);

    // Tap a color (e.g. blue)
    final blueColorFinder = find.byKey(const Key('color_blue'));
    expect(blueColorFinder, findsOneWidget);
    await tester.tap(blueColorFinder);
    await tester.pumpAndSettle();

    expect(updatedColor, equals(Colors.blue));
  });
}
