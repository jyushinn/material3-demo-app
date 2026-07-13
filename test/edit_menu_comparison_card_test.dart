import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/widgets/edit_menu_comparison_card.dart';

void main() {
  testWidgets('EditMenuComparisonCard renders text selection and CAB demo', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: EditMenuComparisonCard(),
          ),
        ),
      ),
    );

    expect(find.textContaining('Text Selection Toolbar'), findsOneWidget);
    expect(find.textContaining('Contextual Action Bar'), findsOneWidget);
    expect(find.byType(TextField), findsWidgets);
  });
}
