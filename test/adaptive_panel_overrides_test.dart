import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/widgets/adaptive_panel.dart';

void main() {
  testWidgets('AdaptivePanel overrides compile and render', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (context) {
            return ElevatedButton(
              onPressed: () {
                showAdaptivePanel(
                  context: context,
                  entranceDuration: const Duration(milliseconds: 150),
                  scaleCurve: Curves.easeInCirc,
                  slideCurve: Curves.linear,
                  builder: (onClose) => const Text('Custom Animation Content'),
                );
              },
              child: const Text('Open Custom'),
            );
          },
        ),
      ),
    ));

    await tester.tap(find.text('Open Custom'));
    await tester.pumpAndSettle();
    expect(find.text('Custom Animation Content'), findsOneWidget);
  });
}
