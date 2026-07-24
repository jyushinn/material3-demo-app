import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/widgets/app_picker/lunar_calendar_utils.dart';

void main() {
  group('LunarUtils Test Suite', () {
    test('Converts solar date to lunar date correctly', () {
      final solar = DateTime(2026, 7, 22);
      final lunar = LunarUtils.solarToLunar(solar);
      expect(lunar.year, 2026);
      expect(lunar.yearString, '二〇二六');
      expect(lunar.monthString, '六月');
      expect(lunar.dayString, '初九');
      expect(lunar.fullString.contains('六月'), true);
    });

    test('Provides lunar month names and day names', () {
      final monthNames = LunarUtils.getLunarMonthNames();
      expect(monthNames.length, 12);
      expect(monthNames[0], '正月');
      expect(monthNames[11], '十二月');

      final dayNames = LunarUtils.getLunarDayNames();
      expect(dayNames.length, 30);
      expect(dayNames[0], '初一');
      expect(dayNames[29], '三十');
    });
  });
}
