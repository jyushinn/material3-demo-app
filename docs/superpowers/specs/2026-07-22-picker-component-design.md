# Design Specification: Upgrade Time Pickers to Comprehensive Picker (选择器) System

**Date**: 2026-07-22  
**Status**: Approved  
**Target Category**: Upgrading `时间选择器 (Time Pickers)` tab to `选择器 (Picker)` in `m3_demo_app`.

---

## 1. Overview & Objectives

This specification defines the design and implementation of the upgraded **Picker (选择器)** system for the Material 3 Flutter demo application. 
The system replaces the standard time pickers tab with a comprehensive component set that fulfills all rules in the design specification:

1. **Three Picker Types (类型)**:
   - **Date & Time Picker (日期时间选择器)**: Supports Gregorian (公历) and Lunar (农历, with 闰月), 12h/24h formats, empty year selection (`----`), and month-day linkage.
   - **Address Picker (地址选择器)**: 3-column cascading selection (Province $\rightarrow$ City $\rightarrow$ District).
   - **General Picker (通用选择器)**: Single-column or multi-column arbitrary option sets with optional cascading hierarchy.
2. **Two Content Views (内容区)**:
   - **Wheel View (滚轮视图)**: 5 visible rows (2 top unselected + 1 middle selected + 2 bottom unselected), click-to-locate, unit suffixes, boundary elastic damping for bounded sets vs infinite looping for continuous sets.
   - **Tile View (平铺视图)**: Calendar grid view with Month-Day navigation, Year-Month dropdown toggle (Normal state vs Active state), header arrows, swipe gesture support, today indicator, and selected state.
3. **Three Container Enclosures (承载容器)**:
   - **Menu (菜单)**: Popover, immediate effect, non-blocking.
   - **Panel (面板)**: Dialog / Bottom Sheet with Header title (showing dynamic date/time string like "2016年2月13日 星期五"), Content area, and Action buttons ("确定" / Cancel).
   - **Page (页面)**: Embedded inline page block with completion button ("完成").
4. **Customized Native M3 Pickers (原生 Date Picker 二次定制)**:
   - Customized wrapper for Flutter native `showDatePicker`, `showTimePicker`, and `showDateRangePicker` with M3 design token themes, ISO 8601 vs localized formatting, and contrast options.

---

## 2. Component Architecture & File Layout

```
lib/
  widgets/
    app_picker/
      lunar_calendar_utils.dart       # Lunar calendar date conversions & leap month logic
      app_wheel_picker.dart           # Core 5-row wheel picker widget with custom physics & click-to-center
      app_tile_date_picker.dart       # Flat month-day / year-month grid tile view
      app_date_time_picker.dart       # Date-Time picker combining wheel & tile views, lunar toggle, empty year
      app_address_picker.dart         # Province/City/District 3-column cascading picker
      app_general_picker.dart         # Generic single/multi-column wheel picker with cascade hooks
      app_picker_container.dart       # Menu, Panel (Dialog/Sheet), and Page container wrappers
      app_native_picker_customizer.dart # Secondary customized M3 native date/time pickers
  screens/
    pickers_category_screen.dart      # Upgraded demo screen replacing TimePickersCategoryScreen
```

---

## 3. Detailed Technical Requirements

### 3.1 Core Wheel View (`AppWheelPicker`)
- **Row Layout**: Exactly 5 visible rows of height `itemHeight` (default 44.0dp). Height of container is fixed to `5 * itemHeight` (220.0dp).
- **Selection Zone**: Fixed center row (index 2) highlighted with M3 `surfaceContainerHighest` fill and subtle `outlineVariant` border dividers.
- **Click-to-Locate**: 
  - Clicking any unselected visible row (top 2 or bottom 2) calculates target scroll offset and animates `ScrollController` smoothly to center that item.
  - Ignored when wheel is currently scrolling (velocity != 0).
- **Looping vs Damping Physics**:
  - Continuous unbounded sets (e.g. 00-59 minutes, 00-23 hours): Infinite looping using modular index calculation.
  - Bounded sets (e.g. AM/PM "上午/下午", year with `----` empty option): Finite set with elastic boundary damping (`BouncingScrollPhysics`).
