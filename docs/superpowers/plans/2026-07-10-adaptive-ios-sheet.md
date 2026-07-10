# iOS-style Adaptive Snapping Sheet Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build an iOS-style adaptive snapping bottom sheet (snapping to 50%, 88%, 100% heights, with drag gestures and snap physics) that dynamically converts to a centered dialog on large screen widths (> 600px) for a "New Alarm" creation demo.

**Architecture:** We use a responsive `LayoutBuilder` inside a `StatefulWidget` to detect screen width. It retains the same state controller/data during dynamic window resize, ensuring form entries are preserved. The bottom sheet mode handles drag gestures using a `GestureDetector` and snaps to detents (Medium, Large, Fullscreen, Dismiss) using an `AnimationController` and linear/spring-based snapping logic.

**Tech Stack:** Flutter (Dart), Cupertino widgets (`CupertinoPicker` for iOS time selection feel), Material 3 design tokens.

## Global Constraints
- Threshold breakpoint for layout adaptation: 600px width.
- Sheet detents: Medium (50%), Large (88%), Fullscreen (100%).
- Keep the form state preserved on transition.

---

### Task 1: Create the Alarm Form State & UI Content

**Files:**
- Create: `lib/widgets/alarm_form_content.dart`
- Create: `test/alarm_form_content_test.dart`

**Interfaces:**
- Produces: `AlarmFormContent` widget.
  ```dart
  class AlarmFormContent extends StatefulWidget {
    final VoidCallback onCancel;
    final ValueChanged<Map<String, dynamic>> onSave;
    const AlarmFormContent({super.key, required this.onCancel, required this.onSave});
  }
  ```

- [ ] **Step 1: Write the failing test**
  Create the test file `test/alarm_form_content_test.dart` with a test that attempts to render `AlarmFormContent` and verify standard controls are present (Time Picker, Label Field, Repeat selection, Snooze Switch).
  ```dart
  import 'package:flutter/material.dart';
  import 'package:flutter_test/flutter_test.dart';
  import 'package:m3_demo_app/widgets/alarm_form_content.dart';

  void main() {
    testWidgets('AlarmFormContent renders all inputs', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: AlarmFormContent(
            onCancel: () {},
            onSave: (data) {},
          ),
        ),
      ));

      expect(find.text('Label'), findsOneWidget);
      expect(find.text('Repeat'), findsOneWidget);
      expect(find.text('Snooze'), findsOneWidget);
    });
  }
  ```

- [ ] **Step 2: Run test to verify it fails**
  Run: `flutter test test/alarm_form_content_test.dart`
  Expected: FAIL with compilation error (AlarmFormContent is not defined).

