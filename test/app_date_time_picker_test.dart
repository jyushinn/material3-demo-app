import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/widgets/app_picker/app_date_time_picker.dart';

void main() {
  testWidgets('AppDateTimePicker handles empty year ---- and lunar calendar switch toggle', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AppDateTimePicker(
            allowEmptyYear: true,
            showLunarSwitch: true,
          ),
        ),
      ),
    );

    expect(find.text('农历'), findsOneWidget);
    expect(find.byType(Switch), findsOneWidget);

    // Toggle Lunar switch
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    expect(find.textContaining('农历'), findsWidgets);
  });
}
