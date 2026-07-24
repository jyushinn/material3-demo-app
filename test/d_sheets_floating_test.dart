import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/widgets/d_sheets.dart';

void main() {
  testWidgets('DSheets floating mode renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (context) {
            return ElevatedButton(
              onPressed: () {
                showDSheet(
                  context: context,
                  isDocked: false,
                  detents: const [0.5],
                  isDraggable: false,
                  builder: (onClose) => const Text('Floating Content'),
                );
              },
              child: const Text('Open Floating'),
            );
          },
        ),
      ),
    ));

    await tester.tap(find.text('Open Floating'));
    await tester.pumpAndSettle();
    expect(find.text('Floating Content'), findsOneWidget);
  });
}