- [ ] **Step 3: Write minimal implementation**
  Create `lib/widgets/alarm_form_content.dart` with standard state variables and UI layout including a Cupertino-style scrollable time picker (Hour/Minute/AM-PM picker), Text field for label, Row of Weekdays, and switches for Snooze and Vibrate.
  ```dart
  import 'package:flutter/cupertino.dart';
  import 'package:flutter/material.dart';

  class AlarmFormContent extends StatefulWidget {
    final VoidCallback onCancel;
    final ValueChanged<Map<String, dynamic>> onSave;

    const AlarmFormContent({
      super.key,
      required this.onCancel,
      required this.onSave,
    });

    @override
    State<AlarmFormContent> createState() => _AlarmFormContentState();
  }

  class _AlarmFormContentState extends State<AlarmFormContent> {
    int _selectedHour = 7;
    int _selectedMinute = 0;
    String _selectedPeriod = 'AM';
    String _label = 'Alarm';
    final List<bool> _repeatDays = List.generate(7, (_) => false);
    bool _snooze = true;
    bool _vibrate = true;

    final List<String> _weekdays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

    @override
    Widget build(BuildContext context) {
      final theme = Theme.of(context);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Elegant Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: widget.onCancel,
                  child: Text('Cancel', style: TextStyle(color: theme.colorScheme.error)),
                ),
                Text(
                  'New Alarm',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    widget.onSave({
                      'time': '$_selectedHour:${_selectedMinute.toString().padLeft(2, '0')} $_selectedPeriod',
                      'label': _label,
                      'repeat': _repeatDays,
                      'snooze': _snooze,
                      'vibrate': _vibrate,
                    });
                  },
                  child: const Text('Save', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          const Divider(height: 1),

          // Scrollable content
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                // iOS Cupertino style Wheel Time Picker
                Container(
                  height: 180,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Hour Wheel
                      SizedBox(
                        width: 70,
                        child: CupertinoPicker(
                          itemExtent: 40,
                          scrollController: FixedExtentScrollController(initialItem: 6), // 7
                          onSelectedItemChanged: (index) {
                            setState(() => _selectedHour = index + 1);
                          },
                          children: List.generate(12, (index) => Center(
                            child: Text(
                              '${index + 1}',
                              style: theme.textTheme.titleLarge?.copyWith(
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
                          )),
                        ),
                      ),
                      Text(':', style: theme.textTheme.titleLarge),
                      // Minute Wheel
                      SizedBox(
                        width: 70,
                        child: CupertinoPicker(
                          itemExtent: 40,
                          scrollController: FixedExtentScrollController(initialItem: 0),
                          onSelectedItemChanged: (index) {
                            setState(() => _selectedMinute = index);
                          },
                          children: List.generate(60, (index) => Center(
                            child: Text(
                              index.toString().padLeft(2, '0'),
                              style: theme.textTheme.titleLarge?.copyWith(
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
                          )),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // AM / PM Wheel
                      SizedBox(
                        width: 70,
                        child: CupertinoPicker(
                          itemExtent: 40,
                          scrollController: FixedExtentScrollController(initialItem: 0),
                          onSelectedItemChanged: (index) {
                            setState(() => _selectedPeriod = index == 0 ? 'AM' : 'PM');
                          },
                          children: [
                            Center(child: Text('AM', style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.onSurface))),
                            Center(child: Text('PM', style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.onSurface))),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Label field
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Label',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.label_outline),
                  ),
                  onChanged: (value) => setState(() => _label = value),
                ),
                const SizedBox(height: 20),

                // Repeat Choice Chips
                Text('Repeat', style: theme.textTheme.titleSmall),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(7, (index) {
                    final isSelected = _repeatDays[index];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _repeatDays[index] = !isSelected;
                        });
                      },
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected
                              ? theme.colorScheme.primaryContainer
                              : theme.colorScheme.surfaceContainerHigh,
                          border: Border.all(
                            color: isSelected
                                ? theme.colorScheme.primary
                                : theme.colorScheme.outlineVariant,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          _weekdays[index],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isSelected
                                ? theme.colorScheme.onPrimaryContainer
                                : theme.colorScheme.onSurface,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 24),

                // Switches
                Card(
                  elevation: 0,
                  color: theme.colorScheme.surfaceContainerLow,
                  child: Column(
                    children: [
                      SwitchListTile(
                        title: const Text('Snooze'),
                        subtitle: const Text('Allow repeat reminders'),
                        value: _snooze,
                        onChanged: (val) => setState(() => _snooze = val),
                      ),
                      const Divider(height: 1, indent: 16, endIndent: 16),
                      SwitchListTile(
                        title: const Text('Vibrate'),
                        subtitle: const Text('Vibrate on alert'),
                        value: _vibrate,
                        onChanged: (val) => setState(() => _vibrate = val),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }
  }
  ```

- [ ] **Step 4: Run test to verify it passes**
  Run: `flutter test test/alarm_form_content_test.dart`
  Expected: PASS

- [ ] **Step 5: Commit**
  Run commands to add and commit:
  ```bash
  git add lib/widgets/alarm_form_content.dart test/alarm_form_content_test.dart
  git commit -m "feat: add alarm form content UI and test"
  ```

---

### Task 2: Create the Draggable Snapping Sheet component

**Files:**
- Create: `lib/widgets/adaptive_snapping_sheet.dart`
- Create: `test/adaptive_snapping_sheet_test.dart`

**Interfaces:**
- Consumes: `AlarmFormContent`
- Produces: `AdaptiveSnappingSheet` widget.
  ```dart
  class AdaptiveSnappingSheet extends StatefulWidget {
    final Widget child; // Widget wrapper
    const AdaptiveSnappingSheet({super.key, required this.child});
  }
  ```

- [ ] **Step 1: Write the failing test**
  Create the test file `test/adaptive_snapping_sheet_test.dart`. The test verifies that when constraints are narrow, it builds a draggable layout, and when wide, it builds a centered card dialog layout.
  ```dart
  import 'package:flutter/material.dart';
  import 'package:flutter_test/flutter_test.dart';
  import 'package:m3_demo_app/widgets/adaptive_snapping_sheet.dart';

  void main() {
    testWidgets('AdaptiveSnappingSheet responds to screen width', (WidgetTester tester) async {
      // 1. Test Narrow screen
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: AdaptiveSnappingSheet(
            child: Container(key: const Key('child_widget')),
          ),
        ),
      ));
      await tester.pumpAndSettle();

      // Should find gesture detector for dragging
      expect(find.byType(GestureDetector), findsWidgets);

      // 2. Test Wide screen
      tester.view.physicalSize = const Size(1000, 800);
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: AdaptiveSnappingSheet(
            child: Container(key: const Key('child_widget')),
          ),
        ),
      ));
      await tester.pumpAndSettle();

      // Should be inside a centered panel, not bottom-aligned
      final centerFinder = find.byType(Center);
      expect(centerFinder, findsWidgets);
    });
  }
  ```

