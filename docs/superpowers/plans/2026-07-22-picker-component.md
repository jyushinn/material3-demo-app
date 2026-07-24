# Picker Component Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Upgrade the Time Pickers tab to a comprehensive Material 3 Picker system satisfying all detailed specification rules (Date-Time, Address, General pickers; 5-row Wheel view with click-to-center; Tile calendar grid view with Year-Month dropdown toggle; Lunar calendar with leap months; empty year `----` birthday mode; Menu/Panel/Page containers; and customized native M3 pickers).

**Architecture:** A modular Flutter widget package under `lib/widgets/app_picker/` exposing core wheel physics, tile calendar views, date-time/address/general domain pickers, popover/panel/page containers, and native M3 picker customizers, wired into `lib/screens/pickers_category_screen.dart` and `lib/screens/home_screen.dart`.

**Tech Stack:** Flutter, Dart, Material 3 (`ThemeData`, `ColorScheme`, `TextTheme`), `flutter_test`.

## Global Constraints
- Material Design 3 tokens used for all colors (`colorScheme.surfaceContainerHighest`, `colorScheme.primary`, etc.), shapes, and type scale.
- Fixed 5 visible rows for wheel views (`5 * 44dp = 220dp`).
- Click-to-locate on unselected items animates smoothly when wheel is static.
- Bounded set damping vs infinite loop physics.
- Lunar calendar conversion with leap month ("闰月") support.
- Zero external package dependencies outside standard Flutter SDK.

---

### Task 1: Lunar Calendar Utility (`lunar_calendar_utils.dart`)

**Files:**
- Create: `lib/widgets/app_picker/lunar_calendar_utils.dart`
- Test: `test/lunar_calendar_utils_test.dart`

**Interfaces:**
- Produces: `LunarDate` class, `LunarUtils.solarToLunar(DateTime date)`, `LunarUtils.getLunarMonthNames()`, `LunarUtils.getLunarDayNames()`.

- [ ] **Step 1: Write failing unit test for LunarUtils**

```dart
// test/lunar_calendar_utils_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/widgets/app_picker/lunar_calendar_utils.dart';

void main() {
  test('LunarUtils converts solar date to lunar date correctly', () {
    final solar = DateTime(2026, 7, 22);
    final lunar = LunarUtils.solarToLunar(solar);
    expect(lunar.yearString, '二〇二六');
    expect(lunar.monthString, '六月');
    expect(lunar.dayString, '初九');
    expect(lunar.fullString, '2026年农历六月初九');
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/lunar_calendar_utils_test.dart`  
Expected: FAIL (file not found)

- [ ] **Step 3: Implement `LunarUtils`**

Implement solar-to-lunar algorithm with lookup tables for leap years/months and string conversions.

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/lunar_calendar_utils_test.dart`  
Expected: PASS

- [ ] **Step 5: Commit Task 1**

```bash
git add lib/widgets/app_picker/lunar_calendar_utils.dart test/lunar_calendar_utils_test.dart
git commit -m "feat(picker): add lunar calendar conversion utility"
```

---

### Task 2: Core 5-Row Wheel Picker Component (`app_wheel_picker.dart`)

**Files:**
- Create: `lib/widgets/app_picker/app_wheel_picker.dart`
- Test: `test/app_wheel_picker_test.dart`

**Interfaces:**
- Consumes: Flutter `ScrollController`, Material 3 theme.
- Produces: `AppWheelPicker` widget accepting `items`, `selectedIndex`, `onSelectedItemChanged`, `suffix`, `isLooping`, `itemHeight` (default 44.0).

- [ ] **Step 1: Write failing widget test for AppWheelPicker**

```dart
// test/app_wheel_picker_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/widgets/app_picker/app_wheel_picker.dart';

