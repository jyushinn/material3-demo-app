import 'package:flutter/material.dart';
import 'app_wheel_picker.dart';

/// Material 3 & iOS Style Flat Tile Date Picker with Smooth Horizontal Swipe Month Transitions & Micro-Animations.
class AppTileDatePicker extends StatefulWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;
  final String locale; // 'zh', 'en', 'ar'

  const AppTileDatePicker({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
    this.locale = 'zh',
  });

  @override
  State<AppTileDatePicker> createState() => _AppTileDatePickerState();
}

class _AppTileDatePickerState extends State<AppTileDatePicker> {
  late DateTime _initialMonth;
  late DateTime _currentMonthView;
  late DateTime _selectedDate;
  late PageController _pageController;
  static const int _basePage = 1200;
  bool _isYearMonthActive = false;

  static const _enMonths = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];

  static const _arMonths = [
    'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
    'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'
  ];

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.selectedDate;
    _initialMonth = DateTime(widget.selectedDate.year, widget.selectedDate.month, 1);
    _currentMonthView = _initialMonth;
    _pageController = PageController(initialPage: _basePage);
  }

  @override
  void didUpdateWidget(covariant AppTileDatePicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedDate != widget.selectedDate) {
      _selectedDate = widget.selectedDate;
      final newMonth = DateTime(widget.selectedDate.year, widget.selectedDate.month, 1);
      if (newMonth != _currentMonthView) {
        _currentMonthView = newMonth;
        final pageOffset = (newMonth.year - _initialMonth.year) * 12 + (newMonth.month - _initialMonth.month);
        final targetPage = _basePage + pageOffset;
        if (_pageController.hasClients && _pageController.page?.round() != targetPage) {
          _pageController.jumpToPage(targetPage);
        }
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  DateTime _monthForPage(int page) {
    final offset = page - _basePage;
    return DateTime(_initialMonth.year, _initialMonth.month + offset, 1);
  }

  void _previousMonth() {
    if (_pageController.hasClients) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _nextMonth() {
    if (_pageController.hasClients) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _toggleDropdown() {
    setState(() {
      _isYearMonthActive = !_isYearMonthActive;
    });
  }

  String get _formattedHeaderTitle {
    final year = _currentMonthView.year;
    final month = _currentMonthView.month;

    if (widget.locale == 'en') {
      return '${_enMonths[month - 1]} $year';
    } else if (widget.locale == 'ar') {
      return '${_arMonths[month - 1]} $year';
    } else {
      return '$year年$month月';
    }
  }

  List<String> get _weekHeader {
    if (widget.locale == 'en') {
      return ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    } else if (widget.locale == 'ar') {
      return ['ن', 'ث', 'ر', 'خ', 'ج', 'س', 'ح'];
    } else {
      return ['一', '二', '三', '四', '五', '六', '日'];
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header Controls Bar
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Dropdown Button (Year-Month)
            InkWell(
              onTap: _toggleDropdown,
              borderRadius: BorderRadius.circular(8.0),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _formattedHeaderTitle,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: _isYearMonthActive ? colorScheme.primary : colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(width: 4.0),
                    AnimatedRotation(
                      turns: _isYearMonthActive ? 0.5 : 0.0,
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOutCubic,
                      child: Icon(
                        Icons.arrow_drop_down,
                        color: _isYearMonthActive ? colorScheme.primary : colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Navigation Arrows (Only shown in Month-Day view)
            if (!_isYearMonthActive)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: _previousMonth,
                    icon: const Icon(Icons.chevron_left),
                    tooltip: widget.locale == 'en' ? 'Previous Month' : (widget.locale == 'ar' ? 'الشهر السابق' : '上一个月'),
                  ),
                  IconButton(
                    onPressed: _nextMonth,
                    icon: const Icon(Icons.chevron_right),
                    tooltip: widget.locale == 'en' ? 'Next Month' : (widget.locale == 'ar' ? 'الشهر التالي' : '下一个月'),
                  ),
                ],
              ),
          ],
        ),

        const SizedBox(height: 8.0),

        // Content View: Year-Month View (Active state) OR PageView Month-Day Grid (Normal state)
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          child: _isYearMonthActive
              ? _buildYearMonthSelector(context)
              : _buildSwipeableMonthView(context),
        ),
      ],
    );
  }

  /// Active State: Year-Month Wheel Selector
  Widget _buildYearMonthSelector(BuildContext context) {
    final years = List.generate(40, (index) => '${1990 + index}');
    List<String> months;

    if (widget.locale == 'en') {
      months = _enMonths;
    } else if (widget.locale == 'ar') {
      months = _arMonths;
    } else {
      months = List.generate(12, (index) => '${index + 1}');
    }

    final currentYearIdx = years.indexOf('${_currentMonthView.year}').clamp(0, years.length - 1);
    final currentMonthIdx = (_currentMonthView.month - 1).clamp(0, 11);

    final yearSuffix = widget.locale == 'zh' ? '年' : '';
    final monthSuffix = widget.locale == 'zh' ? '月' : '';

    return Container(
      key: const ValueKey('YearMonthSelector'),
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppWheelPicker(
            items: years,
            selectedIndex: currentYearIdx,
            suffix: yearSuffix,
            width: 110.0,
            onSelectedItemChanged: (index) {
              final newYear = 1990 + index;
              final newMonthView = DateTime(newYear, _currentMonthView.month, 1);
              setState(() {
                _currentMonthView = newMonthView;
              });
              final pageOffset = (newYear - _initialMonth.year) * 12 + (newMonthView.month - _initialMonth.month);
              if (_pageController.hasClients) {
                _pageController.jumpToPage(_basePage + pageOffset);
              }
            },
          ),
          const SizedBox(width: 16.0),
          AppWheelPicker(
            items: months,
            selectedIndex: currentMonthIdx,
            suffix: monthSuffix,
            width: widget.locale == 'zh' ? 90.0 : 130.0,
            onSelectedItemChanged: (index) {
              final newMonth = index + 1;
              final newMonthView = DateTime(_currentMonthView.year, newMonth, 1);
              setState(() {
                _currentMonthView = newMonthView;
              });
              final pageOffset = (newMonthView.year - _initialMonth.year) * 12 + (newMonth - _initialMonth.month);
              if (_pageController.hasClients) {
                _pageController.jumpToPage(_basePage + pageOffset);
              }
            },
          ),
        ],
      ),
    );
  }

  /// Normal State: iOS Style Swipeable Month PageView Grid
  Widget _buildSwipeableMonthView(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      key: const ValueKey('SwipeableMonthView'),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Weekday Header Bar
          Row(
            children: _weekHeader
                .map((day) => Expanded(
                      child: Container(
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(vertical: 6.0),
                        child: Text(
                          day,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant.withOpacity(0.8),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ))
                .toList(),
          ),
          const SizedBox(height: 4.0),

          // Horizontal Swipe PageView for Months with iOS Spring Physics
          SizedBox(
            height: 240.0,
            child: PageView.builder(
              controller: _pageController,
              physics: const BouncingScrollPhysics(),
              onPageChanged: (page) {
                setState(() {
                  _currentMonthView = _monthForPage(page);
                });
              },
              itemBuilder: (context, page) {
                final monthDate = _monthForPage(page);
                return _buildMonthGridContent(context, monthDate);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthGridContent(BuildContext context, DateTime monthDate) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final now = DateTime.now();

    final daysInMonth = DateUtils.getDaysInMonth(monthDate.year, monthDate.month);
    final firstWeekday = DateTime(monthDate.year, monthDate.month, 1).weekday; // 1 = Mon, 7 = Sun
    final offsetDays = (firstWeekday - 1);
    final totalCells = offsetDays + daysInMonth;
    final rowCount = (totalCells / 7.0).ceil();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(rowCount, (rowIndex) {
        return Row(
          children: List.generate(7, (colIndex) {
            final cellIndex = rowIndex * 7 + colIndex;
            if (cellIndex < offsetDays || cellIndex >= totalCells) {
              return const Expanded(child: SizedBox(height: 36.0));
            }

            final dayNumber = cellIndex - offsetDays + 1;
            final date = DateTime(monthDate.year, monthDate.month, dayNumber);
            final isToday = date.year == now.year && date.month == now.month && date.day == now.day;
            final isSelected = date.year == _selectedDate.year &&
                date.month == _selectedDate.month &&
                date.day == _selectedDate.day;

            return Expanded(
              child: InkWell(
                onTap: () {
                  setState(() {
                    _selectedDate = date;
                  });
                  widget.onDateSelected(date);
                },
                borderRadius: BorderRadius.circular(20.0),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOutCubic,
                  height: 36.0,
                  margin: const EdgeInsets.all(2.0),
                  decoration: BoxDecoration(
                    color: isSelected ? colorScheme.primary : Colors.transparent,
                    shape: BoxShape.circle,
                    border: isToday && !isSelected
                        ? Border.all(color: colorScheme.primary, width: 1.5)
                        : null,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '$dayNumber',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: isSelected
                          ? colorScheme.onPrimary
                          : (isToday ? colorScheme.primary : colorScheme.onSurface),
                      fontWeight: (isSelected || isToday) ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            );
          }),
        );
      }),
    );
  }
}
