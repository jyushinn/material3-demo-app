# Figma MCP URL Design Restoration Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Refactor `FigmaMcpScreen` into a minimal console that accepts Figma URLs, logs step-by-step restoration progress, renders restored UI designs, and generates Flutter M3 code.

**Architecture:** Update `lib/screens/figma_mcp_screen.dart` with URL parsing (`parseFigmaUrl`), log console output state, live design canvas, and Dart code viewer.

**Tech Stack:** Flutter, Material 3, Dart

## Global Constraints

- Material 3 design system compliance.
- Support full Figma URLs (`https://www.figma.com/design/...`) and node IDs.

---

### Task 1: Add Figma URL Parser and Console Restoration State

**Files:**
- Modify: `lib/screens/figma_mcp_screen.dart`
- Test: `test/figma_mcp_screen_test.dart`

**Interfaces:**
- Consumes: User-entered Figma URL string or sample chip selection.
- Produces: Parsed `fileKey` & `nodeId`, restoration logs list `List<String> logs`, active UI widget, and generated Dart code string.

- [ ] **Step 1: Write failing widget test for Figma URL input & restoration console**

```dart
// test/figma_mcp_screen_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_demo_app/screens/figma_mcp_screen.dart';

void main() {
  testWidgets('FigmaMcpScreen parses URL and updates restoration console', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: FigmaMcpScreen(),
        ),
      ),
    );

    expect(find.text('Restore UI Design'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Restoration Console Logs'), findsOneWidget);

    // Tap Restore UI Design button
    await tester.tap(find.text('Restore UI Design'));
    await tester.pumpAndSettle();

    expect(find.textContaining('[MCP] Connected'), findsOneWidget);
    expect(find.textContaining('[URL] Parsed node ID'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/figma_mcp_screen_test.dart`
Expected: FAIL (button or text not found)

- [ ] **Step 3: Update FigmaMcpScreen implementation**

Implement `parseFigmaUrl` method, single URL input bar with "Restore UI Design" button and sample URL chips, UI result canvas, and tabbed Restoration Console / Code view.

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/figma_mcp_screen_test.dart`
Expected: PASS

- [ ] **Step 5: Commit**

```bash
git add lib/screens/figma_mcp_screen.dart test/figma_mcp_screen_test.dart
git commit -m "feat: implement minimal Figma URL design restoration console"
```
