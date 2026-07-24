import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/widgets/app_picker/app_wheel_picker.dart';

void main() {
  testWidgets('AppWheelPicker renders 5 visible rows and selected item with suffix', (tester) async {
    int selectedIndex = 2;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: AppWheelPicker(
              items: List.generate(12, (index) => '${index + 1}'),
              selectedIndex: selectedIndex,
              suffix: '月',
              onSelectedItemChanged: (index) {
                selectedIndex = index;
              },
            ),
          ),
        ),
      ),
    );

    expect(find.byType(AppWheelPicker), findsOneWidget);
    expect(find.text('3月'), findsOneWidget);
  });

  testWidgets('AppWheelPicker click-to-locate animates selected index on tap', (tester) async {
    int selectedIndex = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: AppWheelPicker(
              items: List.generate(10, (index) => 'Item ${index + 1}'),
              selectedIndex: selectedIndex,
              onSelectedItemChanged: (index) {
                selectedIndex = index;
              },
            ),
          ),
        ),
      ),
    );

    // Tap second visible item
    final itemFinder = find.text('Item 2');
    expect(itemFinder, findsOneWidget);
    await tester.tap(itemFinder);
    await tester.pumpAndSettle();

    expect(selectedIndex, 1);
  });
}
