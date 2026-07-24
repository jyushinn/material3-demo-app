import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

enum DesktopLayout { centeredDialog, anchoredPopover }

/// Design Tokens for panel transitions
class AppMotionTokens {
  static const Duration entranceDuration = Duration(milliseconds: 300);
  static const Duration snapDuration = Duration(milliseconds: 250);
  static const Curve scaleCurve = Curves.easeOutBack;
  static const Curve slideCurve = Curves.easeOutCubic;
}

void showDSheet({
  required BuildContext context,
  required Widget Function(VoidCallback onClose) builder,
  String? title,
  VoidCallback? onConfirm,
  List<double> detents = const [0.5, 0.88, 1.0],
  bool isDraggable = true,
  DesktopLayout desktopLayout = DesktopLayout.centeredDialog,
  GlobalKey? anchorKey,
  LayerLink? layerLink,
  double popoverHeight = 240.0,
  bool isDocked = true,
  Duration? entranceDuration,
  Curve? scaleCurve,
  Curve? slideCurve,
}) {
  OverlayEntry? overlayEntry;
  late AnimationController animController;

  final overlayState = Overlay.of(context);
  final TickerProvider ticker = overlayState;
  
  animController = AnimationController(
    vsync: ticker,
    duration: entranceDuration ?? AppMotionTokens.entranceDuration,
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
      return DSheets(
        title: title,
        onConfirm: onConfirm,
        detents: detents,
        isDraggable: isDraggable,
        desktopLayout: desktopLayout,
        anchorKey: anchorKey,
        layerLink: layerLink ?? LayerLink(),
        popoverHeight: popoverHeight,
        isDocked: isDocked,
        scaleCurve: scaleCurve,
        slideCurve: slideCurve,
        onClose: dismiss,
        animationController: animController,
        childBuilder: builder,
      );
    },
  );

  overlayState.insert(overlayEntry!);
  animController.forward();
}

class DSheets extends StatefulWidget {
  final Widget Function(VoidCallback onClose) childBuilder;
  final String? title;
  final VoidCallback? onConfirm;
  final List<double> detents;
  final bool isDraggable;
  final DesktopLayout desktopLayout;
  final GlobalKey? anchorKey;
  final LayerLink layerLink;
  final double popoverHeight;
  final bool isDocked;
  final Curve? scaleCurve;
  final Curve? slideCurve;
  final VoidCallback onClose;
  final AnimationController animationController;

  const DSheets({
    super.key,
    required this.childBuilder,
    this.title,
    this.onConfirm,
    required this.detents,
    required this.isDraggable,
    required this.desktopLayout,
    this.anchorKey,
    required this.layerLink,
    required this.popoverHeight,
    this.isDocked = true,
    this.scaleCurve,
    this.slideCurve,
    required this.onClose,
    required this.animationController,
  });

  @override
  State<DSheets> createState() => _DSheetsState();
}

