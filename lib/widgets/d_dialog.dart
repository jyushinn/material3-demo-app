import 'package:flutter/material.dart';

/// A premium custom Material 3 Dialog (DDialog) with vertically stacked actions.
class DDialog extends StatefulWidget {
  final Widget? headerImage;
  final Widget? title;
  final Widget content;
  final List<Widget> actions;
  final double maxHeight;

  const DDialog({
    super.key,
    this.headerImage,
    this.title,
    required this.content,
    required this.actions,
    required this.maxHeight,
  });

  @override
  State<DDialog> createState() => _DDialogState();
}

class _DDialogState extends State<DDialog> {
  final ScrollController _contentScrollController = ScrollController();
  final ScrollController _actionsScrollController = ScrollController();
  bool _isContentScrollOverflowing = false;

  @override
  void initState() {
    super.initState();
    // Use addPostFrameCallback to ensure the controller is attached before listener registration
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _contentScrollController.addListener(_updateOverflowState);
        _updateOverflowState();
      }
    });
  }

  @override
  void dispose() {
    _contentScrollController.removeListener(_updateOverflowState);
    _contentScrollController.dispose();
    _actionsScrollController.dispose();
    super.dispose();
  }

  void _updateOverflowState() {
    if (_contentScrollController.hasClients) {
      final isOverflow = _contentScrollController.position.pixels > 0;
      if (isOverflow != _isContentScrollOverflowing) {
        setState(() {
          _isContentScrollOverflowing = isOverflow;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Dialog(
      backgroundColor: colorScheme.surfaceContainerHigh,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: 280,
          maxWidth: 312,
          maxHeight: widget.maxHeight,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Scrollable Content Layer (Image, Title, and Content body)
            Flexible(
              child: Scrollbar(
                controller: _contentScrollController,
                child: SingleChildScrollView(
                  controller: _contentScrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (widget.headerImage != null) widget.headerImage!,
                      if (widget.title != null)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                          child: DefaultTextStyle(
                            style: theme.textTheme.headlineSmall!.copyWith(
                              fontWeight: FontWeight.w400,
                              color: colorScheme.onSurface,
                            ),
                            textAlign: widget.headerImage != null ? TextAlign.center : TextAlign.start,
                            child: widget.title!,
                          ),
                        ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(
                          24,
                          widget.title == null && widget.headerImage == null ? 24 : 0,
                          24,
                          24,
                        ),
                        child: DefaultTextStyle(
                          style: theme.textTheme.bodyMedium!.copyWith(
                            fontSize: 14,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          child: widget.content,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Actions Section (Vertically stacked buttons)
            if (widget.actions.isNotEmpty)
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHigh,
                  border: _isContentScrollOverflowing
                      ? Border(top: BorderSide(color: colorScheme.outlineVariant, width: 1))
                      : null,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                constraints: BoxConstraints(
                  maxHeight: widget.maxHeight <= 240.0
                      ? widget.maxHeight * 0.5
                      : double.infinity,
                ),
                child: Scrollbar(
                  controller: _actionsScrollController,
                  child: SingleChildScrollView(
                    controller: _actionsScrollController,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (int i = 0; i < widget.actions.length; i++) ...[
                          if (i > 0) const SizedBox(height: 8),
                          SizedBox(
                            width: double.infinity,
                            height: 40,
                            child: widget.actions[i],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