- **Item Formatting**: Displays `label` + `suffix` (e.g., `2026` + `年`, `07` + `月`).

### 3.2 Date-Time Picker (`AppDateTimePicker`)
- **Linkages & Cascading Rules**:
  - **Month-Day linkage**: Day range automatically recalculates based on selected Month and Year (handling 28, 29, 30, 31 days).
  - **Empty Year (`----`) rules**:
    - Year column supports empty selection `----`.
    - When Year is `----`, real-time title omits Year ("07月22日 星期三").
    - Feb days range is 01-29; 30-day months (Apr, Jun, Sep, Nov) are 01-30; 31-day months are 01-31.
  - **Year Rollover**: Scrolling Dec 31 $\rightarrow$ Jan 1 increments Year (2022 $\rightarrow$ 2023).
  - **12-Hour AM/PM Rollover**: Scrolling 11 $\rightarrow$ 12 toggles AM $\leftrightarrow$ PM.
- **Lunar Calendar Toggle (农历切换)**:
  - Bottom switch item titled `农历` (default OFF / FALSE).
  - OFF: Displays Gregorian numbers ("2026年7月22日").
  - ON: Converts to Lunar dates ("二〇二六年六月初九", displaying leap months like "闰二月" when applicable).

### 3.3 Tile View (`AppTileDatePicker`)
- **Default State**: Month-Day calendar grid showing days of current month, weekday headers (一 二 三 四 五 六 日), today indicator, and selected date.
- **Header Controls**:
  - Left Arrow (`<`) and Right Arrow (`>`): Switch to previous / next month.
  - Dropdown Button: Displays current Year & Month (e.g. `2026年7月`) with arrow icon.
- **Dropdown Toggle**:
  - Normal State: Dropdown arrow points down ($\vee$). View shows Month-Day grid.
  - Active State: Dropdown arrow points up ($\wedge$). View switches to Year-Month wheel/grid selector.
  - Clicking dropdown button toggles between Normal State and Active State.

### 3.4 Address Picker (`AppAddressPicker`)
- 3 columns: Province (省), City (市), District (区).
- Selecting Province updates City list and sets City index to 0.
- Selecting City updates District list and sets District index to 0.

### 3.5 General Picker (`AppGeneralPicker`)
- Supports single-column (e.g. Category), multi-column independent (e.g. Height/Weight), and multi-column cascading (e.g. Category $\rightarrow$ Subcategory).

### 3.6 Container Enclosures (`AppPickerContainer`)
- **Menu Container**: Compact popover menu anchored to button, instant update on change.
- **Panel Container**: Dialog / Modal Bottom Sheet with:
  - Title Area: Dynamic live summary (e.g., `2016年2月13日 星期五`).
  - Content Area: Wheel View or Tile View.
  - Action Bar: `确定` (Commit selection and dismiss panel) and Close/Cancel button.
- **Page Container**: Embedded inline card view with `完成` completion button.

### 3.7 Native M3 Pickers Customization (`AppNativePickerCustomizer`)
- Custom themed wrappers for `showDatePicker`, `showTimePicker`, `showDateRangePicker` featuring M3 color tokens, rounded shape corners, custom action buttons, and ISO 8601 formatting options.

---

## 4. Verification Plan

### Automated Verification
1. Create a widget test suite `test/app_picker_test.dart` verifying:
   - Wheel picker rendering 5 visible rows and selection highlight.
   - Click-to-locate trigger when tapping unselected item.
   - Month-day dynamic day limits (Feb leap year vs normal year vs empty year).
   - Lunar calendar switch toggle output.
   - Tile view dropdown button state toggle between Month-Day grid and Year-Month selector.
   - Address picker cascading province-city-district linkage.
2. Run `flutter test` to ensure 100% pass rate.
3. Run `flutter analyze` to guarantee zero syntax or lint errors.

### Manual Verification
1. Run application via Web / Chrome simulator.
2. Interact with all demo pickers under `选择器 (Picker)` category tab.
3. Confirm dark mode & light mode visual styling adhering to M3 specifications.
