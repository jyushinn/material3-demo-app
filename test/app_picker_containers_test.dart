import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/widgets/app_picker/app_picker_container.dart';

void main() {
  testWidgets('AppPickerPanelContainer renders header title, content, and confirm button', (tester) async {
    bool confirmed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppPickerPanelContainer(
            title: '2016年2月13日 星期五',
            onConfirm: () {
              confirmed = true;
            },
            child: const Text('Picker Content'),
          ),
        ),
      ),
    );

    expect(find.text('2016年2月13日 星期五'), findsOneWidget);
    expect(find.text('Picker Content'), findsOneWidget);
    expect(find.text('确定'), findsOneWidget);

    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();

    expect(confirmed, true);
  });

  testWidgets('AppPickerPageContainer renders card with complete button', (tester) async {
    bool completed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppPickerPageContainer(
            onComplete: () {
              completed = true;
            },
            child: const Text('Inline Page Content'),
          ),
        ),
      ),
    );

    expect(find.text('Inline Page Content'), findsOneWidget);
    expect(find.text('完成'), findsOneWidget);

    await tester.tap(find.text('完成'));
    await tester.pumpAndSettle();

    expect(completed, true);
  });
}
