import 'package:flutter/material.dart';
import 'app_wheel_picker.dart';
import 'lunar_calendar_utils.dart';

/// Full Featured Date & Time Picker with Locale & Internationalization Support.
class AppDateTimePicker extends StatefulWidget {
  final DateTime? initialDate;
  final bool allowEmptyYear;
  final bool showLunarSwitch;
  final bool is12HourFormat;
  final String locale; // 'zh', 'en', 'ar'
  final double diameterRatio;
  final ValueChanged<String>? onSelectionChanged;

  const AppDateTimePicker({
    super.key,
    this.initialDate,
    this.allowEmptyYear = true,
    this.showLunarSwitch = true,
    this.is12HourFormat = false,
    this.locale = 'zh',
    this.diameterRatio = 2.0,
    this.onSelectionChanged,
  });

  @override
  State<AppDateTimePicker> createState() => _AppDateTimePickerState();
}

class _AppDateTimePickerState extends State<AppDateTimePicker> {
  late int _selectedYearIndex;
  late int _selectedMonthIndex;
  late int _selectedDayIndex;
  late int _selectedPeriodIndex;

  bool _isLunar = false;

  late List<String> _years;

  static const List<String> _weekdaysZh = ['星期一', '星期二', '星期三', '星期四', '星期五', '星期六', '星期日'];
  static const List<String> _weekdaysEn = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
  static const List<String> _weekdaysAr = ['الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد'];

  static const List<String> _monthsEn = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
  static const List<String> _monthsAr = ['يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو', 'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'];

  @override
  void initState() {
    super.initState();
    final now = widget.initialDate ?? DateTime.now();

    _years = [
      if (widget.allowEmptyYear) '----',
      ...List.generate(60, (index) => '${1980 + index}'),
    ];

    final startYear = 1980;
    final yearOffset = widget.allowEmptyYear ? 1 : 0;

    _selectedYearIndex = widget.allowEmptyYear && now.year < 1980
        ? 0
        : (now.year - startYear + yearOffset).clamp(0, _years.length - 1);

    _selectedMonthIndex = now.month - 1;
    _selectedDayIndex = (now.day - 1).clamp(0, 30);
    _selectedPeriodIndex = now.hour < 12 ? 0 : 1;
  }

  bool get _isYearEmpty => widget.allowEmptyYear && _selectedYearIndex == 0;

  int get _calculatedMaxDays {
    final month = _selectedMonthIndex + 1;

    if (_isYearEmpty) {
      switch (month) {
        case 1: return 30;
        case 2: return 29;
        case 3: return 31;
        case 4: return 30;
        case 5: return 31;
        case 6: return 30;
        case 7: return 31;
        case 8: return 31;
        case 9: return 30;
        case 10: return 31;
        case 11: return 30;
        case 12: return 31;
        default: return 30;
      }
    } else {
      final yearStr = _years[_selectedYearIndex];
      final year = int.parse(yearStr);
      return DateUtils.getDaysInMonth(year, month);
    }
  }