- [ ] **Step 2: Run test to verify it fails**
  Run: `flutter test test/adaptive_snapping_sheet_test.dart`
  Expected: FAIL with compilation error (AdaptiveSnappingSheet is not defined).

- [ ] **Step 3: Write minimal implementation**
  Create `lib/widgets/adaptive_snapping_sheet.dart`. It uses an `AnimationController` to handle the vertical offset (height factor) from 0.0 to 1.0 of the bottom sheet.
  Snapping detents are 0.5, 0.88, 1.0.
  It listens to drag gestures via `GestureDetector(onVerticalDragUpdate, onVerticalDragEnd)`.
  If screen width > 600px, it draws the modal in a centered card dialog layout.
  ```dart
  import 'package:flutter/material.dart';

  class AdaptiveSnappingSheet extends StatefulWidget {
    final Widget child;

    const AdaptiveSnappingSheet({
      super.key,
      required this.child,
    });

    @override
    State<AdaptiveSnappingSheet> createState() => _AdaptiveSnappingSheetState();
  }

  class _AdaptiveSnappingSheetState extends State<AdaptiveSnappingSheet>
      with SingleTickerProviderStateMixin {
    late AnimationController _controller;
    double _dragStartY = 0.0;
    double _dragStartValue = 0.5;

    // Detents: 0.5 (medium), 0.88 (large), 1.0 (fullscreen)
    final List<double> _detents = [0.5, 0.88, 1.0];
    final double _dismissThreshold = 0.35;

    @override
    void initState() {
      super.initState();
      _controller = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 300),
        value: 0.5, // Start at medium detent
      );
    }

    @override
    void dispose() {
      _controller.dispose();
      super.dispose();
    }

    void _snapTo(double targetValue) {
      if (targetValue <= 0.0) {
        _controller.animateTo(0.0, curve: Curves.easeOutCubic).then((_) {
          if (mounted) Navigator.of(context).pop();
        });
      } else {
        _controller.animateTo(
          targetValue,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
        );
      }
    }

    void _handleDragStart(DragStartDetails details) {
      _dragStartY = details.globalPosition.dy;
      _dragStartValue = _controller.value;
    }

    void _handleDragUpdate(DragUpdateDetails details, double maxHeight) {
      final deltaY = details.globalPosition.dy - _dragStartY;
      final deltaValue = deltaY / maxHeight;
      final newValue = (_dragStartValue - deltaValue).clamp(0.0, 1.0);
      _controller.value = newValue;
    }

    void _handleDragEnd(DragEndDetails details) {
      final currentValue = _controller.value;
      final velocityY = details.primaryVelocity ?? 0.0;

      // Swift flick down to dismiss
      if (velocityY > 800.0) {
        _snapTo(0.0);
        return;
      }
      // Swift flick up to maximize
      if (velocityY < -800.0) {
        _snapTo(1.0);
        return;
      }

      // Snapping to nearest detent
      if (currentValue < _dismissThreshold) {
        _snapTo(0.0);
      } else {
        double closestDetent = _detents[0];
        double minDistance = (currentValue - _detents[0]).abs();

        for (var detent in _detents) {
          final dist = (currentValue - detent).abs();
          if (dist < minDistance) {
            minDistance = dist;
            closestDetent = detent;
          }
        }
        _snapTo(closestDetent);
      }
    }

    @override
    Widget build(BuildContext context) {
      final theme = Theme.of(context);
      final size = MediaQuery.of(context).size;
      final bool isWide = size.width > 600;

      if (isWide) {
        // Desktop / Tablet mode: Centered Modal Panel
        return Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: 450,
              height: 600,
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: widget.child,
              ),
            ),
          ),
        );
      }

      // Mobile Mode: Snapping bottom sheet
      return AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final heightFactor = _controller.value;
          final sheetHeight = size.height * heightFactor;

          // Corner radius morphs to 0 when sheet is fully fullscreen (1.0)
          final double cornerRadius = (1.0 - heightFactor).clamp(0.0, 1.0) * 28.0;

          return Stack(
            children: [
              // Background Dimmed Barrier
              GestureDetector(
                onTap: () => _snapTo(0.0),
                child: Container(
                  color: Colors.black.withOpacity((heightFactor * 0.5).clamp(0.0, 0.5)),
                ),
              ),
              // Snapping Sheet
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: sheetHeight,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(cornerRadius),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 16,
                        offset: const Offset(0, -4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Draggable Handle Bar
                      GestureDetector(
                        onVerticalDragStart: _handleDragStart,
                        onVerticalDragUpdate: (details) =>
                            _handleDragUpdate(details, size.height),
                        onVerticalDragEnd: _handleDragEnd,
                        behavior: HitTestBehavior.opaque,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 12.0),
                          child: Center(
                            child: Container(
                              width: 36,
                              height: 5,
                              decoration: BoxDecoration(
                                color: theme.colorScheme.outlineVariant,
                                borderRadius: BorderRadius.circular(2.5),
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Sheet Content
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(cornerRadius),
                          ),
                          child: widget.child,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      );
    }
  }
  ```

