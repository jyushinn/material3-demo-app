# Design Token Dashboard Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a complete Design Token statistics & visualizer dashboard in `DesignSystemScreen` (`lib/screens/design_system_screen.dart`), listing token counts and exact HEX/ARGB/px/dp values for all 56 design tokens from `AppTheme`.

**Architecture:** Update `DesignSystemScreen` to extract all 30 `ColorScheme` roles, 15 `TextTheme` roles, 5 border radii, and 6 elevation levels into structured token objects. Add a Summary Stats Hero Card at the top, and render rich visual grid/list displays for color, typography, shape, and elevation tokens.

**Tech Stack:** Flutter, Material 3, `m3e_core`.

## Global Constraints
- Target file: `lib/screens/design_system_screen.dart`
- Target theme source: `Theme.of(context).colorScheme` and `Theme.of(context).textTheme`
- Must preserve existing M3E showcase components and Motion Lab card below the token section.

---

### Task 1: Add Design Token Summary Header and Token Extraction Data Models

**Files:**
- Modify: `lib/screens/design_system_screen.dart`

**Interfaces:**
- Consumes: `Theme.of(context)` (`colorScheme`, `textTheme`)
- Produces: Complete token list data structures (`colorRoles` containing 30 tokens, `typographyStyles` containing 15 tokens, `radiusTokens` containing 5 tokens, `elevationTokens` containing 6 tokens) and `TokensOverviewCard` UI widget.

- [ ] **Step 1: Define full Token Data Collections in DesignSystemScreen**

Add all 30 ColorScheme tokens, 15 TextTheme tokens, 5 Radius tokens, and 6 Elevation tokens to `DesignSystemScreen.build()`.

