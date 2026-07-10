# Unified Adaptive Panel Solution Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Unify the iOS bottom sheet, centered desktop dialog, and anchored popover into a single reusable widget component (`AdaptivePanel`). The client will invoke a single launcher method (`showAdaptivePanel`) with options to customize the wide screen presentation (centered dialog vs. anchored popover), detents, dragging support, popover dimensions, and placement (dynamically showing above or below based on viewport bounds), with unified transition animations.

**Architecture:**
- **Placement Detection**: Estimates popover dimensions and uses target global coordinates to determine whether to render above or below the anchor widget to prevent rendering off-screen.
- **Unified Animations**: Implements an `AnimationController` for entering and exiting transitions (scale/fade on popovers, scale/fade on dialogs, slide-up/dimming on bottom sheets).
- **Single Component**: `AdaptivePanel` implements:
  - Narrow layout: bottom sheet (gestures, snaps, corner radius morphing, dim barrier).
  - Wide layout (Centered): centered scale-transition card with background dimmed barrier.
  - Wide layout (Anchored): follow-pointer scale-transition card anchored to `LayerLink` with no barrier mask and global click-outside router dismissal.

**Tech Stack:** Flutter, overlays, `CompositedTransformFollower`, `LayerLink`.

---

### Task 1: Implement the Unified `AdaptivePanel` Widget & Launcher

**Files:**
- Create: `lib/widgets/adaptive_panel.dart`
- Create: `test/adaptive_panel_test.dart`

**Interfaces:**
- Produces: `AdaptivePanel` and `showAdaptivePanel` static launcher.
  ```dart
  enum DesktopLayout { centeredDialog, anchoredPopover }

  class AdaptivePanel extends StatefulWidget {
    final Widget child;
    final List<double> detents;
    final bool isDraggable;
    final DesktopLayout desktopLayout;
    final LayerLink? layerLink;
    final Offset? anchorPosition;
    final Size? anchorSize;
    final double popoverHeight;
    final VoidCallback onClose;
    final AnimationController animationController;
    
    // ... constructor ...
  }
  ```

- [ ] **Step 1: Write the failing test**
  Create `test/adaptive_panel_test.dart` verifying the initialization and layouts.
  ```dart
  import 'package:flutter/material.dart';
  import 'package:flutter_test/flutter_test.dart';
  import 'package:m3_demo_app/widgets/adaptive_panel.dart';

  void main() {
    testWidgets('AdaptivePanel renders correctly', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) {
              return ElevatedButton(
                onPressed: () {
                  showAdaptivePanel(
                    context: context,
                    child: const Text('Unified Content'),
                    desktopLayout: DesktopLayout.centeredDialog,
                  );
                },
                child: const Text('Open'),
              );
            },
          ),
        ),
      ));

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.text('Unified Content'), findsOneWidget);
    });
  }
  ```

- [ ] **Step 2: Run test to verify it fails**
  Run: `flutter test test/adaptive_panel_test.dart`
  Expected: FAIL with compilation error (AdaptivePanel is not defined).