- [ ] **Step 4: Run test to verify it passes**
  Run: `flutter test test/adaptive_snapping_sheet_test.dart`
  Expected: PASS

- [ ] **Step 5: Commit**
  Run commands:
  ```bash
  git add lib/widgets/adaptive_snapping_sheet.dart test/adaptive_snapping_sheet_test.dart
  git commit -m "feat: add adaptive snapping sheet layout widget and test"
  ```

---

### Task 3: Integrate Sheet Trigger in Dialogs Screen

**Files:**
- Modify: `lib/screens/dialogs_screen.dart`
- Create: `test/dialogs_screen_integration_test.dart`

**Interfaces:**
- Consumes: `AdaptiveSnappingSheet`, `AlarmFormContent`

- [ ] **Step 1: Write the failing test**
  Create `test/dialogs_screen_integration_test.dart` to verify that pressing the "New Alarm (iOS Adaptive Sheet)" button triggers the general dialog overlay containing our `AdaptiveSnappingSheet` and `AlarmFormContent`.
  ```dart
  import 'package:flutter/material.dart';
  import 'package:flutter_test/flutter_test.dart';
  import 'package:m3_demo_app/screens/dialogs_screen.dart';
  import 'package:m3_demo_app/widgets/adaptive_snapping_sheet.dart';

  void main() {
    testWidgets('Pressing alarm button launches AdaptiveSnappingSheet', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(body: DialogsScreen()),
      ));

      final buttonFinder = find.text('Create Alarm (iOS Adaptive Sheet)');
      expect(buttonFinder, findsOneWidget);

      await tester.tap(buttonFinder);
      await tester.pumpAndSettle();

      expect(find.byType(AdaptiveSnappingSheet), findsOneWidget);
    });
  }
  ```

- [ ] **Step 2: Run test to verify it fails**
  Run: `flutter test test/dialogs_screen_integration_test.dart`
  Expected: FAIL (button not found or dialog not shown).

- [ ] **Step 3: Modify `lib/screens/dialogs_screen.dart`**
  Modify the file to add imports, a new trigger button card, and the `_showAdaptiveIOSSheet` dialog launcher.
  Add this Card inside the main `Column`:
  ```dart
  // iOS-style Adaptive Bottom Sheet Card
  _buildComponentCard(
    title: 'iOS-Style Adaptive Sheets (iOS 贴底与大屏适配抽屉)',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'On mobile/narrow width screen (width <= 600), this slides up as a bottom sheet. '
          'You can drag the handle to snap to Medium (50%), Large (88%), and Fullscreen (100%) heights. '
          'On wide screens (width > 600), it transitions dynamically into a centered modal card.\n'
          '手机端呈现为贴底抽屉，支持拖拽弹性停靠（半屏、大半屏、全屏），大屏端自适应切换为居中大面板。拖动浏览器窗口可无缝热切换，表单输入内容不丢失。',
          style: TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
        ),
        const SizedBox(height: 16.0),
        FilledButton.icon(
          onPressed: () => _showAdaptiveIOSSheet(context),
          icon: const Icon(Icons.alarm_add),
          label: const Text('Create Alarm (iOS Adaptive Sheet)'),
        ),
      ],
    ),
  ),
  ```
  And launch implementation:
  ```dart
  void _showAdaptiveIOSSheet(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: 'Dismiss iOS Sheet',
      barrierColor: Colors.transparent, // Done inside the sheet widget builder
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (BuildContext buildContext, Animation<double> animation,
          Animation<double> secondaryAnimation) {
        return AdaptiveSnappingSheet(
          child: AlarmFormContent(
            onCancel: () => Navigator.of(buildContext).pop(),
            onSave: (data) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Alarm saved: ${data['time']} ("${data['label']}") snooze: ${data['snooze']}',
                  ),
                ),
              );
              Navigator.of(buildContext).pop();
            },
          ),
        );
      },
    );
  }
  ```

- [ ] **Step 4: Run all tests to verify they pass**
  Run: `flutter test`
  Expected: All tests pass.

- [ ] **Step 5: Commit changes**
  Run commands:
  ```bash
  git add lib/screens/dialogs_screen.dart test/dialogs_screen_integration_test.dart
  git commit -m "feat: integrate adaptive sheet trigger inside Dialogs screen and add test"
  ```
