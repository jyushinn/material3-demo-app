# Material 3 List Grouping & MD3 Control Placement Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:**
1. Document and implement grouped (Contained list in Cards) and ungrouped (Divided list) layouts using official Material 3 guidelines.
2. Position list choice and action controls exactly as specified by Material 3:
   - **Single-choice (Radio):** Leading (head) edge.
   - **Multi-choice (Checkbox):** Leading (head) edge.
   - **Draggable (Reorder Handle):** Trailing (tail) edge.
3. Replace the placeholder lists inside `dialogs_screen.dart` with a highly interactive stateful widget supporting Checkboxes, Radio buttons, and a fully functional `ReorderableListView` dragging demo.

---

### Task 1: Refactor `_RepeatingListContent` inside `lib/screens/dialogs_screen.dart`

**Files:**
- Modify: `lib/screens/dialogs_screen.dart`

- [ ] **Step 1: Change `_RepeatingListContent` to a `StatefulWidget`**
  - Add state variables:
    - `int _selectedRadio = 1;` (for single-choice radio list items)
    - `Set<int> _checkedItems = {0, 2};` (for multi-choice check items)
    - `List<String> _draggableItems = ['Item A', 'Item B', 'Item C', 'Item D', 'Item E'];` (for Reorderable List)

- [ ] **Step 2: Build Grouped Contained List Section**
  - Use a `Card` wrapper to represent an M3 Contained List (grouped).
  - Inside the card:
    - A multi-choice `ListTile` with a `Checkbox` placed at the **leading** (head) edge.
    - A single-choice `ListTile` with a `Radio` placed at the **leading** (head) edge.
    - A draggable-style `ListTile` with drag handle (Icons.drag_handle) placed at the **trailing** (tail) edge.

- [ ] **Step 3: Build Ungrouped Divided List Section**
  - Render list items separated by thin M3 `Divider` widgets (uncontained group).
  - Position selection controls at the **leading** edge, and drag handles at the **trailing** edge.

- [ ] **Step 4: Build a Fully Functional `ReorderableListView` Section**
  - Use `ReorderableListView.builder` inside the tab/list view.
  - Disable default reorder handle (`buildDefaultDragHandles: false`) and provide a custom drag handle styled using `ReorderableDragStartListener` with `Icons.drag_handle` at the **trailing** (tail) edge of each item.
  - Implement `onReorder` callback to update `_draggableItems` list order smoothly.

---

### Task 2: Validate Integration and Run Tests

**Files:**
- Run: `flutter test`

- [ ] **Step 1: Check UI compilation & run test suites**
  - Verify all existing widget and integration tests pass.
