import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/menu_test_screen.dart';

void main() {
  testWidgets('MenuTestScreen renders tab bar and tab contents', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: MenuTestScreen(),
        ),
      ),
    );

    expect(find.textContaining('Android Menu & Edit Toolbar Test Suite'), findsOneWidget);
    expect(find.text('iOS vs Android Edit Menus & CAB'), findsOneWidget);
    expect(find.text('Menu Customizer Dashboard'), findsOneWidget);
  });
}
