import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/widgets/adaptive_panel.dart';

void main() {
  testWidgets('AdaptivePanel renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (context) {
            return ElevatedButton(
              onPressed: () {
                showAdaptivePanel(
                  context: context,
                  builder: (onClose) => const Text('Unified Content'),
                  desktopLayout: DesktopLayout.centeredDialog,
                );
              },
              child: const Text('Open'),
            );
          },
        ),
      ),
    ));

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.text('Unified Content'), findsOneWidget);
  });
}
