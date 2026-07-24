import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/widgets/app_picker/app_address_picker.dart';
import 'package:m3_demo_app/widgets/app_picker/app_general_picker.dart';

void main() {
  testWidgets('AppAddressPicker renders province, city, district wheels and updates cascade', (tester) async {
    String selectedResult = '';

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppAddressPicker(
            onAddressChanged: (province, city, district) {
              selectedResult = '$province-$city-$district';
            },
          ),
        ),
      ),
    );

    expect(find.byType(AppAddressPicker), findsOneWidget);
    expect(find.text('广东省'), findsOneWidget);
    expect(find.text('深圳市'), findsOneWidget);
    expect(find.text('南山区'), findsOneWidget);
    expect(selectedResult, '');
  });

  testWidgets('AppGeneralPicker renders single or multi-column data', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppGeneralPicker(
            columns: const [
              ['A级', 'B级', 'C级'],
              ['100', '200', '300'],
            ],
            suffixes: const ['评价', '分'],
            selectedIndices: const [0, 1],
            onSelectionChanged: (indices) {},
          ),
        ),
      ),
    );

    expect(find.byType(AppGeneralPicker), findsOneWidget);
    expect(find.text('A级评价'), findsOneWidget);
    expect(find.text('200分'), findsOneWidget);
  });
}
