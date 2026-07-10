# Popover Animation & Mobile Size Alignment Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Configure the mobile color picker popover to show as a non-draggable panel at 0.5 detent size, and fix the resizing/scale animation mismatch by decoupling the entrance progress controller (always `0.0` to `1.0`) from the mobile detents slider. Also, set popover scale transitions to align with the trigger button origin.

---

### Task 1: Refactor `AdaptivePanel` for Decoupled Animations & Dynamic Scale Alignments

**Files:**
- Modify: `lib/widgets/adaptive_panel.dart`
- Modify: `lib/screens/dialogs_screen.dart`

- [ ] **Step 1: Refactor `_AdaptivePanelState` in `lib/widgets/adaptive_panel.dart`**
  - Implement `_snapController` to animate detent snaps.
  - Track `_currentDetent` independently in the state.
  - Set `alignment` of popover scale transition to `Alignment.bottomCenter` if shown above, and `Alignment.topCenter` if shown below the button.
  - Ensure main `animationController` is driven via `forward()` and `reverse()` globally for all layouts.

- [ ] **Step 2: Update Color Picker trigger parameters in `lib/screens/dialogs_screen.dart`**
  - Set `detents: const [0.5]` and `isDraggable: false` for `_showColorPickerPopover`.

- [ ] **Step 3: Run all unit and integration tests**
  - Run `flutter test` to verify everything compiles and passes.
