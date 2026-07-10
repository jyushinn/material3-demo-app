import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/widgets/alarm_form_content.dart';

void main() {
  testWidgets('AlarmFormContent renders all inputs', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: AlarmFormContent(
          onCancel: () {},
          onSave: (data) {},
        ),
      ),
    ));

    expect(find.text('Label'), findsOneWidget);
    expect(find.text('Repeat'), findsOneWidget);
    expect(find.text('Snooze'), findsOneWidget);
  });
}
