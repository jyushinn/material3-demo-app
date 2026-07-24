import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/home_screen.dart';
import 'package:m3_demo_app/theme/app_theme.dart';

void main() {
  testWidgets('Filter dropdown menu changes FilterMode and groups navigation sidebar', (WidgetTester tester) async {
    // Set viewport height to fit all grouped items in view
    tester.view.physicalSize = const Size(1200, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(MaterialApp(
      home: HomeScreen(
        isDark: false,
        seedColor: Colors.deepPurple,
        systemType: ColorSystemType.dynamicSeed,
        showPerformanceOverlay: false,
        textScaleFactor: 1.0,
        uiDensity: 0.0,
        onDarkChanged: (_) {},
        onSeedColorChanged: (_) {},
        onSystemTypeChanged: (_) {},
        onPerformanceOverlayChanged: (_) {},
        onTextScaleFactorChanged: (_) {},
        onUiDensityChanged: (_) {},
      ),
    ));

    // Initially, since the default is batch classification, headers like "第一批" should exist
    expect(find.text('第一批'), findsOneWidget);
    expect(find.text('第二批'), findsOneWidget);
    expect(find.text('控件'), findsNothing);

    // Click the page filtering button in sidebar header actions
    final filterButtonFinder = find.byTooltip('页面分类筛选');
    expect(filterButtonFinder, findsOneWidget);
    await tester.tap(filterButtonFinder);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    // Tap "默认不分类" to disable grouping
    final noneMenuOption = find.text('默认不分类');
    expect(noneMenuOption, findsOneWidget);
    await tester.tap(noneMenuOption);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    // Verify that headers do not exist
    expect(find.text('第一批'), findsNothing);
    expect(find.text('第二批'), findsNothing);
    expect(find.text('控件'), findsNothing);

    // Open filter again
    await tester.tap(filterButtonFinder);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    // Tap "按批次分类" in the menu
    final batchMenuOption = find.text('按批次分类');
    expect(batchMenuOption, findsOneWidget);
    await tester.tap(batchMenuOption);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    // Verify that the headers for batch classification exist now
    expect(find.text('第一批'), findsOneWidget);
    expect(find.text('第二批'), findsOneWidget);
    expect(find.text('第三批'), findsOneWidget);
    expect(find.text('其他'), findsOneWidget);

    // Switch filter to "按控件/模式分类"
    await tester.tap(filterButtonFinder);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    final typeMenuOption = find.text('按控件/模式分类');
    expect(typeMenuOption, findsOneWidget);
    await tester.tap(typeMenuOption);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    // Verify type headers exist
    expect(find.text('控件'), findsOneWidget);
    expect(find.text('模式'), findsOneWidget);
    expect(find.text('其他'), findsOneWidget);
  });
}
