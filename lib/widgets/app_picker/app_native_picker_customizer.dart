import 'package:flutter/material.dart';

/// Customized Native Material 3 Date and Time Picker Helpers.
class AppNativePickerCustomizer {
  /// Displays secondary customized M3 Date Picker.
  static Future<DateTime?> showCustomDatePicker({
    required BuildContext context,
    required DateTime initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    Locale locale = const Locale('zh', 'CN'),
  }) {
    final theme = Theme.of(context);

    return showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate ?? DateTime(2000),
      lastDate: lastDate ?? DateTime(2035),
      locale: locale,
      builder: (context, child) {
        return Theme(
          data: theme.copyWith(
            datePickerTheme: DatePickerThemeData(
              headerBackgroundColor: theme.colorScheme.primaryContainer,
              headerForegroundColor: theme.colorScheme.onPrimaryContainer,
              backgroundColor: theme.colorScheme.surface,
              surfaceTintColor: theme.colorScheme.surfaceTint,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28.0),
              ),
              dayStyle: theme.textTheme.bodyMedium,
              todayBorder: BorderSide(color: theme.colorScheme.primary),
            ),
          ),
          child: child!,
        );
      },
    );
  }

  /// Displays secondary customized M3 Time Picker.
  static Future<TimeOfDay?> showCustomTimePicker({
    required BuildContext context,
    required TimeOfDay initialTime,
  }) {
    final theme = Theme.of(context);

    return showTimePicker(
      context: context,
      initialTime: initialTime,
      builder: (context, child) {
        return Theme(
          data: theme.copyWith(
            timePickerTheme: TimePickerThemeData(
              backgroundColor: theme.colorScheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28.0),
              ),
              dayPeriodColor: theme.colorScheme.primaryContainer,
              dayPeriodTextColor: theme.colorScheme.onPrimaryContainer,
              hourMinuteColor: theme.colorScheme.surfaceContainerHighest,
              hourMinuteTextColor: theme.colorScheme.primary,
            ),
          ),
          child: child!,
        );
      },
    );
  }

  /// Displays secondary customized M3 Date Range Picker.
  static Future<DateTimeRange?> showCustomDateRangePicker({
    required BuildContext context,
    DateTimeRange? initialDateRange,
  }) {
    return showDateRangePicker(
      context: context,
      initialDateRange: initialDateRange,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
  }
}
