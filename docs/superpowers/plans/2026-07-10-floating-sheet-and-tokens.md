# Floating Bottom Sheets & Motion Tokens Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:**
1. Extract hardcoded curves and durations in `AdaptivePanel` into a clean tokenized configuration class `AppMotionTokens`.
2. Add a boolean parameter `isDocked` (defaulting to `true`) to `showAdaptivePanel` and `AdaptivePanel`.
3. If `isDocked == false`, render the mobile bottom sheet as a floating card with margin gaps and fully rounded corners.
4. Integrate a "Floating Alarm Sheet (0.5 Detent)" demo button inside `DialogsScreen` to demonstrate the non-docked layout.

---

### Task 1: Refactor `AdaptivePanel` to Support Motion Tokens & Floating Cards

**Files:**
- Modify: `lib/widgets/adaptive_panel.dart`
- Create: `test/adaptive_panel_floating_test.dart`

- [ ] **Step 1: Declare `AppMotionTokens` inside `lib/widgets/adaptive_panel.dart`**
  ```dart
  class AppMotionTokens {
    static const Duration entranceDuration = Duration(milliseconds: 300);
    static const Duration snapDuration = Duration(milliseconds: 250);
    static const Curve scaleCurve = Curves.easeOutBack;
    static const Curve slideCurve = Curves.easeOutCubic;
  }
  ```

- [ ] **Step 2: Add `isDocked` parameter to `AdaptivePanel` and refactor mobile builder**
  - Add parameter `final bool isDocked;` to constructor (default `true`).
  - Calculate `borderRadius` dynamically:
    - If `isDocked == true`: `BorderRadius.vertical(top: Radius.circular(cornerRadius))`.
    - If `isDocked == false`: `BorderRadius.circular(24.0)`.
  - Calculate bottom and horizontal padding:
    - If `isDocked == true`: `0.0`.
    - If `isDocked == false`: horizontal `16.0`, bottom `16.0` (with SafeArea protection).

- [ ] **Step 3: Write tests for floating cards layout**
  Create `test/adaptive_panel_floating_test.dart` verifying that `isDocked: false` applies padding/margins.

---

### Task 2: Integrate Floating Sheet Trigger in DialogsScreen

**Files:**
- Modify: `lib/screens/dialogs_screen.dart`

- [ ] **Step 1: Add trigger button in "iOS-Style Adaptive Sheets" card**
  - Add a button "Floating Alarm Sheet (Non-Docked)" next to "Create Alarm (iOS Adaptive Sheet)".
  - Launcher code:
    ```dart
    void _showFloatingAlarmSheet(BuildContext context) {
      showAdaptivePanel(
        context: context,
        isDocked: false,
        detents: const [0.5],
        isDraggable: false,
        desktopLayout: DesktopLayout.centeredDialog,
        builder: (onClose) => AlarmFormContent(
          onCancel: onClose,
          onSave: (data) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Floating alarm saved!')),
            );
            onClose();
          },
        ),
      );
    }
    ```

- [ ] **Step 2: Update the visual API guide documentation card**
  - Add `isDocked` documentation parameters to the on-screen code interface guide card in `dialogs_screen.dart`.

- [ ] **Step 3: Run all unit and integration tests**
  - Verify all tests pass: `flutter test`.
