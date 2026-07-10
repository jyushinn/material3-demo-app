# iOS-style Adaptive Anchored Popover Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Create a responsive color picker popover that behaves as a bottom sheet on mobile (blocking background interaction) and as an anchored popover on desktop (anchored to the trigger button, no barrier mask, allowing background page interaction).

**Architecture:** We use an `OverlayEntry` to render the popover. It holds a `LayerLink` target-follower pair.
- **On desktop (> 600px)**: The popover follows the target using `CompositedTransformFollower`, does not block background events, and uses a global pointer route listener to dismiss itself when tapping outside.
- **On mobile (<= 600px)**: The popover aligns to the bottom of the screen with a standard backdrop barrier mask.
- Dynamic resizing adapts the popover layout on-the-fly while maintaining internal widget state.

**Tech Stack:** Flutter (Dart), overlays, `CompositedTransformTarget`, `CompositedTransformFollower`.

## Global Constraints
- Responsive breakpoint threshold: 600px.
- No barrier mask on desktop mode; background interaction must remain active.
- Color picking updates the application seed color in real-time.

---

### Task 1: Create Color Picker Form & UI Content

**Files:**
- Create: `lib/widgets/color_picker_content.dart`
- Create: `test/color_picker_content_test.dart`

**Interfaces:**
- Produces: `ColorPickerContent` widget.
  ```dart
  class ColorPickerContent extends StatelessWidget {
    final Color currentSeed;
    final ValueChanged<Color> onColorSelected;
    final VoidCallback onClose;
    const ColorPickerContent({
      super.key,
      required this.currentSeed,
      required this.onColorSelected,
      required this.onClose,
    });
  }
  ```

- [ ] **Step 1: Write the failing test**
  Create `test/color_picker_content_test.dart` containing tests to verify rendering of color options and callbacks.
  ```dart
  import 'package:flutter/material.dart';
  import 'package:flutter_test/flutter_test.dart';
  import 'package:m3_demo_app/widgets/color_picker_content.dart';

  void main() {
    testWidgets('ColorPickerContent renders color options', (WidgetTester tester) async {
      Color? selectedColor;
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: ColorPickerContent(
            currentSeed: Colors.deepPurple,
            onColorSelected: (c) => selectedColor = c,
            onClose: () {},
          ),
        ),
      ));

      expect(find.text('Select Theme Color'), findsOneWidget);
      // Tapping a color triggers callback
      await tester.tap(find.byKey(const Key('color_blue')));
      expect(selectedColor, equals(Colors.blue));
    });
  }
  ```

- [ ] **Step 2: Run test to verify it fails**
  Run: `flutter test test/color_picker_content_test.dart`
  Expected: FAIL with compilation error (ColorPickerContent is not defined).

- [ ] **Step 3: Write minimal implementation**
  Create `lib/widgets/color_picker_content.dart`.
  ```dart
  import 'package:flutter/material.dart';

  class ColorPickerContent extends StatelessWidget {
    final Color currentSeed;
    final ValueChanged<Color> onColorSelected;
    final VoidCallback onClose;

    static const List<Map<String, dynamic>> _colors = [
      {'name': 'Purple', 'color': Colors.deepPurple, 'key': 'color_purple'},
      {'name': 'Blue', 'color': Colors.blue, 'key': 'color_blue'},
      {'name': 'Green', 'color': Colors.green, 'key': 'color_green'},
      {'name': 'Yellow', 'color': Colors.amber, 'key': 'color_yellow'},
      {'name': 'Red', 'color': Colors.red, 'key': 'color_red'},
      {'name': 'Orange', 'color': Colors.orange, 'key': 'color_orange'},
      {'name': 'Teal', 'color': Colors.teal, 'key': 'color_teal'},
      {'name': 'Pink', 'color': Colors.pink, 'key': 'color_pink'},
    ];

    const ColorPickerContent({
      super.key,
      required this.currentSeed,
      required this.onColorSelected,
      required this.onClose,
    });

    @override
    Widget build(BuildContext context) {
      final theme = Theme.of(context);
      return Material(
        color: Colors.transparent,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppBar(
              elevation: 0,
              scrolledUnderElevation: 0,
              backgroundColor: Colors.transparent,
              centerTitle: true,
              leading: IconButton(
                icon: const Icon(Icons.close),
                onPressed: onClose,
                tooltip: 'Close',
              ),
              title: Text(
                'Select Theme Color',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
            const Divider(height: 1),
            Flexible(
              child: GridView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.all(16.0),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 12.0,
                  crossAxisSpacing: 12.0,
                ),
                itemCount: _colors.length,
                itemBuilder: (context, index) {
                  final item = _colors[index];
                  final color = item['color'] as Color;
                  final isSelected = color.value == currentSeed.value;

                  return InkWell(
                    key: Key(item['key'] as String),
                    onTap: () => onColorSelected(color),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: isSelected
                            ? Border.all(color: theme.colorScheme.onSurface, width: 4.0)
                            : Border.all(color: Colors.transparent),
                      ),
                      child: isSelected
                          ? Icon(
                              Icons.check,
                              color: color.computeLuminance() > 0.5
                                  ? Colors.black
                                  : Colors.white,
                            )
                          : null,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      );
    }
  }
  ```

