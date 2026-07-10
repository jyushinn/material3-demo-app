# Design Spec: iOS-style Adaptive Snapping Sheet

This document defines the requirements, architecture, and UI layout for the iOS-style Adaptive Snapping Sheet (adaptive alarm creation modal) in the Material 3 Gallery application.

---

## 1. Overview
Users require a highly responsive sheet component that mirrors the behavior of modern iOS sheets.
- **Mobile/Narrow Mode (width <= 600px)**: The sheet anchors to the bottom. It can be dragged vertically to snap to three specific detent levels:
  - **Medium Detent**: ~50% of the viewport height.
  - **Large Detent**: ~88% of the viewport height (just below the status bar).
  - **Fullscreen Detent**: 100% of the viewport height.
  - **Dismiss threshold**: Dragging below ~35% viewport height triggers a smooth dismiss transition.
- **Desktop/Wide Mode (width > 600px)**: The sheet automatically adapts to a centered dialog card/panel of fixed dimensions (e.g. width: 450px, height: 600px).
- **Dynamic Transition**: If the browser or app window is resized while the dialog is open, the UI must dynamically transition between the bottom sheet and the centered panel without losing any form state.

---

## 2. Requirements & UI Components

### 2.1 Adaptive Container (`AdaptiveSnappingSheet`)
- **Layout Selection**: Uses `LayoutBuilder` and `MediaQuery` to detect screen width.
  - Switches layout dynamically when screen width crosses the `600px` threshold.
- **Form State Preservation**: The form state (alarm time, label, repeat days, vibrate, snooze) is defined in a state container that remains active during the transition.
- **Gesture Control (Mobile)**:
  - Drag handle at the top of the sheet.
  - Vertical swipe gestures update sheet height.
  - Snaps to the nearest detent (50%, 88%, 100%) on drag release using standard spring-like physics curves.
  - Animates shape transitions: rounded top corners (28dp) in medium/large detents, and sharp corners (0dp) in fullscreen detent.
  - Dismisses when swiped down past the medium detent threshold.

### 2.2 Alarm Form Content (`AlarmFormContent`)
- **iOS/M3 Hybrid Visual Style**: Beautiful cards, neat grids, and dynamic coloring matching the app theme.
- **Time Selection**:
  - A scrollable, elegant time picker (Cupertino-style or a custom scrollable wheel/list for Hours, Minutes, and AM/PM) representing the iOS Alarm feel.
- **Label Input**:
  - Text field for the alarm label.
- **Repeat selection**:
  - Custom horizontal selector or chip group for days of the week (Mon to Sun).
- **Settings List**:
  - Sound/Ringtone option selector.
  - "Snooze" toggle switch.
  - "Vibrate" toggle switch.
- **Actions Bar**:
  - Top header (Cancel and Save/Add buttons).

---

## 3. Architecture & File Structure

We will add a new component and demo code. We will place the core sheet logic in a dedicated widget file for clean modularity, and integrate the trigger button into the Dialogs screen.

```
lib/
├── screens/
│   ├── dialogs_screen.dart             [MODIFY] (Add iOS Adaptive Sheet trigger card)
├── widgets/
│   ├── adaptive_snapping_sheet.dart    [NEW] (Generic adaptive sheet skeleton and physics)
│   ├── alarm_form_content.dart          [NEW] (Alarm input form layout & state)
```

---

## 4. Implementation Steps

1. **Create** `lib/widgets/alarm_form_content.dart` containing the data structure for Alarm input and the UI form.
2. **Create** `lib/widgets/adaptive_snapping_sheet.dart` to implement:
   - `LayoutBuilder` responsive logic.
   - Gesture dragging and snapping physics for bottom sheet mode.
   - Corner radius animation based on sheet height.
   - Centered card fallback for desktop mode.
3. **Modify** `lib/screens/dialogs_screen.dart`:
   - Import `adaptive_snapping_sheet.dart` and `alarm_form_content.dart`.
   - Add a card section for "iOS-Style Adaptive Sheets" with a trigger button "Create Alarm (iOS Adaptive Sheet)".
   - Implement the `_showAdaptiveIOSSheet(context)` launcher using `showGeneralDialog` or a custom navigator transition.
4. **Verify** dynamic layout switching, dragging/snapping detents, and form state preservation during resize.
