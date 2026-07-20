# Figma Panel Animation Token Design Spec

Date: 2026-07-20
Status: Approved

## Overview
Apply the design animation parameters from the Figma active artboard frame to the global adaptive panel control (`AdaptivePanel`) in Flutter. Update `AppMotionTokens` and `showAdaptivePanel` transition mechanics to match the smooth emphasized entrance/exit curve and motion timing.

## Design Changes

### 1. Motion Tokens (`lib/widgets/adaptive_panel.dart`)
Update `AppMotionTokens`:
- `entranceDuration`: `Duration(milliseconds: 400)` (Emphasized decelerate curve timing)
- `exitDuration`: `Duration(milliseconds: 200)` (Emphasized accelerate curve timing)
- `scaleCurve`: `Cubic(0.05, 0.7, 0.1, 1.0)` (Emphasized decelerate curve with subtle elastic feel)
- `slideCurve`: `Cubic(0.2, 0.0, 0.0, 1.0)` (Smooth emphasized easing)

### 2. Adaptive Panel Integration (`lib/widgets/adaptive_panel.dart`)
- Update `showAdaptivePanel` overlay entry controller duration and reverse duration.
- Apply `scaleCurve` to `CurvedAnimation` driving scale and opacity in `AdaptivePanel`.

## Verification Plan
1. Automated tests: `flutter test test/adaptive_panel_test.dart` (if test exists or create test verifying motion token constants and widget rendering).
2. Hot reload / manual verification on Flutter Web dev server.
