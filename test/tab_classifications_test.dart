import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/data/tab_classifications.dart';

void main() {
  test('TabClassificationsManager default classifications loads correctly', () {
    // Reset/load classifications
    TabClassificationsManager.load();
    final classifications = TabClassificationsManager.classifications;

    expect(classifications, isNotEmpty);
    expect(classifications['按钮 (Buttons)'], isNotNull);
    expect(classifications['按钮 (Buttons)']!.batch, equals('第一批'));
    expect(classifications['按钮 (Buttons)']!.type, equals('控件'));

    expect(classifications['编辑模式 (Edit Mode)'], isNotNull);
    expect(classifications['编辑模式 (Edit Mode)']!.batch, equals('第二批'));
    expect(classifications['编辑模式 (Edit Mode)']!.type, equals('模式'));
  });

  test('TabClassificationsManager saves modifications', () {
    TabClassificationsManager.load();
    final current = Map<String, TabClassification>.from(TabClassificationsManager.classifications);

    // Modify a classification
    current['按钮 (Buttons)']!.batch = '第三批';
    current['按钮 (Buttons)']!.type = '模式';

    TabClassificationsManager.save(current);

    // Verify change is persisted in memory manager
    final updated = TabClassificationsManager.classifications;
    expect(updated['按钮 (Buttons)']!.batch, equals('第三批'));
    expect(updated['按钮 (Buttons)']!.type, equals('模式'));

    // Reset back to normal for clean state
    updated['按钮 (Buttons)']!.batch = '第一批';
    updated['按钮 (Buttons)']!.type = '控件';
    TabClassificationsManager.save(updated);
  });
}
