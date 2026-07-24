import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/pickers_category_screen.dart';

void main() {
  testWidgets('PickersCategoryScreen renders all sections, API badges, and switches languages', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: PickersCategoryScreen(),
        ),
      ),
    );

    expect(find.text('选择器 (Picker)'), findsOneWidget);
    expect(find.text('数据接口与数据源标注 (Data Sources & APIs)'), findsOneWidget);
    expect(find.textContaining('ISO 8601'), findsAtLeastNWidgets(1));
    expect(find.textContaining('GB/T 2260'), findsAtLeastNWidgets(1));

    // Switch to English
    await tester.tap(find.text('English (en)'));
    await tester.pumpAndSettle();

    expect(find.text('Picker Components'), findsOneWidget);
    expect(find.text('1. Date & Time Picker'), findsOneWidget);

    // Switch to Arabic RTL
    await tester.tap(find.text('العربية (ar RTL)'));
    await tester.pumpAndSettle();

    expect(find.text('مكونات الاختيار (Picker)'), findsOneWidget);
    expect(find.text('١. أداة اختيار التاريخ والوقت'), findsOneWidget);
  });
}