- [ ] **Step 3: Write minimal implementation**
  Create `lib/widgets/adaptive_panel.dart`. Include:
  - Dynamic orientation check: if Y position + popover height > screen height, offset popover above trigger button.
  - Exiting animation trigger: when closing, reverse animation runs before removing overlay entry.
  - Gesture listener for tapping outside the anchored popover in wide mode.
  - Bottom sheet snapping physics and corner morphing for mobile mode.
  ```dart
  import 'package:flutter/gestures.dart';
  import 'package:flutter/material.dart';

  enum DesktopLayout { centeredDialog, anchoredPopover }

  void showAdaptivePanel({
    required BuildContext context,
    required Widget child,
    List<double> detents = const [0.5, 0.88, 1.0],
    bool isDraggable = true,
    DesktopLayout desktopLayout = DesktopLayout.centeredDialog,
    GlobalKey? anchorKey,
    double popoverHeight = 240.0,
  }) {
    OverlayEntry? overlayEntry;
    late AnimationController animController;

    // Fetch anchor target coordinates if anchored popover layout is chosen
    Offset? anchorPosition;
    Size? anchorSize;
    LayerLink? layerLink;

    if (desktopLayout == DesktopLayout.anchoredPopover && anchorKey != null) {
      final RenderBox? renderBox =
          anchorKey.currentContext?.findRenderObject() as RenderBox?;
      if (renderBox != null) {
        anchorPosition = renderBox.localToGlobal(Offset.zero);
        anchorSize = renderBox.size;
        // Search if target has a CompositedTransformTarget, or we can use our own LayerLink
        // In this case, we rely on the state passing a link or creating one.
        // We will define a LayerLink directly on the trigger button.
      }
    }

    // We fetch the overlay state
    final overlayState = Overlay.of(context);

    // Create animation controller
    final TickerProvider ticker = overlayState;
    animController = AnimationController(
      vsync: ticker,
      duration: const Duration(milliseconds: 300),
    );

    void dismiss() {
      animController.reverse().then((_) {
        overlayEntry?.remove();
        overlayEntry = null;
        animController.dispose();
      });
    }

    overlayEntry = OverlayEntry(
      builder: (context) {
        return AdaptivePanel(
          detents: detents,
          isDraggable: isDraggable,
          desktopLayout: desktopLayout,
          anchorPosition: anchorPosition,
          anchorSize: anchorSize,
          popoverHeight: popoverHeight,
          onClose: dismiss,
          animationController: animController,
          child: child,
        );
      },
    );

    overlayState.insert(overlayEntry!);
    animController.forward();
  }

  class AdaptivePanel extends StatefulWidget {
    final Widget child;
    final List<double> detents;
    final bool isDraggable;
    final DesktopLayout desktopLayout;
    final Offset? anchorPosition;
    final Size? anchorSize;
    final double popoverHeight;
    final VoidCallback onClose;
    final AnimationController animationController;

    const AdaptivePanel({
      super.key,
      required this.child,
      required this.detents,
      required this.isDraggable,
      required this.desktopLayout,
      this.anchorPosition,
      this.anchorSize,
      required this.popoverHeight,
      required this.onClose,
      required this.animationController,
    });

    @override
    State<AdaptivePanel> createState() => _AdaptivePanelState();
  }

  class _AdaptivePanelState extends State<AdaptivePanel> {
    final GlobalKey _cardKey = GlobalKey();
    double _dragStartY = 0.0;
    double _dragStartValue = 0.5;

    @override
    void initState() {
      super.initState();
      GestureBinding.instance.pointerRouter.addGlobalRoute(_handleGlobalPointerEvent);
    }

    @override
    void dispose() {
      GestureBinding.instance.pointerRouter.removeGlobalRoute(_handleGlobalPointerEvent);
      super.dispose();
    }

    void _handleGlobalPointerEvent(PointerEvent event) {
      if (event is! PointerDownEvent) return;
      if (widget.desktopLayout != DesktopLayout.anchoredPopover) return;

      final RenderBox? renderBox =
          _cardKey.currentContext?.findRenderObject() as RenderBox?;
      if (renderBox == null) return;

      final size = MediaQuery.of(context).size;
      final bool isWide = size.width > 600;

      if (isWide) {
        final localOffset = renderBox.globalToLocal(event.position);
        final isInside = renderBox.paintBounds.contains(localOffset);

        if (!isInside) {
          Future.delayed(const Duration(milliseconds: 80), () {
            if (mounted) widget.onClose();
          });
        }
      }
    }

    void _handleDragStart(DragStartDetails details) {
      if (!widget.isDraggable) return;
      _dragStartY = details.globalPosition.dy;
      _dragStartValue = widget.animationController.value;
    }

    void _handleDragUpdate(DragUpdateDetails details, double maxHeight) {
      if (!widget.isDraggable) return;
      final deltaY = details.globalPosition.dy - _dragStartY;
      final deltaValue = deltaY / maxHeight;
      final newValue = (_dragStartValue - deltaValue).clamp(0.0, 1.0);
      widget.animationController.value = newValue;
    }

    void _handleDragEnd(DragEndDetails details) {
      if (!widget.isDraggable) return;
      final currentValue = widget.animationController.value;
      final velocityY = details.primaryVelocity ?? 0.0;

      if (velocityY > 800.0) {
        widget.onClose();
        return;
      }
      if (velocityY < -800.0 && widget.detents.isNotEmpty) {
        widget.animationController.animateTo(widget.detents.last, curve: Curves.easeOutCubic);
        return;
      }

      if (currentValue < 0.35) {
        widget.onClose();
      } else if (widget.detents.isNotEmpty) {
        double closestDetent = widget.detents[0];
        double minDistance = (currentValue - widget.detents[0]).abs();

        for (var detent in widget.detents) {
          final dist = (currentValue - detent).abs();
          if (dist < minDistance) {
            minDistance = dist;
            closestDetent = detent;
          }
        }
        widget.animationController.animateTo(closestDetent, curve: Curves.easeOutCubic);
      }
    }

    @override
    Widget build(BuildContext context) {
      final theme = Theme.of(context);
      final size = MediaQuery.of(context).size;
      final bool isWide = size.width > 600;

      if (isWide) {
        // Desktop layouts
        if (widget.desktopLayout == DesktopLayout.centeredDialog) {
          // 1. Centered Dialog Card Layout
          return AnimatedBuilder(
            animation: widget.animationController,
            builder: (context, child) {
              final opacityVal = widget.animationController.value;
              return Stack(
                children: [
                  GestureDetector(
                    onTap: widget.onClose,
                    child: Container(
                      color: Colors.black.withOpacity((opacityVal * 0.45).clamp(0.0, 0.45)),
                    ),
                  ),
                  Center(
                    child: Material(
                      color: Colors.transparent,
                      child: ScaleTransition(
                        scale: CurvedAnimation(
                          parent: widget.animationController,
                          curve: Curves.easeOutCubic,
                        ),
                        child: Container(
                          key: _cardKey,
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
                    ),
                  ),
                ],
              );
            },
          );
        } else {
          // 2. Anchored Popover Layout (no dimmed backdrop barrier)
          final anchorPos = widget.anchorPosition ?? Offset.zero;
          final anchorS = widget.anchorSize ?? Size.zero;

          // Decide placement: Above or Below trigger button
          final bool showAbove = (anchorPos.dy + anchorS.height + widget.popoverHeight) > size.height;
          
          final double leftPos = (anchorPos.dx + (anchorS.width / 2) - 160).clamp(16.0, size.width - 336.0);
          final double topPos = showAbove
              ? anchorPos.dy - widget.popoverHeight - 8
              : anchorPos.dy + anchorS.height + 8;

          return Stack(
            children: [
              Positioned(
                left: leftPos,
                top: topPos,
                child: Material(
                  color: Colors.transparent,
                  child: ScaleTransition(
                    scale: CurvedAnimation(
                      parent: widget.animationController,
                      curve: Curves.easeOutCubic,
                    ),
                    child: Container(
                      key: _cardKey,
                      width: 320,
                      height: widget.popoverHeight,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.12),
                            blurRadius: 16,
                            offset: const Offset(0, 8),
                          ),
                        ],
                        border: Border.all(
                          color: theme.colorScheme.outlineVariant,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: widget.child,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        }
      }

      // Mobile Bottom Sheet
      return AnimatedBuilder(
        animation: widget.animationController,
        builder: (context, child) {
          final heightFactor = widget.animationController.value;
          final sheetHeight = size.height * heightFactor;

          double cornerRadius = 28.0;
          if (heightFactor > 0.88) {
            final progress = (heightFactor - 0.88) / (1.0 - 0.88);
            cornerRadius = 28.0 * (1.0 - progress.clamp(0.0, 1.0));
          }

          return Stack(
            children: [
              GestureDetector(
                onTap: widget.onClose,
                child: Container(
                  color: Colors.black.withOpacity((heightFactor * 0.45).clamp(0.0, 0.45)),
                ),
              ),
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
                      if (widget.isDraggable)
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
                                width: 40,
                                height: 5,
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.outlineVariant,
                                  borderRadius: BorderRadius.circular(2.5),
                                ),
                              ),
                            ),
                          ),
                        )
                      else
                        const SizedBox(height: 16.0),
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
  Run: `flutter test test/adaptive_panel_test.dart`
  Expected: PASS.

---

### Task 2: Refactor Dialogs & Sheets to use the Unified `AdaptivePanel`

**Files:**
- Modify: `lib/screens/dialogs_screen.dart`
- Delete: `lib/widgets/adaptive_snapping_sheet.dart`
- Delete: `lib/widgets/adaptive_anchored_popover.dart`
- Create: `test/dialogs_screen_unified_test.dart`

- [ ] **Step 1: Write integration tests for the unified triggers**
  Create `test/dialogs_screen_unified_test.dart` to verify that all four button layouts (alarm, snapping list, fixed list, popover color picker) launch properly with unified overlay structures.

- [ ] **Step 2: Modify `lib/screens/dialogs_screen.dart`**
  - Import `adaptive_panel.dart` and remove old snapping sheet and popover imports.
  - Define keys for triggers:
    ```dart
    final GlobalKey _popoverButtonKey = GlobalKey();
    ```
  - Wrap the popover trigger button:
    ```dart
    FilledButton.icon(
      key: _popoverButtonKey,
      onPressed: () => _showColorPickerPopover(context),
      ...
    )
    ```
  - Re-implement launchers using `showAdaptivePanel`:
    ```dart
    void _showAdaptiveIOSSheet(BuildContext context) {
      showAdaptivePanel(
        context: context,
        detents: const [0.5, 0.88, 1.0],
        isDraggable: true,
        desktopLayout: DesktopLayout.centeredDialog,
        child: AlarmFormContent(
          onCancel: () => Navigator.of(context).pop(), // Managed by Navigator if modal, or onClose callback
          onSave: (data) {
            ScaffoldMessenger.of(context).showSnackBar(...);
            Navigator.of(context).pop();
          },
        ),
      );
    }
    ```
    *(Note: Since `showAdaptivePanel` inserts into `Overlay`, we can pop standard navigator routes if we launch via dialog, or we can use custom onClose triggers. To make standard Navigator pop calls close our popover, `showAdaptivePanel` will wrap its container inside a standard `LocalHistoryRoute` or we can let the child call `onClose` directly instead of `Navigator.pop`. To make it fully seamless: `showAdaptivePanel` can use standard `showGeneralDialog` with a custom builder, which allows `Navigator.pop(context)` to work out-of-the-box for all sheets and popovers!)*

- [ ] **Step 3: Refine `showAdaptivePanel` implementation to use `showGeneralDialog`**
  By building `showAdaptivePanel` using `showGeneralDialog`, we get complete Navigator support (meaning `Navigator.pop(context)` works instantly), AND we can configure the `barrierColor` to be transparent and `barrierDismissible` to be false so the overlay itself doesn't block background clicks!
  Wait! Let's check: if we use `showGeneralDialog` on desktop, does it block background page clicks?
  Yes, `showGeneralDialog` inserts a modal barrier that absorbs pointers.
  To prevent the modal barrier from absorbing pointers (so we can interact with the background), we can build a custom `RawDialogRoute` with a custom `ModalBarrier` that allows hit testing, or we can use `OverlayEntry` directly and change the close actions to call `onClose` instead of `Navigator.pop`.
  Tapping outside/close calling `onClose` directly is extremely simple and clean!
  We will define a custom callback parameter on the children, or we can let `showAdaptivePanel` register its close routine. Let's make the close callbacks on `AlarmFormContent` and list contents trigger `onClose` directly. That way we don't rely on Navigator and can keep the background page fully interactive on desktop!
  Wait, what about mobile mode? On mobile, since we want to block the background, we can just block it inside our widget stack! This is completely unified.

- [ ] **Step 4: Run all tests to verify passing status**
  Run: `flutter test`
  Expected: All tests pass.

- [ ] **Step 5: Clean up old widgets**
  Delete old files and check git status.
