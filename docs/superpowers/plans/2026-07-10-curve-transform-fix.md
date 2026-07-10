# Curve Transformation Animation Mismatch Fix Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Ensure selected curves are applied to all animation parameters (height transitions on mobile sheets, opacity fading on dialog barrier overlays) by wrapping the linear `animationController` value in a `CurveTween`.

---

### Task 1: Refactor `AdaptivePanel` State Builder for Curve Mapping

**Files:**
- Modify: `lib/widgets/adaptive_panel.dart`

- [ ] **Step 1: Apply CurveTween inside mobile bottom sheet builder**
  In `lib/widgets/adaptive_panel.dart` (mobile builder):
  - Replace:
    ```dart
    final heightFactor = widget.animationController.value;
    ```
    with:
    ```dart
    final curveToUse = widget.slideCurve ?? AppMotionTokens.slideCurve;
    final heightFactor = CurveTween(curve: curveToUse).transform(widget.animationController.value);
    ```

- [ ] **Step 2: Apply CurveTween inside desktop centered dialog builder**
  In `lib/widgets/adaptive_panel.dart` (centered dialog builder):
  - Replace:
    ```dart
    final opacityVal = widget.animationController.value;
    ```
    with:
    ```dart
    final curveToUse = widget.scaleCurve ?? AppMotionTokens.scaleCurve;
    final opacityVal = CurveTween(curve: curveToUse).transform(widget.animationController.value);
    ```

- [ ] **Step 3: Run all unit and integration tests**
  Verify everything compiles and passes: `flutter test`.
