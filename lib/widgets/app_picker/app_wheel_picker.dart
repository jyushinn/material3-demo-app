import 'package:flutter/material.dart';

/// Material 3 & iOS Cupertino Damped 5-Row Wheel Picker.
///
/// Features & Optimizations:
/// - Fixed 5 visible rows with customizable 3D cylinder curvature (`diameterRatio`).
/// - Uniform font weight (`FontWeight.w600`) + `AnimatedDefaultTextStyle` for smooth 60fps color & scale transitions without text layout jumps.
/// - Crisp, unmasked text rendering with high-definition Subpixel Anti-Aliasing (`Clip.antiAlias`).
/// - RepaintBoundary GPU compositor layer caching for 60/120fps smooth scrolling.
/// - ListWheelChildBuilderDelegate lazy item recycling.
/// - Click-to-locate: Rapid taps interrupt in-flight animations and redirect smoothly.
/// - Tuned BouncingScrollPhysics with fast deceleration rate.
class AppWheelPicker extends StatefulWidget {
  final List<String> items;
  final int selectedIndex;
  final ValueChanged<int> onSelectedItemChanged;
  final String suffix;
  final bool isLooping;
  final double itemHeight;
  final double width;
  final double diameterRatio;

  const AppWheelPicker({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelectedItemChanged,
    this.suffix = '',
    this.isLooping = false,
    this.itemHeight = 44.0,
    this.width = 120.0,
    this.diameterRatio = 2.0,
  });

  @override
  State<AppWheelPicker> createState() => _AppWheelPickerState();
}

class _AppWheelPickerState extends State<AppWheelPicker> {
  late FixedExtentScrollController _controller;

  @override
  void initState() {
    super.initState();
    final initialIndex = widget.items.isEmpty ? 0 : widget.selectedIndex.clamp(0, widget.items.length - 1);
    _controller = FixedExtentScrollController(initialItem: initialIndex);
  }

  @override
  void didUpdateWidget(covariant AppWheelPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.items.isEmpty) return;

    final targetIndex = widget.selectedIndex.clamp(0, widget.items.length - 1);

    if (oldWidget.items.length != widget.items.length || oldWidget.items != widget.items) {
      _controller.dispose();
      _controller = FixedExtentScrollController(initialItem: targetIndex);
    } else if (oldWidget.selectedIndex != widget.selectedIndex) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _controller.hasClients) {
          if (_controller.selectedItem != targetIndex) {
            _controller.jumpToItem(targetIndex);
          }
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    if (index >= 0 && index < widget.items.length) {
      if (_controller.hasClients) {
        _controller.animateToItem(
          index,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
        );
      }
      widget.onSelectedItemChanged(index);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final totalHeight = widget.itemHeight * 5; // 5 rows total

    return RepaintBoundary(
      child: ClipRect(
        clipBehavior: Clip.antiAlias,
        child: SizedBox(
          width: widget.width,
          height: totalHeight,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Center Highlight Box (Row 3, index 2)
              Container(
                height: widget.itemHeight,
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 4.0),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(10.0),
                  border: Border.symmetric(
                    horizontal: BorderSide(
                      color: colorScheme.outlineVariant.withOpacity(0.5),
                      width: 1.0,
                    ),
                  ),
                ),
              ),

              // Scrollable List Wheel View with iOS 3D Magnifier & Spring Damping
              widget.isLooping
                  ? ListWheelScrollView.useDelegate(
                      controller: _controller,
                      itemExtent: widget.itemHeight,
                      diameterRatio: widget.diameterRatio,
                      useMagnifier: true,
                      magnification: 1.15,
                      squeeze: 1.05,
                      overAndUnderCenterOpacity: 0.5,
                      physics: const FixedExtentScrollPhysics(
                        parent: BouncingScrollPhysics(
                          decelerationRate: ScrollDecelerationRate.fast,
                        ),
                      ),
                      onSelectedItemChanged: widget.onSelectedItemChanged,
                      childDelegate: ListWheelChildLoopingListDelegate(
                        children: List.generate(widget.items.length, (i) => _buildItem(context, i)),
                      ),
                    )
                  : ListWheelScrollView.useDelegate(
                      controller: _controller,
                      itemExtent: widget.itemHeight,
                      diameterRatio: widget.diameterRatio,
                      useMagnifier: true,
                      magnification: 1.15,
                      squeeze: 1.05,
                      overAndUnderCenterOpacity: 0.5,
                      physics: const FixedExtentScrollPhysics(
                        parent: BouncingScrollPhysics(
                          decelerationRate: ScrollDecelerationRate.fast,
                        ),
                      ),
                      onSelectedItemChanged: widget.onSelectedItemChanged,
                      childDelegate: ListWheelChildBuilderDelegate(
                        childCount: widget.items.length,
                        builder: (context, index) => _buildItem(context, index),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildItem(BuildContext context, int index) {
    if (index < 0 || index >= widget.items.length) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final itemText = widget.items[index];
    final isSelected = index == widget.selectedIndex;
    final displayText = widget.suffix.isNotEmpty ? '$itemText${widget.suffix}' : itemText;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _onItemTapped(index),
      child: Container(
        height: widget.itemHeight,
        alignment: Alignment.center,
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          style: TextStyle(
            fontSize: isSelected ? 16.0 : 14.0,
            fontWeight: FontWeight.w600, // Uniform font weight prevents text width jump!
            color: isSelected
                ? colorScheme.primary
                : colorScheme.onSurfaceVariant.withOpacity(0.6),
          ),
          child: Text(displayText),
        ),
      ),
    );
  }
}