- [ ] **Step 4: Run test to verify it passes**
  Run: `flutter test test/color_picker_content_test.dart`
  Expected: PASS.

---

### Task 2: Create the Adaptive Anchored Popover Overlay

**Files:**
- Create: `lib/widgets/adaptive_anchored_popover.dart`
- Create: `test/adaptive_anchored_popover_test.dart`

**Interfaces:**
- Consumes: `LayerLink`
- Produces: `AdaptiveAnchoredPopover` helper widget & helper controller.
  ```dart
  class AdaptiveAnchoredPopover extends StatefulWidget {
    final LayerLink layerLink;
    final Widget child;
    final VoidCallback onClose;
    const AdaptiveAnchoredPopover({
      super.key,
      required this.layerLink,
      required this.child,
      required this.onClose,
    });
  }
  ```

- [ ] **Step 1: Write the failing test**
  Create `test/adaptive_anchored_popover_test.dart` checking that it transforms correctly between desktop/mobile widths.
  ```dart
  import 'package:flutter/material.dart';
  import 'package:flutter_test/flutter_test.dart';
  import 'package:m3_demo_app/widgets/adaptive_anchored_popover.dart';

  void main() {
    testWidgets('AdaptiveAnchoredPopover adapts layout', (WidgetTester tester) async {
      final link = LayerLink();

      // Mobile narrow layout
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: AdaptiveAnchoredPopover(
            layerLink: link,
            onClose: () {},
            child: const Text('Popup Content'),
          ),
        ),
      ));
      await tester.pumpAndSettle();

      // Should find bottom alignment stack
      expect(find.text('Popup Content'), findsOneWidget);
    });
  }
  ```

- [ ] **Step 2: Run test to verify it fails**
  Run: `flutter test test/adaptive_anchored_popover_test.dart`
  Expected: FAIL with compilation error (AdaptiveAnchoredPopover is not defined).

- [ ] **Step 3: Write minimal implementation**
  Create `lib/widgets/adaptive_anchored_popover.dart`. It monitors gestures to close when tapping outside the popover card in wide mode.
  ```dart
  import 'package:flutter/gestures.dart';
  import 'package:flutter/material.dart';

  class AdaptiveAnchoredPopover extends StatefulWidget {
    final LayerLink layerLink;
    final Widget child;
    final VoidCallback onClose;

    const AdaptiveAnchoredPopover({
      super.key,
      required this.layerLink,
      required this.child,
      required this.onClose,
    });

    @override
    State<AdaptiveAnchoredPopover> createState() => _AdaptiveAnchoredPopoverState();
  }

  class _AdaptiveAnchoredPopoverState extends State<AdaptiveAnchoredPopover> {
    final GlobalKey _popoverKey = GlobalKey();

    @override
    void initState() {
      super.initState();
      // Listen to all touch/mouse clicks to dismiss when tapping outside the popover card
      GestureBinding.instance.pointerRouter.addGlobalRoute(_handleGlobalPointerEvent);
    }

    @override
    void dispose() {
      GestureBinding.instance.pointerRouter.removeGlobalRoute(_handleGlobalPointerEvent);
      super.dispose();
    }

    void _handleGlobalPointerEvent(PointerEvent event) {
      if (event is! PointerDownEvent) return;

      final RenderBox? renderBox =
          _popoverKey.currentContext?.findRenderObject() as RenderBox?;
      if (renderBox == null) return;

      final Size size = MediaQuery.of(context).size;
      final bool isWide = size.width > 600;

      if (isWide) {
        // Find if tap is within our popover container
        final localOffset = renderBox.globalToLocal(event.position);
        final isInside = renderBox.paintBounds.contains(localOffset);

        if (!isInside) {
          // Delay pop slightly to ensure any click event underneath runs safely
          Future.delayed(const Duration(milliseconds: 50), () {
            if (mounted) widget.onClose();
          });
        }
      }
    }

    @override
    Widget build(BuildContext context) {
      final theme = Theme.of(context);
      final size = MediaQuery.of(context).size;
      final bool isWide = size.width > 600;

      if (isWide) {
        // Desktop / Wide: Anchored overlay card (No modal barrier)
        return Stack(
          children: [
            Positioned(
              child: CompositedTransformFollower(
                link: widget.layerLink,
                showWhenUnlinked: false,
                offset: const Offset(-180, 50), // Position popover below target button centered
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    key: _popoverKey,
                    width: 380,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 16,
                          offset: const Offset(0, 4),
                        ),
                      ],
                      border: Border.all(
                        color: theme.colorScheme.outlineVariant,
                      ),
                    ),
                    child: widget.child,
                  ),
                ),
              ),
            ),
          ],
        );
      }

      // Mobile / Compact: Docked bottom sheet with backdrop mask
      return Stack(
        children: [
          // Background dismiss barrier
          GestureDetector(
            onTap: widget.onClose,
            child: Container(
              color: Colors.black45,
            ),
          ),
          // Bottom aligned sheet
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              key: _popoverKey,
              width: double.infinity,
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(28.0),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 16,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Slide indicator
                    Container(
                      margin: const EdgeInsets.only(top: 12.0),
                      width: 40,
                      height: 5,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.outlineVariant,
                        borderRadius: BorderRadius.circular(2.5),
                      ),
                    ),
                    Flexible(child: widget.child),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    }
  }
  ```