class _DSheetsState extends State<DSheets>
    with SingleTickerProviderStateMixin {
  final GlobalKey _cardKey = GlobalKey();
  double _dragStartY = 0.0;
  double _dragStartDetent = 0.5;
  late double _currentDetent;
  late AnimationController _snapController;

  Animation<double>? _snapAnimation;
  late Widget _cachedChild;

  late DateTime _createdAt;

  @override
  void initState() {
    super.initState();
    _createdAt = DateTime.now();
    _currentDetent = widget.detents.isNotEmpty ? widget.detents.first : 0.5;
    _cachedChild = RepaintBoundary(
      child: widget.childBuilder(widget.onClose),
    );
    _snapController = AnimationController(
      vsync: this,
      duration: AppMotionTokens.snapDuration,
    );
    GestureBinding.instance.pointerRouter.addGlobalRoute(_handleGlobalPointerEvent);
  }

  @override
  void dispose() {
    _snapController.dispose();
    GestureBinding.instance.pointerRouter.removeGlobalRoute(_handleGlobalPointerEvent);
    super.dispose();
  }

  void _handleGlobalPointerEvent(PointerEvent event) {
    if (event is! PointerDownEvent) return;
    if (widget.desktopLayout != DesktopLayout.anchoredPopover) return;
    if (DateTime.now().difference(_createdAt).inMilliseconds < 300) return;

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
    if (_snapController.isAnimating && _snapAnimation != null) {
      _currentDetent = _snapAnimation!.value;
      _snapController.stop();
      _snapAnimation = null;
    }
    _dragStartY = details.globalPosition.dy;
    _dragStartDetent = _currentDetent;
  }

  void _handleDragUpdate(DragUpdateDetails details, double maxHeight) {
    if (!widget.isDraggable) return;
    final deltaY = details.globalPosition.dy - _dragStartY;
    final deltaValue = deltaY / maxHeight;
    setState(() {
      _currentDetent = (_dragStartDetent - deltaValue).clamp(0.1, 1.0);
    });
  }

  void _handleDragEnd(DragEndDetails details) {
    if (!widget.isDraggable) return;
    final currentValue = _currentDetent;
    final velocityY = details.primaryVelocity ?? 0.0;

    double targetDetent = currentValue;

    if (velocityY > 800.0) {
      widget.onClose();
      return;
    }
    if (velocityY < -800.0 && widget.detents.isNotEmpty) {
      targetDetent = widget.detents.last;
    } else if (currentValue < 0.35) {
      widget.onClose();
      return;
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
      targetDetent = closestDetent;
    }

    final double start = _currentDetent;
    _snapController.reset();

    _snapAnimation = Tween<double>(begin: start, end: targetDetent).animate(
      CurvedAnimation(
        parent: _snapController,
        curve: widget.slideCurve ?? AppMotionTokens.slideCurve,
      ),
    );
    _snapController.forward().whenComplete(() {
      _currentDetent = targetDetent;
      _snapAnimation = null;
    });
  }

  Widget _buildTopAppBarHeader(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: widget.onClose,
                tooltip: '关闭',
              ),
              const SizedBox(width: 8.0),
              Expanded(
                child: Text(
                  widget.title!,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onSurface,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.check),
                onPressed: widget.onConfirm ?? widget.onClose,
                color: theme.colorScheme.primary,
                tooltip: '确定',
              ),
            ],
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    final bool isWide = size.width > 600;

    if (isWide) {
      if (widget.desktopLayout == DesktopLayout.centeredDialog) {
        return AnimatedBuilder(
          animation: widget.animationController,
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
              child: Column(
                children: [
                  if (widget.title != null) _buildTopAppBarHeader(context),
                  Expanded(child: _cachedChild),
                ],
              ),
            ),
          ),
          builder: (context, child) {
            final opacityVal = CurveTween(
              curve: widget.scaleCurve ?? AppMotionTokens.scaleCurve,
            ).transform(widget.animationController.value);
            return Stack(
              children: [
                GestureDetector(
                  onTap: widget.onClose,
                  child: Container(
                    color: Colors.black.withOpacity(
                      (opacityVal * 0.45).clamp(0.0, 0.45),
                    ),
                  ),
                ),
                Center(
                  child: Material(
                    color: Colors.transparent,
                    child: ScaleTransition(
                      scale: CurvedAnimation(
                        parent: widget.animationController,
                        curve: widget.scaleCurve ?? AppMotionTokens.scaleCurve,
                      ),
                      child: child!,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      } else {
        // Anchored Popover
        Offset anchorPos = Offset.zero;
        Size anchorS = Size.zero;

        if (widget.anchorKey != null) {
          final RenderBox? renderBox =
              widget.anchorKey!.currentContext?.findRenderObject() as RenderBox?;
          if (renderBox != null) {
            anchorPos = renderBox.localToGlobal(Offset.zero);
            anchorS = renderBox.size;
          }
        }

        final bool showAbove =
            (anchorPos.dy + anchorS.height + widget.popoverHeight) > size.height;
        final double offsetOffsetHorizontal = -160.0 + anchorS.width / 2;
        final double offsetOffsetVertical =
            showAbove ? -widget.popoverHeight - 8 : anchorS.height + 8;

        return Stack(
          children: [
            Positioned(
              child: CompositedTransformFollower(
                link: widget.layerLink,
                showWhenUnlinked: true,
                offset: Offset(offsetOffsetHorizontal, offsetOffsetVertical),
                child: Material(
                  color: Colors.transparent,
                  child: ScaleTransition(
                    alignment:
                        showAbove ? Alignment.bottomCenter : Alignment.topCenter,
                    scale: CurvedAnimation(
                      parent: widget.animationController,
                      curve: widget.scaleCurve ?? AppMotionTokens.scaleCurve,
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
                        child: Column(
                          children: [
                            if (widget.title != null) _buildTopAppBarHeader(context),
                            Expanded(child: _cachedChild),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }
    }

    // Mobile Snapping Bottom Sheet (Docked or Floating)
    return AnimatedBuilder(
      animation: Listenable.merge([widget.animationController, _snapController]),
      child: _cachedChild,
      builder: (context, child) {
        final curveToUse = widget.slideCurve ?? AppMotionTokens.slideCurve;
        final heightFactor = CurveTween(curve: curveToUse)
            .transform(widget.animationController.value);

        final double activeDetent =
            _snapAnimation != null ? _snapAnimation!.value : _currentDetent;

        final currentCombinedFactor = activeDetent * heightFactor;
        final sheetHeight = size.height * currentCombinedFactor;

        double cornerRadius = 28.0;
        if (currentCombinedFactor > 0.88) {
          final progress = (currentCombinedFactor - 0.88) / (1.0 - 0.88);
          cornerRadius = 28.0 * (1.0 - progress.clamp(0.0, 1.0));
        }

        final double bottomMargin = widget.isDocked ? 0.0 : 16.0;
        final double horizontalMargin = widget.isDocked ? 0.0 : 16.0;
        final BorderRadius borderRadius = widget.isDocked
            ? BorderRadius.vertical(top: Radius.circular(cornerRadius))
            : BorderRadius.circular(24.0);

        return Stack(
          children: [
            GestureDetector(
              onTap: widget.onClose,
              child: Container(
                color: Colors.black.withOpacity(
                  (heightFactor * 0.45).clamp(0.0, 0.45),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                      horizontalMargin, 0, horizontalMargin, bottomMargin),
                  child: Container(
                    height: sheetHeight,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: borderRadius,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 16,
                          offset: widget.isDocked
                              ? const Offset(0, -4)
                              : const Offset(0, 4),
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
                              padding:
                                  const EdgeInsets.symmetric(vertical: 12.0),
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
                        if (widget.title != null) _buildTopAppBarHeader(context),
                        Expanded(
                          child: ClipRRect(
                            borderRadius: borderRadius,
                            child: child!,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
