import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/widgets/app_picker/app_tile_date_picker.dart';

void main() {
  testWidgets('AppTileDatePicker renders month-day grid and dropdown toggle', (tester) async {
    DateTime selectedDate = DateTime(2026, 7, 22);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppTileDatePicker(
            selectedDate: selectedDate,
            onDateSelected: (date) {
              selectedDate = date;
            },
          ),
        ),
      ),
    );

    expect(find.text('2026年7月'), findsOneWidget);
    expect(find.byIcon(Icons.arrow_drop_down), findsOneWidget);

    // Tap dropdown button to switch to active state (Year-Month view)
    await tester.tap(find.text('2026年7月'));
    await tester.pumpAndSettle();

    expect(find.byType(AnimatedRotation), findsOneWidget);
  });
}