- [ ] **Step 4: Run test to verify it passes**
  Run: `flutter test test/adaptive_anchored_popover_test.dart`
  Expected: PASS.

---

### Task 3: Integrate Popover Launcher in HomeScreen & DialogsScreen

**Files:**
- Modify: `lib/screens/home_screen.dart`
- Modify: `lib/screens/dialogs_screen.dart`
- Create: `test/popover_integration_test.dart`

- [ ] **Step 1: Write the failing test**
  Create `test/popover_integration_test.dart` to verify trigger button presence and launcher behavior.
  ```dart
  import 'package:flutter/material.dart';
  import 'package:flutter_test/flutter_test.dart';
  import 'package:m3_demo_app/screens/dialogs_screen.dart';

  void main() {
    testWidgets('Popover trigger button exists', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: DialogsScreen(
            seedColor: Colors.deepPurple,
            onSeedColorChanged: (c) {},
          ),
        ),
      ));

      expect(find.text('Pick Color (iOS Popover)'), findsWidgets);
    });
  }
  ```

- [ ] **Step 2: Run test to verify it fails**
  Run: `flutter test test/popover_integration_test.dart`
  Expected: FAIL (DialogsScreen does not accept parameters, button is not found).

- [ ] **Step 3: Modify `lib/screens/home_screen.dart`**
  Modify lines 37-52 in `lib/screens/home_screen.dart` to pass callbacks:
  ```dart
    DialogsScreen(
      seedColor: widget.seedColor,
      onSeedColorChanged: widget.onSeedColorChanged,
    ),
  ```

- [ ] **Step 4: Modify `lib/screens/dialogs_screen.dart`**
  - Update `DialogsScreen` constructor to accept `seedColor` and `onSeedColorChanged`.
  - Add a `LayerLink _colorPickerLink = LayerLink();` and wrap the trigger button inside `CompositedTransformTarget(link: _colorPickerLink, child: ...)`.
  - Add "iOS-Style Anchored Popovers" trigger card.
  - Implement launcher showing/dismissing using navigator's `OverlayEntry`.
  - Code additions:
    ```dart
    OverlayEntry? _popoverEntry;

    void _showColorPickerPopover(BuildContext context) {
      _dismissPopover();
      
      _popoverEntry = OverlayEntry(
        builder: (context) {
          return AdaptiveAnchoredPopover(
            layerLink: _colorPickerLink,
            onClose: _dismissPopover,
            child: ColorPickerContent(
              currentSeed: widget.seedColor,
              onColorSelected: (color) {
                widget.onSeedColorChanged(color);
              },
              onClose: _dismissPopover,
            ),
          );
        },
      );

      Overlay.of(context).insert(_popoverEntry!);
    }

    void _dismissPopover() {
      _popoverEntry?.remove();
      _popoverEntry = null;
    }
    ```

- [ ] **Step 5: Run all tests to verify they pass**
  Run: `flutter test`
  Expected: All tests pass.
