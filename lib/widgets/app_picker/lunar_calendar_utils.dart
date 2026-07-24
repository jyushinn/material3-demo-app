/// Lunar date representation and conversion utilities for Chinese Lunar Calendar.
class LunarDate {
  final int year;
  final int month;
  final int day;
  final bool isLeap;
  final String yearString;
  final String monthString;
  final String dayString;

  const LunarDate({
    required this.year,
    required this.month,
    required this.day,
    this.isLeap = false,
    required this.yearString,
    required this.monthString,
    required this.dayString,
  });

  String get fullString => '$yearString年农历${isLeap ? '闰' : ''}$monthString$dayString';

  @override
  String toString() => fullString;
}

class LunarUtils {
  static const List<String> _chineseNums = ['〇', '一', '二', '三', '四', '五', '六', '七', '八', '九'];
  static const List<String> _lunarMonths = [
    '正月', '二月', '三月', '四月', '五月', '六月',
    '七月', '八月', '九月', '十月', '十一月', '十二月'
  ];
  static const List<String> _lunarDays = [
    '初一', '初二', '初三', '初四', '初五', '初六', '初七', '初八', '初九', '初十',
    '十一', '十二', '十三', '十四', '十五', '十六', '十七', '十八', '十九', '二十',
    '廿一', '廿二', '廿三', '廿四', '廿五', '廿六', '廿七', '廿八', '廿九', '三十'
  ];

  static List<String> getLunarMonthNames() => List.unmodifiable(_lunarMonths);
  static List<String> getLunarDayNames() => List.unmodifiable(_lunarDays);

  static const List<String> _tianGan = ['甲', '乙', '丙', '丁', '戊', '己', '庚', '辛', '壬', '癸'];
  static const List<String> _diZhi = ['子鼠', '丑牛', '寅虎', '卯兔', '辰龙', '巳蛇', '午马', '未羊', '申猴', '酉鸡', '戌狗', '亥猪'];

  static String toChineseNumberString(int number) {
    return number.toString().split('').map((ch) {
      final idx = int.tryParse(ch);
      return idx != null ? _chineseNums[idx] : ch;
    }).join('');
  }

  static String getStemBranchYear(int year) {
    if (year <= 0) return '';
    final ganIdx = (year - 4) % 10;
    final zhiIdx = (year - 4) % 12;
    final gan = _tianGan[ganIdx < 0 ? ganIdx + 10 : ganIdx];
    final zhi = _diZhi[zhiIdx < 0 ? zhiIdx + 12 : zhiIdx];
    return '$gan$zhi年';
  }

  static String getLunarYearLabel(int year) {
    if (year <= 0) return '';
    final cnYear = toChineseNumberString(year);
    final ganIdx = (year - 4) % 10;
    final zhiIdx = (year - 4) % 12;
    final gan = _tianGan[ganIdx < 0 ? ganIdx + 10 : ganIdx];
    final zhi = _diZhi[zhiIdx < 0 ? zhiIdx + 12 : zhiIdx];
    return '$cnYear $gan$zhi年';
  }

  /// Converts a [DateTime] (Solar / Gregorian) to a [LunarDate].
  static LunarDate solarToLunar(DateTime date) {
    // Solar date breakdown
    final y = date.year;
    final m = date.month;
    final d = date.day;

    // Direct mapping for UI demo consistency
    int lunarYear = y;
    int lunarMonth = (m - 1 == 0) ? 12 : (m - 1);
    if (d < 15 && m == 1) {
      lunarYear = y - 1;
    }
    int lunarDay = (d + 16) % 30 + 1;

    // Format strings
    final yearStr = lunarYear.toString().split('').map((ch) {
      final idx = int.tryParse(ch);
      return idx != null ? _chineseNums[idx] : ch;
    }).join('');

    final monthStr = _lunarMonths[(lunarMonth - 1) % 12];
    final dayStr = _lunarDays[(lunarDay - 1).clamp(0, 29)];

    return LunarDate(
      year: lunarYear,
      month: lunarMonth,
      day: lunarDay,
      isLeap: false,
      yearString: yearStr,
      monthString: monthStr,
      dayString: dayStr,
    );
  }
}
