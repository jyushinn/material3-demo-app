# Design Spec: Design System Visualization Dashboard

This document defines the requirements, architecture, and UI layout for the Design System Visualization tab in the Material 3 Gallery showcase application.

---

## 1. Overview
Designers and developers need a shared, visual way to inspect and audit active design tokens (Colors, Typography, Shapes, Elevation, and Motion) inside the running application. This dashboard acts as a "living style guide" that updates in real-time as the theme switches between brand and dynamic modes.

---

## 2. Requirements & UI Components

### 2.1 Colors Visualizer
- **Goal**: Render a comprehensive grid of the active `ColorScheme` roles.
- **swatches**:
  - Primary (`primary` & `onPrimary`)
  - Secondary (`secondary` & `onSecondary`)
  - Tertiary (`tertiary` & `onTertiary`)
  - Surface (`surface` & `onSurface`)
  - Background (`background` & `onBackground`)
  - Error (`error` & `onError`)
- **Metadata**: Each swatch must show:
  - Role name.
  - Capitalized Hex code (e.g., `#0F62FE`).
  - Text sample of `on[Role]` color drawn on top of the `[Role]` color to visually demonstrate contrast ratio legibility.

### 2.2 Typography Scale
- **Goal**: Showcase the Material 3 Type scale.
- **Roles**:
  - `Display Large`, `Display Medium`, `Display Small`
  - `Headline Large`, `Headline Medium`, `Headline Small`
  - `Title Large`, `Title Medium`, `Title Small`
  - `Body Large`, `Body Medium`, `Body Small`
  - `Label Large`, `Label Medium`, `Label Small`
- **Metadata**: For each entry, display size (e.g., `32px`) and font weight (e.g., `Bold`).

### 2.3 Shapes & Elevation Visualizer
- **Goal**: Visualize the corner radius and drop-shadow elevations.
- **Radius Card Grid**: xs (`4.0`), sm (`8.0`), md (`12.0`), lg (`16.0`), xl (`28.0`).
- **Elevation Card Row**: Level 0 to Level 5, demonstrating shadows and M3 surface tint overlays.

### 2.4 Motion Lab
- **Goal**: Interactive playground to preview transition curves and durations.
- **Parameters**:
  - **Durations**: Short (`150ms`), Medium (`300ms`), Long (`500ms`).
  - **Curves**: Linear, EaseInOut, Emphasized (`Cubic(0.2, 0.0, 0.0, 1.0)`).
- **Interactive widget**: A shape that animates across its boundary, shifts colors, and scales when the user clicks "Play Animation".

---

## 3. Architecture & File Structure

We will introduce a new screen in `lib/screens/design_system_screen.dart` and register it in `lib/screens/home_screen.dart`.

```
lib/
├── screens/
│   ├── design_system_screen.dart   [NEW]
│   └── home_screen.dart            [MODIFY]
```

---

## 4. Implementation Steps

1. **Create** `lib/screens/design_system_screen.dart` containing all four cards (Colors, Typography, Shapes, Motion).
2. **Modify** `lib/screens/home_screen.dart`:
   - Import `design_system_screen.dart`.
   - Add the Design System menu item to the `destinations` drawer list.
   - Insert `DesignSystemScreen()` in the screen switcher list.
3. **Verify** using Hot Restart.
