# Figma MCP Design-to-Code Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add a new "Figma MCP (Design to Code)" tab in `HomeScreen` demonstrating Figma MCP connection status, design token extraction, live component rendering, and Flutter Dart code generation.

**Architecture:** Create a standalone responsive widget `FigmaMcpScreen` in `lib/screens/figma_mcp_screen.dart` and register it in `HomeScreen` (`lib/screens/home_screen.dart`).

**Tech Stack:** Flutter, Material 3, Dart

## Global Constraints

- Material 3 design system compliance (`MaterialTheme`, `Theme.of(context).colorScheme`).
- Responsive layout supporting desktop split-view and mobile vertical view.

---

### Task 1: Create FigmaMcpScreen Component

**Files:**
- Create: `lib/screens/figma_mcp_screen.dart`
- Test: `test/figma_mcp_screen_test.dart`

**Interfaces:**
- Consumes: Material 3 Theme (`Theme.of(context)`)
- Produces: `class FigmaMcpScreen extends StatefulWidget`

- [ ] **Step 1: Write failing widget test for FigmaMcpScreen**

```dart
// test/figma_mcp_screen_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/figma_mcp_screen.dart';

void main() {
  testWidgets('FigmaMcpScreen renders MCP connection status and presets', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: FigmaMcpScreen(),
        ),
      ),
    );

    expect(find.textContaining('Figma Desktop MCP'), findsOneWidget);
    expect(find.textContaining('Connected'), findsOneWidget);
    expect(find.text('Live Render Preview'), findsOneWidget);
    expect(find.text('Generated Flutter M3 Code'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/figma_mcp_screen_test.dart`
Expected: FAIL with compilation error (FigmaMcpScreen not defined)

- [ ] **Step 3: Write FigmaMcpScreen implementation**

Create `lib/screens/figma_mcp_screen.dart` with MCP connection status badge, node selector, split-view for Figma JSON inspection & M3 token mapping, live rendered widget, and Dart code viewer with copy feature.

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/figma_mcp_screen_test.dart`
Expected: PASS

- [ ] **Step 5: Commit**

```bash
git add lib/screens/figma_mcp_screen.dart test/figma_mcp_screen_test.dart
git commit -m "feat: add FigmaMcpScreen for design to code preview"
```

---

### Task 2: Integrate FigmaMcpScreen into HomeScreen

**Files:**
- Modify: `lib/screens/home_screen.dart`
- Test: `test/home_screen_navigation_test.dart`

**Interfaces:**
- Consumes: `FigmaMcpScreen` from `lib/screens/figma_mcp_screen.dart`
- Produces: Destination 11 in `HomeScreen` navigation drawer.

- [ ] **Step 1: Write failing navigation test**

```dart
// test/home_screen_navigation_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/home_screen.dart';

void main() {
  testWidgets('HomeScreen contains Figma MCP destination', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(
          isDark: false,
          seedColor: Colors.purple,
          systemType: null,
          onDarkChanged: (_) {},
          onSeedColorChanged: (_) {},
          onSystemTypeChanged: (_) {},
        ),
      ),
    );

    expect(find.text('Figma MCP (Design to Code)'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/home_screen_navigation_test.dart`
Expected: FAIL (text not found)

- [ ] **Step 3: Modify HomeScreen to add Figma MCP destination & screen**

In `lib/screens/home_screen.dart`:
1. Import `figma_mcp_screen.dart`.
2. Add `const FigmaMcpScreen()` to `_screens` list.
3. Add `NavigationDrawerDestination` with `Icons.hub_outlined` / `Icons.hub` and label `'Figma MCP (Design to Code)'`.

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/home_screen_navigation_test.dart`
Expected: PASS

- [ ] **Step 5: Commit**

```bash
git add lib/screens/home_screen.dart test/home_screen_navigation_test.dart
git commit -m "feat: integrate Figma MCP tab into HomeScreen navigation"
```
