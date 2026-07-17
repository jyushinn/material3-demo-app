# PX vs DP Visual Demo Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build an interactive educational screen (`PxVsDpScreen`) in `m3_demo_app` that demonstrates the differences between `px` (physical pixels) and `dp` (density-independent pixels) with real-time DPR calculators and side-by-side device visual previews.

**Architecture:** Create a self-contained Flutter screen widget (`PxVsDpScreen`) using Material 3 card layouts, customizable density scale controls, formula breakdown views, and simulated device frame containers for live visual comparison. Register the screen as a new destination in `HomeScreen`.

**Tech Stack:** Flutter, Dart, Material 3 (`ThemeData`, `Card`, `Slider`, `SegmentedButton`, `NavigationDrawer`).

## Global Constraints

- Must follow Material Design 3 guidelines (`Theme.of(context).colorScheme`).
- Zero non-standard external dependencies; use native Flutter widgets.
- Complete unit/widget tests for calculation math and UI rendering.

---

### Task 1: Create `PxVsDpScreen` Screen & Visual Components

**Files:**
- Create: `lib/screens/px_vs_dp_screen.dart`

**Interfaces:**
- Consumes: Flutter standard Material widgets.
- Produces: `const PxVsDpScreen({super.key})` widget.

- [ ] **Step 1: Write the code for `PxVsDpScreen`**

Create `lib/screens/px_vs_dp_screen.dart` containing:
1. Header Card explaining PX, DP, DPI, DPR ($1dp = 1px \text{ at } 160dpi$).
2. Density matrix reference table (`mdpi`, `hdpi`, `xhdpi`, `xxhdpi`, `xxxhdpi`).
3. Interactive Controls Card (Dimension slider $10 \sim 300$, Density scale factor selector $1.0x \sim 4.0x$, Component type switcher: Box, Button, Typography, Card).
4. Formula Breakdown Card (Displays $PX = DP \times DPR$ and $DP = PX / DPR$).
5. Dual Simulated Device Frame Preview:
   - **Left Canvas (PX Mode)**: Shows what happens when specs use fixed physical pixels ($logical\_size = target\_px / DPR$).
   - **Right Canvas (DP Mode)**: Shows proper DP behavior ($logical\_size = target\_dp$).

- [ ] **Step 2: Commit**

```bash
git add lib/screens/px_vs_dp_screen.dart
git commit -m "feat: create PxVsDpScreen interactive visual demo screen"
```

---

### Task 2: Register `PxVsDpScreen` in Navigation Drawer

**Files:**
- Modify: `lib/screens/home_screen.dart`

**Interfaces:**
- Consumes: `PxVsDpScreen` from `lib/screens/px_vs_dp_screen.dart`.
- Produces: Navigation drawer destination index 9.

- [ ] **Step 1: Update `home_screen.dart`**

Import `px_vs_dp_screen.dart`, append `const PxVsDpScreen()` to `_screens`, and add `NavigationDrawerDestination` labeled `PX vs DP Visual Demo` with `Icons.aspect_ratio`.

- [ ] **Step 2: Run `flutter analyze` or tests**

Verify zero syntax or lint errors.

- [ ] **Step 3: Commit**

```bash
git add lib/screens/home_screen.dart
git commit -m "feat: add PX vs DP Visual Demo destination to home screen drawer"
```

---

### Task 3: Add Unit & Widget Integration Tests

**Files:**
- Create: `test/px_vs_dp_screen_test.dart`

**Interfaces:**
- Consumes: `PxVsDpScreen`

- [ ] **Step 1: Write widget test for `PxVsDpScreen`**

Verify header elements, density options, interactive controls, and visual frame previews load and respond to user interactions.

- [ ] **Step 2: Run `flutter test test/px_vs_dp_screen_test.dart`**

Ensure test passes.

- [ ] **Step 3: Commit**

```bash
git add test/px_vs_dp_screen_test.dart
git commit -m "test: add widget unit tests for PxVsDpScreen"
```
