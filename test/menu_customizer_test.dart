import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/widgets/menu_customizer_controls.dart';
import 'package:m3_demo_app/widgets/customizable_menu_preview.dart';

void main() {
  testWidgets('CustomizableMenuPreview renders menu trigger button and opens customized MenuAnchor', (WidgetTester tester) async {
    final config = MenuCustomizerConfig();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: CustomizableMenuPreview(config: config),
          ),
        ),
      ),
    );

    expect(find.text('Open Custom Expressive Menu'), findsOneWidget);

    // Tap the trigger button to open menu
    await tester.tap(find.text('Open Custom Expressive Menu'));
    await tester.pumpAndSettle();

    // Verify menu items render
    expect(find.text('Edit Item'), findsOneWidget);
    expect(find.text('Copy Link'), findsOneWidget);
  });

  testWidgets('MenuCustomizerControls renders interactive control sliders and switches', (WidgetTester tester) async {
    MenuCustomizerConfig config = MenuCustomizerConfig();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: MenuCustomizerControls(
              config: config,
              onConfigChanged: (newConfig) {
                config = newConfig;
              },
            ),
          ),
        ),
      ),
    );

    expect(find.textContaining('Corner Radius (Shape)'), findsOneWidget);
    expect(find.textContaining('Tonal Elevation'), findsOneWidget);
    expect(find.text('Show Leading Icons'), findsOneWidget);
    expect(find.text('Show Trailing Shortcuts'), findsOneWidget);
  });
}