void main() {
  testWidgets('AppWheelPicker renders 5 rows and highlights center row', (tester) async {
    int selected = 2;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppWheelPicker(
            items: List.generate(10, (i) => '${i + 1}'),
            selectedIndex: selected,
            suffix: '月',
            onSelectedItemChanged: (index) => selected = index,
          ),
        ),
      ),
    );

    expect(find.text('3月'), findsOneWidget);
    expect(find.byType(AppWheelPicker), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/app_wheel_picker_test.dart`  
Expected: FAIL

- [ ] **Step 3: Implement `AppWheelPicker`**

Implement ListWheelScrollView / CustomScrollView with 5 visible rows, center highlight decoration (`surfaceContainerHighest`), click-to-center tap gesture recognizer, and loop vs bounded damping physics.

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/app_wheel_picker_test.dart`  
Expected: PASS

- [ ] **Step 5: Commit Task 2**

```bash
git add lib/widgets/app_picker/app_wheel_picker.dart test/app_wheel_picker_test.dart
git commit -m "feat(picker): add 5-row AppWheelPicker widget with click-to-center"
```

---

### Task 3: Flat Tile Date Picker Component (`app_tile_date_picker.dart`)

**Files:**
- Create: `lib/widgets/app_picker/app_tile_date_picker.dart`
- Test: `test/app_tile_date_picker_test.dart`

**Interfaces:**
- Produces: `AppTileDatePicker` widget with Month-Day grid view, Year-Month dropdown toggle button (Normal/Active state), prev/next month arrows, swipe gestures, and today/selected date indicators.

- [ ] **Step 1: Write failing test for AppTileDatePicker**

```dart
// test/app_tile_date_picker_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/widgets/app_picker/app_tile_date_picker.dart';

void main() {
  testWidgets('AppTileDatePicker toggles between Month-Day grid and Year-Month view', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppTileDatePicker(
            selectedDate: DateTime(2026, 7, 22),
            onDateSelected: (date) {},
          ),
        ),
      ),
    );

    expect(find.text('2026年7月'), findsOneWidget);
    // Tap dropdown button
    await tester.tap(find.text('2026年7月'));
    await tester.pumpAndSettle();
    // Dropdown is active state, showing year/month wheel selector
    expect(find.byIcon(Icons.arrow_drop_up), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/app_tile_date_picker_test.dart`  
Expected: FAIL

- [ ] **Step 3: Implement `AppTileDatePicker`**

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/app_tile_date_picker_test.dart`  
Expected: PASS

- [ ] **Step 5: Commit Task 3**

```bash
git add lib/widgets/app_picker/app_tile_date_picker.dart test/app_tile_date_picker_test.dart
git commit -m "feat(picker): add AppTileDatePicker with dropdown state toggle"
```

---

### Task 4: Date-Time Picker Widget (`app_date_time_picker.dart`)

**Files:**
- Create: `lib/widgets/app_picker/app_date_time_picker.dart`
- Test: `test/app_date_time_picker_test.dart`

**Interfaces:**
- Consumes: `AppWheelPicker`, `AppTileDatePicker`, `LunarUtils`.
- Produces: `AppDateTimePicker` supporting Wheel/Tile mode, Gregorian/Lunar switch toggle ("农历"), Empty year `----` birthday mode, 12h/24h AM/PM rollover, and dynamic headline summary.

- [ ] **Step 1: Write failing test for AppDateTimePicker**

```dart
// test/app_date_time_picker_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/widgets/app_picker/app_date_time_picker.dart';

void main() {
  testWidgets('AppDateTimePicker handles empty year ---- and lunar calendar switch', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppDateTimePicker(
            allowEmptyYear: true,
            showLunarSwitch: true,
          ),
        ),
      ),
    );

    expect(find.text('农历'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/app_date_time_picker_test.dart`  
Expected: FAIL

- [ ] **Step 3: Implement `AppDateTimePicker`**

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/app_date_time_picker_test.dart`  
Expected: PASS

- [ ] **Step 5: Commit Task 4**

```bash
git add lib/widgets/app_picker/app_date_time_picker.dart test/app_date_time_picker_test.dart
git commit -m "feat(picker): add AppDateTimePicker with lunar toggle and empty year rules"
```

---

### Task 5: Address Picker & General Picker (`app_address_picker.dart` & `app_general_picker.dart`)

**Files:**
- Create: `lib/widgets/app_picker/app_address_picker.dart`
- Create: `lib/widgets/app_picker/app_general_picker.dart`
- Test: `test/app_address_general_picker_test.dart`

**Interfaces:**
- Produces: `AppAddressPicker` (Province-City-District cascade) and `AppGeneralPicker` (single/multi-column arbitrary data picker).

- [ ] **Step 1: Write failing test for Address & General pickers**

- [ ] **Step 2: Run test to verify it fails**

- [ ] **Step 3: Implement `AppAddressPicker` and `AppGeneralPicker`**

- [ ] **Step 4: Run test to verify it passes**

- [ ] **Step 5: Commit Task 5**

```bash
git add lib/widgets/app_picker/app_address_picker.dart lib/widgets/app_picker/app_general_picker.dart test/app_address_general_picker_test.dart
git commit -m "feat(picker): add address cascading picker and general multi-column picker"
```

---

### Task 6: Container Enclosures & Customized Native Pickers (`app_picker_container.dart` & `app_native_picker_customizer.dart`)

**Files:**
- Create: `lib/widgets/app_picker/app_picker_container.dart`
- Create: `lib/widgets/app_picker/app_native_picker_customizer.dart`
- Test: `test/app_picker_containers_test.dart`

**Interfaces:**
- Produces: `AppPickerMenuContainer`, `AppPickerPanelContainer`, `AppPickerPageContainer`, `AppNativePickerCustomizer`.

- [ ] **Step 1: Write failing test for containers**

- [ ] **Step 2: Run test to verify it fails**

- [ ] **Step 3: Implement containers & native picker customizers**

- [ ] **Step 4: Run test to verify it passes**

- [ ] **Step 5: Commit Task 6**

```bash
git add lib/widgets/app_picker/app_picker_container.dart lib/widgets/app_picker/app_native_picker_customizer.dart test/app_picker_containers_test.dart
git commit -m "feat(picker): add Menu, Panel, Page container wrappers and customized native pickers"
```

---

### Task 7: Upgraded Category Screen & Navigation (`pickers_category_screen.dart` & `home_screen.dart`)

**Files:**
- Create: `lib/screens/pickers_category_screen.dart`
- Modify: `lib/screens/home_screen.dart`
- Delete: `lib/screens/category_screens.dart:534-616` (replace `TimePickersCategoryScreen` reference with `PickersCategoryScreen`)
- Test: `test/pickers_category_screen_test.dart`

**Interfaces:**
- Connects all pickers, container options, view toggles, and customized native pickers into an interactive tab.

- [ ] **Step 1: Write failing test for PickersCategoryScreen**

```dart
// test/pickers_category_screen_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/pickers_category_screen.dart';

void main() {
  testWidgets('PickersCategoryScreen renders all picker sections', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: PickersCategoryScreen(),
        ),
      ),
    );

    expect(find.text('选择器 (Picker)'), findsOneWidget);
    expect(find.text('1. 日期时间选择器'), findsOneWidget);
    expect(find.text('2. 地址选择器'), findsOneWidget);
    expect(find.text('3. 通用选择器'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/pickers_category_screen_test.dart`  
Expected: FAIL

- [ ] **Step 3: Implement `PickersCategoryScreen` and update `home_screen.dart`**

Update `home_screen.dart` tab label to `选择器 (Picker)`.

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/pickers_category_screen_test.dart`  
Expected: PASS

- [ ] **Step 5: Commit Task 7**

```bash
git add lib/screens/pickers_category_screen.dart lib/screens/home_screen.dart test/pickers_category_screen_test.dart
git commit -m "feat(picker): integrate upgraded PickersCategoryScreen into home screen"
```

---

### Task 8: Comprehensive Suite Verification & Walkthrough Artifact

- [ ] **Step 1: Run full test suite**

Run: `flutter test`  
Expected: ALL PASS

- [ ] **Step 2: Run static analyzer**

Run: `flutter analyze`  
Expected: 0 errors, clean analysis

- [ ] **Step 3: Generate Walkthrough Artifact**

Write `walkthrough.md` summarizing implementation and test results.
