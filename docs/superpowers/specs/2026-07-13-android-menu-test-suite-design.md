# Design Spec: Android Menu & Edit Toolbar Test Suite

This document defines the requirements, visual design, and architecture for the **Android Menu & Edit Toolbar Test Suite** in the Material 3 Gallery application.

---

## 1. Overview & Objectives

Users require a comprehensive testing environment in the M3 Gallery app to:
1. **Compare iOS Edit Menus vs. Android Native Equivalents**:
   - Understand and interactively test iOS-style edit menus vs. Android M3 Floating Text Selection Toolbar vs. Android Contextual Action Bar (CAB / ActionMode).
2. **Test All Customizable Options for Android Menus**:
   - Provide an interactive control dashboard and live preview to dynamically configure and verify every customizable property of Material 3 `MenuAnchor`, `DropdownMenu`, `PopupMenuButton`, and Context Menus in real time.

---

## 2. Feature Breakdown

### 2.1 Tab 1: Edit Menus & Contextual Action Bar Comparison (iOS vs. Android)
- **Text Selection Toolbar Demo**:
  - A text editing/selection sandbox text block (`TextField` / `SelectableText`).
  - Toggle between **Android M3 Floating Selection Toolbar** (with Cut, Copy, Paste, Share, AI Summary, Translate, Highlight) and **iOS Edit Menu Style** (horizontal pill with pagination arrows).
  - Demonstrates native Flutter `contextMenuBuilder` customization capabilities.
- **Contextual Action Bar (CAB) Demo**:
  - Interactive multi-select list (e.g., Email or Message list).
  - Selecting items dynamically transforms the Top App Bar into an Android Contextual Action Bar showing item count ("3 selected"), select all checkbox, and quick contextual actions (Delete, Mark as Read, Share, Star).

### 2.2 Tab 2: Android Menu Interactive Customization Test Bench
Provides a live target menu anchor and a comprehensive controls dashboard to customize and test:
- **Appearance & Styling**:
  - **Corner Radius (Shape)**: 0dp (None), 4dp (Extra Small), 8dp (Small/M3 Default), 12dp (Medium), 16dp (Large), 28dp (Extra Large), 9999dp (Full Pill).
  - **Tonal Elevation / Shadow**: Level 0 (0dp), Level 1 (1dp), Level 2 (3dp), Level 3 (6dp), Level 4 (8dp), Level 5 (12dp).
  - **Surface Container Color**: Surface, Primary Container, Surface Variant, Surface Container Highest, Custom Color Tint.
  - **Border & Outline**: Enable/disable border, border thickness (1px ~ 3px), border color.
- **Content & Structure**:
  - **Density / Padding**: Standard (48dp height per item) vs. Compact / Dense (36dp height).
  - **Leading Icons**: Show/hide leading icons with customizable icon set.
  - **Trailing Attributes / Shortcuts**: Keyboard shortcuts (`Ctrl+C`, `Cmd+S`), badges, or trailing text.
  - **Item State**: Toggle disabled/read-only items.
  - **Cascading Submenus**: 2-level and 3-level nested submenus (`SubmenuButton`).
  - **Embedded Custom Controls**: Items containing interactive `Switch`, `Checkbox`, `Slider`, or a search filter input field inside the menu.
- **Positioning & Layout**:
  - **Anchor Alignment**: Top-Left, Top-Right, Bottom-Left, Bottom-Right, Center.
  - **Offset (X, Y)**: Sliders to adjust horizontal offset (-100px to +100px) and vertical offset (-100px to +100px).
  - **Max Height & Scrolling**: Restrict menu height (e.g., 200px) to verify scrolling behavior and indicator dividers.

---

## 3. Architecture & File Structure

```
lib/
├── screens/
│   ├── home_screen.dart                       [MODIFY] (Add new drawer entry & navigation index)
│   ├── menu_test_screen.dart                  [NEW] (Main container tab screen for Menu Test Suite)
├── widgets/
│   ├── edit_menu_comparison_card.dart         [NEW] (iOS vs Android Text Selection & CAB demo)
│   ├── menu_customizer_controls.dart          [NEW] (Interactive controls panel for menu options)
│   ├── customizable_menu_preview.dart         [NEW] (Live preview target with dynamically styled MenuAnchor)
```

---

## 4. Verification Plan

1. **Text Selection Toolbar Verification**:
   - Selecting text in the sandbox opens the custom selection menu with M3 icons & custom actions ("AI Summary", "Translate").
2. **CAB Verification**:
   - Toggling list check items morphs the app bar header into selection state with actions and count update.
3. **Interactive Menu Customizer Verification**:
   - Changing corner radius, elevation, background color, border, density, offset X/Y updates the live menu target immediately.
   - Submenus and embedded interactive switches/checkboxes operate smoothly inside the popup menu.
