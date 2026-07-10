import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/widgets/color_picker_content.dart';

void main() {
  testWidgets('ColorPickerContent renders color options', (WidgetTester tester) async {
    Color? selectedColor;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: ColorPickerContent(
          currentSeed: Colors.deepPurple,
          onColorSelected: (c) => selectedColor = c,
          onClose: () {},
        ),
      ),
    ));

    expect(find.text('Select Theme Color'), findsOneWidget);
    // Tapping a color triggers callback
    await tester.tap(find.byKey(const Key('color_blue')));
    expect(selectedColor, equals(Colors.blue));
  });
}
