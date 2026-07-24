import 'package:flutter/material.dart';

/// Container wrappers for Pickers: Menu, Panel, and Page.

/// 1. Panel Container (Dialog or Bottom Sheet)
/// Features: Header Title, Content Area (Wheel/Tile view), Action Buttons ("确定" / Cancel).
class AppPickerPanelContainer extends StatelessWidget {
  final String title;
  final Widget child;
  final VoidCallback onConfirm;
  final VoidCallback? onCancel;

  const AppPickerPanelContainer({
    super.key,
    required this.title,
    required this.child,
    required this.onConfirm,
    this.onCancel,
  });

  static Future<T?> showPanelBottomSheet<T>({
    required BuildContext context,
    required String title,
    required Widget child,
    required VoidCallback onConfirm,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => AppPickerPanelContainer(
        title: title,
        onConfirm: () {
          onConfirm();
          Navigator.of(ctx).pop();
        },
        onCancel: () => Navigator.of(ctx).pop(),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Material(
      color: colorScheme.surface,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(28.0)),
      clipBehavior: Clip.antiAlias,
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
          // Header Area
          Padding(
            padding: const EdgeInsets.fromLTRB(20.0, 16.0, 12.0, 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                IconButton(
                  onPressed: onCancel ?? () => Navigator.of(context).maybePop(),
                  icon: const Icon(Icons.close),
                  tooltip: '关闭',
                ),
              ],
            ),
          ),

          const Divider(height: 1.0),

          // Content Area
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: child,
          ),

          const Divider(height: 1.0),

          // Action Button Area ("确定" Button)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              height: 48.0,
              child: FilledButton(
                onPressed: onConfirm,
                style: FilledButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24.0),
                  ),
                ),
                child: const Text(
                  '确定',
                  style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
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

/// 2. Page Container (Inline Card Container)
/// Features: Embedded card layout with "完成" completion button.
class AppPickerPageContainer extends StatelessWidget {
  final Widget child;
  final VoidCallback onComplete;

  const AppPickerPageContainer({
    super.key,
    required this.child,
    required this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 0,
      color: colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0),
        side: BorderSide(color: colorScheme.outlineVariant.withOpacity(0.6)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            child,
            const SizedBox(height: 16.0),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.tonal(
                onPressed: onComplete,
                child: const Text('完成'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 3. Menu Container (Popover Menu Wrapper)
class AppPickerMenuContainer extends StatelessWidget {
  final Widget child;

  const AppPickerMenuContainer({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Material(
      color: colorScheme.surfaceContainerHigh,
      elevation: 6,
      borderRadius: BorderRadius.circular(16.0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: child,
      ),
    );
  }
}
