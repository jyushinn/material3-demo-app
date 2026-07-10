# Material 3 Expressive Lists & Selection Standards Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:**
1. Document the official MD3 guidelines on single-choice controls (Radio vs. Checkmark, Leading vs. Trailing).
2. Refactor `DisplaysScreen` to implement the **M3 Expressive "Segmented Gaps & Filled List Items"** pattern shown in the user's uploaded screenshot.

---

### Task 1: Refactor `DisplaysScreen` to use M3 Expressive List Layout

**Files:**
- Modify: `lib/screens/displays_screen.dart`

- [ ] **Step 1: Replace unified solid Card with individual Segmented Card Items**
  Inside the "Grouped Contained List" section of `DisplaysScreen`:
  - Separate each `ListTile` into its own filled M3 card-container.
  - Background color: `Theme.of(context).colorScheme.surfaceContainer` (or `surfaceContainerLow`).
  - Shape: Rounded corners with `BorderRadius.circular(16.0)`.
  - Margin/Gap: Place a `const SizedBox(height: 8.0)` vertical gap between the list items.
  - Remove thin line dividers between items.

- [ ] **Step 2: Add Switch for Control Placement (Leading vs. Trailing)**
  To directly address the user's question, add a dynamic configuration switch or config parameter to let them preview both leading and trailing selection layouts.
  - Default: `ListTileControlAffinity.leading` (standard MD3 radio/check).
  - Toggle Option: `ListTileControlAffinity.trailing` (trailing option toggles).

---

### Task 2: Validate Integration and Run Tests

- [ ] **Step 1: Verify layout renders and tests pass**
  Run `flutter test`.