  String get _headlineTitle {
    final month = _selectedMonthIndex + 1;
    final day = (_selectedDayIndex + 1).clamp(1, _calculatedMaxDays);

    if (_isLunar) {
      final yearVal = _isYearEmpty ? 2026 : int.tryParse(_years[_selectedYearIndex]) ?? 2026;
      final solar = DateTime(yearVal, month, day);
      final lunar = LunarUtils.solarToLunar(solar);
      return _isYearEmpty
          ? '农历 ${lunar.monthString}${lunar.dayString}'
          : '${lunar.yearString}年 农历${lunar.monthString}${lunar.dayString}';
    }

    if (widget.locale == 'en') {
      final mName = _monthsEn[(month - 1) % 12];
      if (_isYearEmpty) {
        return '$mName $day';
      } else {
        final year = _years[_selectedYearIndex];
        final solar = DateTime(int.parse(year), month, day);
        final wDay = _weekdaysEn[solar.weekday - 1];
        return '$mName $day, $year $wDay';
      }
    } else if (widget.locale == 'ar') {
      final mName = _monthsAr[(month - 1) % 12];
      if (_isYearEmpty) {
        return '$day $mName';
      } else {
        final year = _years[_selectedYearIndex];
        final solar = DateTime(int.parse(year), month, day);
        final wDay = _weekdaysAr[solar.weekday - 1];
        return '$day $mName $year $wDay';
      }
    } else {
      if (_isYearEmpty) {
        final monthStr = month.toString().padLeft(2, '0');
        final dayStr = day.toString().padLeft(2, '0');
        return '$monthStr月$dayStr日';
      } else {
        final year = _years[_selectedYearIndex];
        final solar = DateTime(int.parse(year), month, day);
        final weekday = _weekdaysZh[solar.weekday - 1];
        final monthStr = month.toString().padLeft(2, '0');
        final dayStr = day.toString().padLeft(2, '0');
        return '$year年$monthStr月$dayStr日 $weekday';
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    List<String> yearsToDisplay;
    List<String> monthsToDisplay;
    List<String> daysToDisplay;

    if (_isLunar) {
      yearsToDisplay = [
        if (widget.allowEmptyYear) '----',
        ...List.generate(60, (index) {
          final y = 1980 + index;
          return LunarUtils.getLunarYearLabel(y);
        }),
      ];
      monthsToDisplay = const [
        '正月', '二月', '三月', '四月', '五月', '六月', '七月', '八月', '九月', '十月', '冬月', '腊月'
      ];
      daysToDisplay = const [
        '初一', '初二', '初三', '初四', '初五', '初六', '初七', '初八', '初九', '初十',
        '十一', '十二', '十三', '十四', '十五', '十六', '十七', '十八', '十九', '二十',
        '廿一', '廿二', '廿三', '廿四', '廿五', '廿六', '廿七', '廿八', '廿九', '三十'
      ];
    } else {
      yearsToDisplay = _years;
      if (widget.locale == 'en') {
        monthsToDisplay = _monthsEn;
      } else if (widget.locale == 'ar') {
        monthsToDisplay = _monthsAr;
      } else {
        monthsToDisplay = List.generate(12, (i) => (i + 1).toString().padLeft(2, '0'));
      }
      final maxDays = _calculatedMaxDays;
      daysToDisplay = List.generate(maxDays, (i) => (i + 1).toString().padLeft(2, '0'));
    }

    final safeDayIndex = _selectedDayIndex.clamp(0, daysToDisplay.length - 1);

    final yearSuffix = _isLunar ? '' : (widget.locale == 'zh' ? (_isYearEmpty ? '' : '年') : '');
    final monthSuffix = _isLunar ? '' : (widget.locale == 'zh' ? '月' : '');
    final daySuffix = _isLunar ? '' : (widget.locale == 'zh' ? '日' : '');

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Real-Time Headline Header Title
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer.withOpacity(0.4),
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _headlineTitle,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
              if (widget.is12HourFormat)
                Text(
                  _selectedPeriodIndex == 0
                      ? (widget.locale == 'en' ? 'AM' : (widget.locale == 'ar' ? 'ص' : '上午'))
                      : (widget.locale == 'en' ? 'PM' : (widget.locale == 'ar' ? 'م' : '下午')),
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        ),

        const SizedBox(height: 16.0),

        // 5-Row Wheels Row
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Year Column
              AppWheelPicker(
                items: yearsToDisplay,
                selectedIndex: _selectedYearIndex.clamp(0, yearsToDisplay.length - 1),
                suffix: yearSuffix,
                width: _isLunar ? 130.0 : 90.0,
                diameterRatio: widget.diameterRatio,
                isLooping: false,
                onSelectedItemChanged: (index) {
                  setState(() {
                    _selectedYearIndex = index;
                  });
                  widget.onSelectionChanged?.call(_headlineTitle);
                },
              ),
              const SizedBox(width: 8.0),

              // Month Column
              AppWheelPicker(
                items: monthsToDisplay,
                selectedIndex: _selectedMonthIndex.clamp(0, monthsToDisplay.length - 1),
                suffix: monthSuffix,
                width: widget.locale == 'zh' || _isLunar ? 85.0 : 110.0,
                diameterRatio: widget.diameterRatio,
                isLooping: true,
                onSelectedItemChanged: (index) {
                  setState(() {
                    _selectedMonthIndex = index;
                  });
                  widget.onSelectionChanged?.call(_headlineTitle);
                },
              ),
              const SizedBox(width: 8.0),

              // Day Column
              AppWheelPicker(
                items: daysToDisplay,
                selectedIndex: safeDayIndex,
                suffix: daySuffix,
                width: 85.0,
                diameterRatio: widget.diameterRatio,
                isLooping: true,
                onSelectedItemChanged: (index) {
                  setState(() {
                    _selectedDayIndex = index;
                  });
                  widget.onSelectionChanged?.call(_headlineTitle);
                },
              ),
            ],
          ),
        ),

        // Optional Lunar Calendar Switch Toggle
        if (widget.showLunarSwitch) ...[
          const SizedBox(height: 12.0),
          const Divider(height: 1.0),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.locale == 'en' ? 'Lunar Calendar' : (widget.locale == 'ar' ? 'التقويم القمري' : '农历'),
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                Switch(
                  value: _isLunar,
                  onChanged: (val) {
                    setState(() {
                      _isLunar = val;
                    });
                    widget.onSelectionChanged?.call(_headlineTitle);
                  },
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
