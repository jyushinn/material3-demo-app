# Design Token Dashboard Design Spec

## Goal
Display a comprehensive Design Token dashboard on the **Design System** page (`lib/screens/design_system_screen.dart`), showing total token counts, categorized token counts (Color, Typography, Border Radius, Elevation), and full lists of tokens with their exact names, RGB/HEX color values, font specs, corner radii, and elevation levels based on `AppTheme`.

## Summary of Tokens (Total: 56 Tokens)

1. **Color Tokens (30 Tokens)**:
   - Primary: `primary`, `onPrimary`, `primaryContainer`, `onPrimaryContainer`
   - Secondary: `secondary`, `onSecondary`, `secondaryContainer`, `onSecondaryContainer`
   - Tertiary: `tertiary`, `onTertiary`, `tertiaryContainer`, `onTertiaryContainer`
   - Error: `error`, `onError`, `errorContainer`, `onErrorContainer`
   - Neutral & Surface: `surface`, `onSurface`, `surfaceVariant`, `onSurfaceVariant`, `background`, `onBackground`
   - Inverse: `inverseSurface`, `onInverseSurface`, `inversePrimary`
   - Structural: `outline`, `outlineVariant`, `surfaceTint`, `shadow`, `scrim`

2. **Typography Tokens (15 Tokens)**:
   - Display: `displayLarge` (57px), `displayMedium` (45px), `displaySmall` (36px)
   - Headline: `headlineLarge` (32px), `headlineMedium` (28px), `headlineSmall` (24px)
   - Title: `titleLarge` (22px), `titleMedium` (16px), `titleSmall` (14px)
   - Body: `bodyLarge` (16px), `bodyMedium` (14px), `bodySmall` (12px)
   - Label: `labelLarge` (14px), `labelMedium` (12px), `labelSmall` (11px)

3. **Border Radius Tokens (5 Tokens)**:
   - `xs`: 4.0 px
   - `sm`: 8.0 px
   - `md`: 12.0 px
   - `lg`: 16.0 px
   - `xl`: 28.0 px

4. **Elevation Tokens (6 Tokens)**:
   - Level 0: 0.0 dp
   - Level 1: 1.0 dp
   - Level 2: 3.0 dp
   - Level 3: 6.0 dp
   - Level 4: 8.0 dp
   - Level 5: 12.0 dp

## UI/UX Components on Design System Screen
1. **Tokens Overview Dashboard Card**:
   - Total Tokens Hero Stat (56 Tokens).
   - Category Breakdown badges with counts and icons.
   - Theme system status badge (Brand static tokens vs Dynamic seed algorithm, Light/Dark mode).

2. **Color Palette Tokens Grid**:
   - Expanded grid of 30 color tokens dynamically pulled from `Theme.of(context).colorScheme`.
   - Each item includes: swatch box, token name, Hex code (`#RRGGBB`), ARGB code (`0xFF...`), and role description.

3. **Typography Scale Tokens List**:
   - 15 text style entries displaying style name, font size (px), font weight, and sample text.

4. **Shapes & Elevation Cards**:
   - Visual boxes displaying corner radii and elevation shadows with exact px/dp values.