```dart
final colorRoles = [
  {'name': 'Primary', 'key': 'primary', 'color': colorScheme.primary, 'onColor': colorScheme.onPrimary, 'desc': 'High-emphasis key action fill'},
  {'name': 'On Primary', 'key': 'onPrimary', 'color': colorScheme.onPrimary, 'onColor': colorScheme.primary, 'desc': 'Text/icons on primary fill'},
  {'name': 'Primary Container', 'key': 'primaryContainer', 'color': colorScheme.primaryContainer, 'onColor': colorScheme.onPrimaryContainer, 'desc': 'Standout container background'},
  {'name': 'On Primary Container', 'key': 'onPrimaryContainer', 'color': colorScheme.onPrimaryContainer, 'onColor': colorScheme.primaryContainer, 'desc': 'Text/icons on primary container'},
  {'name': 'Secondary', 'key': 'secondary', 'color': colorScheme.secondary, 'onColor': colorScheme.onSecondary, 'desc': 'Less prominent component fill'},
  {'name': 'On Secondary', 'key': 'onSecondary', 'color': colorScheme.onSecondary, 'onColor': colorScheme.secondary, 'desc': 'Text/icons on secondary fill'},
  {'name': 'Secondary Container', 'key': 'secondaryContainer', 'color': colorScheme.secondaryContainer, 'onColor': colorScheme.onSecondaryContainer, 'desc': 'Tonal button & chip fill'},
  {'name': 'On Secondary Container', 'key': 'onSecondaryContainer', 'color': colorScheme.onSecondaryContainer, 'onColor': colorScheme.secondaryContainer, 'desc': 'Text/icons on secondary container'},
  {'name': 'Tertiary', 'key': 'tertiary', 'color': colorScheme.tertiary, 'onColor': colorScheme.onTertiary, 'desc': 'Contrasting accent fill'},
  {'name': 'On Tertiary', 'key': 'onTertiary', 'color': colorScheme.onTertiary, 'onColor': colorScheme.tertiary, 'desc': 'Text/icons on tertiary fill'},
  {'name': 'Tertiary Container', 'key': 'tertiaryContainer', 'color': colorScheme.tertiaryContainer, 'onColor': colorScheme.onTertiaryContainer, 'desc': 'Complementary container fill'},
  {'name': 'On Tertiary Container', 'key': 'onTertiaryContainer', 'color': colorScheme.onTertiaryContainer, 'onColor': colorScheme.tertiaryContainer, 'desc': 'Text/icons on tertiary container'},
  {'name': 'Error', 'key': 'error', 'color': colorScheme.error, 'onColor': colorScheme.onError, 'desc': 'Error state fill'},
  {'name': 'On Error', 'key': 'onError', 'color': colorScheme.onError, 'onColor': colorScheme.error, 'desc': 'Text/icons on error fill'},
  {'name': 'Error Container', 'key': 'errorContainer', 'color': colorScheme.errorContainer, 'onColor': colorScheme.onErrorContainer, 'desc': 'Error banner container fill'},
  {'name': 'On Error Container', 'key': 'onErrorContainer', 'color': colorScheme.onErrorContainer, 'onColor': colorScheme.errorContainer, 'desc': 'Text/icons on error container'},
  {'name': 'Surface', 'key': 'surface', 'color': colorScheme.surface, 'onColor': colorScheme.onSurface, 'desc': 'Default screen surface background'},
  {'name': 'On Surface', 'key': 'onSurface', 'color': colorScheme.onSurface, 'onColor': colorScheme.surface, 'desc': 'High-emphasis body text'},
  {'name': 'Surface Variant', 'key': 'surfaceVariant', 'color': colorScheme.surfaceVariant, 'onColor': colorScheme.onSurfaceVariant, 'desc': 'Subtle surface container fill'},
  {'name': 'On Surface Variant', 'key': 'onSurfaceVariant', 'color': colorScheme.onSurfaceVariant, 'onColor': colorScheme.surfaceVariant, 'desc': 'Medium-emphasis text & icons'},
  {'name': 'Background', 'key': 'background', 'color': colorScheme.background, 'onColor': colorScheme.onBackground, 'desc': 'Scaffold background'},
  {'name': 'On Background', 'key': 'onBackground', 'color': colorScheme.onBackground, 'onColor': colorScheme.background, 'desc': 'Text on background'},
  {'name': 'Inverse Surface', 'key': 'inverseSurface', 'color': colorScheme.inverseSurface, 'onColor': colorScheme.onInverseSurface, 'desc': 'Snackbars & tooltips background'},
  {'name': 'On Inverse Surface', 'key': 'onInverseSurface', 'color': colorScheme.onInverseSurface, 'onColor': colorScheme.inverseSurface, 'desc': 'Text on inverse surface'},
  {'name': 'Inverse Primary', 'key': 'inversePrimary', 'color': colorScheme.inversePrimary, 'onColor': colorScheme.primary, 'desc': 'Action text on inverse surface'},
  {'name': 'Outline', 'key': 'outline', 'color': colorScheme.outline, 'onColor': colorScheme.surface, 'desc': 'Field borders & important dividers'},
  {'name': 'Outline Variant', 'key': 'outlineVariant', 'color': colorScheme.outlineVariant, 'onColor': colorScheme.surface, 'desc': 'Decorative dividers & card borders'},
  {'name': 'Surface Tint', 'key': 'surfaceTint', 'color': colorScheme.surfaceTint, 'onColor': colorScheme.onPrimary, 'desc': 'Tonal elevation overlay color'},
  {'name': 'Shadow', 'key': 'shadow', 'color': colorScheme.shadow, 'onColor': Colors.white, 'desc': 'Drop shadow color'},
  {'name': 'Scrim', 'key': 'scrim', 'color': colorScheme.scrim, 'onColor': Colors.white, 'desc': 'Modal backdrop overlay color'},
];
```

- [ ] **Step 2: Define 15 Typography Tokens**

