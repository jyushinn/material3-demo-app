# Android Menu & Edit Toolbar Test Suite Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a comprehensive Android Menu & Edit Toolbar Test Suite in the Flutter M3 Gallery app, allowing users to compare iOS Edit Menus with Android native equivalents (Floating Text Selection Toolbar & CAB) and interactively tweak/test every customizable parameter of Android Menus in real-time.

**Architecture:** Create modular widgets for the comparison card and interactive menu customizer controls, composed inside a new `MenuTestScreen` tabbed interface, and linked directly into `HomeScreen` navigation drawer.

**Tech Stack:** Flutter, Material Design 3 (`MenuAnchor`, `SubmenuButton`, `MenuItemButton`, `DropdownMenu`, `PopupMenuButton`, `contextMenuBuilder`, `ThemeData`).

## Global Constraints
- Material 3 styling (`useMaterial3: true`).
- Follow established M3 design tokens (`colorScheme`, `shapes`, `elevation`).
- Clean modular code with zero external breaking changes.

---

### Task 1: Edit Menu & Contextual Action Bar (CAB) Comparison Widget

**Files:**
- Create: `lib/widgets/edit_menu_comparison_card.dart`
- Create: `test/edit_menu_comparison_card_test.dart`

**Interfaces:**
- Produces: `EditMenuComparisonCard` widget for comparing iOS Edit Menu vs. Android Floating Text Selection Toolbar vs. Contextual Action Bar (CAB).

- [ ] **Step 1: Write widget test for EditMenuComparisonCard**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/widgets/edit_menu_comparison_card.dart';

void main() {
  testWidgets('EditMenuComparisonCard renders text selection and CAB demo', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: EditMenuComparisonCard(),
          ),
        ),
      ),
    );

    expect(find.textContaining('Text Selection Toolbar'), findsOneWidget);
    expect(find.textContaining('Contextual Action Bar'), findsOneWidget);
    expect(find.byType(TextField), findsWidgets);
  });
}
```

- [ ] **Step 2: Run test to verify failure**

Run: `flutter test test/edit_menu_comparison_card_test.dart`
Expected: FAIL (Target file does not exist)

- [ ] **Step 3: Create EditMenuComparisonCard widget**

Create `lib/widgets/edit_menu_comparison_card.dart` implementing:
- Interactive text selection box with customized `contextMenuBuilder` displaying Cut, Copy, Paste, Share, AI Summary, Translate, Highlight actions.
- Style toggle between iOS floating pill aesthetic and Android M3 rounded card floating toolbar aesthetic.
- Interactive multi-select items list (Email list) showing Contextual Action Bar (CAB) header transformation ("N selected", Select All, Delete, Mark as read).

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/edit_menu_comparison_card_test.dart`
Expected: PASS

- [ ] **Step 5: Commit Task 1**

```bash
git add lib/widgets/edit_menu_comparison_card.dart test/edit_menu_comparison_card_test.dart
git commit -m "feat: add EditMenuComparisonCard for iOS vs Android edit menu comparison"
```

---

### Task 2: Menu Interactive Customization Controls & Live Preview

**Files:**
- Create: `lib/widgets/menu_customizer_controls.dart`
- Create: `lib/widgets/customizable_menu_preview.dart`
- Create: `test/menu_customizer_test.dart`

**Interfaces:**
- Produces: `MenuCustomizerState` data class, `MenuCustomizerControls` sidebar widget, and `CustomizableMenuPreview` live target widget.

- [ ] **Step 1: Write test for Menu Customizer**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/widgets/menu_customizer_controls.dart';
import 'package:m3_demo_app/widgets/customizable_menu_preview.dart';

void main() {
  testWidgets('CustomizableMenuPreview renders menu trigger button', (WidgetTester tester) async {
    final state = MenuCustomizerConfig();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomizableMenuPreview(config: state),
        ),
      ),
    );

    expect(find.text('Test Custom Menu'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run test to verify failure**

Run: `flutter test test/menu_customizer_test.dart`
Expected: FAIL (Target files do not exist)

- [ ] **Step 3: Implement MenuCustomizerConfig, MenuCustomizerControls, and CustomizableMenuPreview**

In `lib/widgets/menu_customizer_controls.dart`:
- Define `MenuCustomizerConfig` holding parameters:
  - `cornerRadius` (double: 0..28)
  - `elevation` (double: 0..12)
  - `surfaceColorOption` (enum: Default Surface, Primary Container, Surface Variant, Surface Container Highest)
  - `hasBorder` (bool)
  - `isDense` (bool)
  - `showLeadingIcons` (bool)
  - `showTrailingShortcuts` (bool)
  - `hasSubmenu` (bool)
  - `hasEmbeddedSwitch` (bool)
  - `hasDisabledItems` (bool)
  - `alignment` (Alignment)
  - `offsetX` (double)
  - `offsetY` (double)
  - `maxHeight` (double?)

In `lib/widgets/customizable_menu_preview.dart`:
- Use `MenuAnchor` configured with `MenuCustomizerConfig` properties (style override, offset, children, submenus, trailing shortcuts, embedded switches).

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/menu_customizer_test.dart`
Expected: PASS

- [ ] **Step 5: Commit Task 2**

```bash
git add lib/widgets/menu_customizer_controls.dart lib/widgets/customizable_menu_preview.dart test/menu_customizer_test.dart
git commit -m "feat: add MenuCustomizerControls and CustomizableMenuPreview for real-time menu testing"
```

---

### Task 3: Create MenuTestScreen & Integrate into Navigation Drawer

**Files:**
- Create: `lib/screens/menu_test_screen.dart`
- Modify: `lib/screens/home_screen.dart`
- Create: `test/menu_test_screen_test.dart`

**Interfaces:**
- Consumes: `EditMenuComparisonCard`, `MenuCustomizerControls`, `CustomizableMenuPreview`.
- Produces: `MenuTestScreen` tabbed interface integrated into `HomeScreen`.

- [ ] **Step 1: Write test for MenuTestScreen**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/menu_test_screen.dart';

void main() {
  testWidgets('MenuTestScreen renders tabs and cards', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: MenuTestScreen(),
      ),
    );

    expect(find.textContaining('Android Menu & Edit Toolbar Test Suite'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run test to verify failure**

Run: `flutter test test/menu_test_screen_test.dart`
Expected: FAIL (`menu_test_screen.dart` not created yet)

- [ ] **Step 3: Create MenuTestScreen and update HomeScreen**

1. Create `lib/screens/menu_test_screen.dart` with TabBar ("iOS vs Android Edit Menus & CAB", "Android Menu Interactive Customizer").
2. Update `lib/screens/home_screen.dart` to add a new `NavigationDrawerDestination` (Icon: `Icons.menu_open`, Label: `Android Menu Test Suite`) and link it in `_screens`.

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/menu_test_screen_test.dart`
Expected: PASS

- [ ] **Step 5: Commit Task 3**

```bash
git add lib/screens/menu_test_screen.dart lib/screens/home_screen.dart test/menu_test_screen_test.dart
git commit -m "feat: integrate MenuTestScreen into HomeScreen drawer navigation"
```

---

### Task 4: Full Suite Verification & Polish

- [ ] **Step 1: Run all tests in the repository**

Run: `flutter test`
Expected: All tests pass.

- [ ] **Step 2: Verify Flutter build and analyze for zero warnings**

Run: `flutter analyze`
Expected: No errors.

- [ ] **Step 3: Commit final updates**

```bash
git add .
git commit -m "feat: complete Android Menu & Edit Toolbar Test Suite"
```
