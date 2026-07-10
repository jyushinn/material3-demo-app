# Motion Preset Tuning & Docking Toggle Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:**
1. Update `showAdaptivePanel` and `AdaptivePanel` to accept optional `entranceDuration`, `scaleCurve`, and `slideCurve` parameter overrides.
2. Build an interactive configuration controller card inside `DialogsScreen`: **"Adaptive Panel Motion & Layout Settings (面板动效与布局调试)"**.
3. Inside this card:
   - Provide an **"isDocked / 贴底模式"** Switch toggle that updates a state variable `_isDocked`.
   - Provide M3 and M3 Expressive animation curves Choice Chips:
     - **M3 Emphasized (Cubic(0.2, 0, 0, 1), 400ms)**
     - **M3 Decelerate (Cubic(0, 0, 0.2, 1), 300ms)**
     - **M3 Expressive Spring (Curves.easeOutBack, 400ms)**
     - **M3 Expressive Elastic (Curves.elasticOut, 650ms)**
     - **Fluid / Linear (Curves.linear, 300ms)**
4. Pass these active state tuning configurations to all demo launcher triggers.

---

### Task 1: Refactor `AdaptivePanel` launcher to accept curve/duration overrides

**Files:**
- Modify: `lib/widgets/adaptive_panel.dart`
- Create: `test/adaptive_panel_overrides_test.dart`

- [ ] **Step 1: Update parameters in `showAdaptivePanel` and `AdaptivePanel`**
  - Add parameters:
    - `Duration? entranceDuration`
    - `Curve? scaleCurve`
    - `Curve? slideCurve`
  - In `showAdaptivePanel` constructor, construct the `AnimationController` using `entranceDuration ?? AppMotionTokens.entranceDuration`.
  - In `AdaptivePanel` state builder:
    - Use `widget.scaleCurve ?? AppMotionTokens.scaleCurve` inside wide scale transitions.
    - Use `widget.slideCurve ?? AppMotionTokens.slideCurve` inside snaps.

- [ ] **Step 2: Write verification unit test**
  Create `test/adaptive_panel_overrides_test.dart` to verify that passing custom curves compiles and applies correctly.

---

### Task 2: Build the Tuning Interface in `DialogsScreen`

**Files:**
- Modify: `lib/screens/dialogs_screen.dart`

- [ ] **Step 1: Declare state properties in `_DialogsScreenState`**
  ```dart
  bool _isDocked = true;
  String _selectedPreset = 'M3 Expressive Spring';
  Curve _selectedCurve = AppMotionTokens.scaleCurve;
  Duration _selectedDuration = AppMotionTokens.entranceDuration;
  ```

- [ ] **Step 2: Construct the Tuning Card in `build`**
  Add **"Adaptive Panel Motion & Layout Settings (面板动效与布局调试)"** at the top of the cards list. It includes:
  - Docked mode toggle switch.
  - Choice chips for animation curve presets.

- [ ] **Step 3: Update launcher callbacks to pass active configuration overrides**
  Pass `isDocked: _isDocked`, `entranceDuration: _selectedDuration`, `scaleCurve: _selectedCurve`, `slideCurve: _selectedCurve` to `showAdaptivePanel` inside all demo launchers.

- [ ] **Step 4: Run all tests to verify correct compilation**
  Run `flutter test`.