```dart
final typographyStyles = [
  {'name': 'Display Large', 'key': 'displayLarge', 'style': textTheme.displayLarge, 'size': '57px', 'weight': 'Regular (400)', 'desc': 'Hero headers'},
  {'name': 'Display Medium', 'key': 'displayMedium', 'style': textTheme.displayMedium, 'size': '45px', 'weight': 'Regular (400)', 'desc': 'Featured headlines'},
  {'name': 'Display Small', 'key': 'displaySmall', 'style': textTheme.displaySmall, 'size': '36px', 'weight': 'Regular (400)', 'desc': 'Section headers'},
  {'name': 'Headline Large', 'key': 'headlineLarge', 'style': textTheme.headlineLarge, 'size': '32px', 'weight': 'Regular (400)', 'desc': 'Screen titles'},
  {'name': 'Headline Medium', 'key': 'headlineMedium', 'style': textTheme.headlineMedium, 'size': '28px', 'weight': 'Regular (400)', 'desc': 'Card headlines'},
  {'name': 'Headline Small', 'key': 'headlineSmall', 'style': textTheme.headlineSmall, 'size': '24px', 'weight': 'Regular (400)', 'desc': 'Sub-headlines'},
  {'name': 'Title Large', 'key': 'titleLarge', 'style': textTheme.titleLarge, 'size': '22px', 'weight': 'Medium (500)', 'desc': 'App bar & dialog titles'},
  {'name': 'Title Medium', 'key': 'titleMedium', 'style': textTheme.titleMedium, 'size': '16px', 'weight': 'Medium (500)', 'desc': 'List item titles'},
  {'name': 'Title Small', 'key': 'titleSmall', 'style': textTheme.titleSmall, 'size': '14px', 'weight': 'Medium (500)', 'desc': 'Component sub-titles'},
  {'name': 'Body Large', 'key': 'bodyLarge', 'style': textTheme.bodyLarge, 'size': '16px', 'weight': 'Regular (400)', 'desc': 'Primary body text'},
  {'name': 'Body Medium', 'key': 'bodyMedium', 'style': textTheme.bodyMedium, 'size': '14px', 'weight': 'Regular (400)', 'desc': 'Secondary body text'},
  {'name': 'Body Small', 'key': 'bodySmall', 'size': '12px', 'weight': 'Regular (400)', 'desc': 'Captions & tooltips'},
  {'name': 'Label Large', 'key': 'labelLarge', 'style': textTheme.labelLarge, 'size': '14px', 'weight': 'Medium (500)', 'desc': 'Button text & tabs'},
  {'name': 'Label Medium', 'key': 'labelMedium', 'style': textTheme.labelMedium, 'size': '12px', 'weight': 'Medium (500)', 'desc': 'Chips & badges'},
  {'name': 'Label Small', 'key': 'labelSmall', 'style': textTheme.labelSmall, 'size': '11px', 'weight': 'Medium (500)', 'desc': 'Small captions & micro-copy'},
];
```

- [ ] **Step 3: Create Summary Stats Hero Card**

Create top summary card showing 56 Total Tokens, with stat chips for Colors (30), Typography (15), Shapes (5), Elevation (6).

---

### Task 2: Build Detailed Color Tokens & Typography Cards with HEX/ARGB/px Display

**Files:**
- Modify: `lib/screens/design_system_screen.dart`

**Interfaces:**
- Consumes: `colorRoles`, `typographyStyles`, `radiusTokens`, `elevationTokens`
- Produces: Rich grid UI for 30 color tokens showing `#HEX` and `0xFF...` ARGB, and Typography list with details.

- [ ] **Step 1: Enhance Color Palette Cards with HEX and ARGB formatting**

Update `_colorToHex` and add `_colorToArgb` helpers:
```dart
String _colorToHex(Color color) {
  return '#${color.value.toRadixString(16).substring(2).toUpperCase()}';
}

String _colorToArgb(Color color) {
  return '0x${color.value.toRadixString(16).padLeft(8, '0').toUpperCase()}';
}
```

Display each color token card with:
- Swatch background with `role['color']` and text in `role['onColor']`
- Token name and key (`primary`, `onPrimary`...)
- HEX (`#0F62FE`)
- ARGB (`0xFF0F62FE`)
- Description

- [ ] **Step 2: Update Typography Section**

Show all 15 typography styles with their font size (px), font weight, line height, letter spacing, and preview text.

- [ ] **Step 3: Update Shapes & Elevation Cards**

Display 5 Corner Radius Tokens (4px, 8px, 12px, 16px, 28px) and 6 Elevation Tokens (0dp, 1dp, 3dp, 6dp, 8dp, 12dp) with clear numeric badges.

- [ ] **Step 4: Verify in Flutter app and check layout**
