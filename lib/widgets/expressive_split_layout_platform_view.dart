import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ExpressiveSplitLayoutPlatformView extends StatefulWidget {
  const ExpressiveSplitLayoutPlatformView({super.key});

  @override
  State<ExpressiveSplitLayoutPlatformView> createState() => _ExpressiveSplitLayoutPlatformViewState();
}

class _ExpressiveSplitLayoutPlatformViewState extends State<ExpressiveSplitLayoutPlatformView> {
  int _selectedItem = 0;
  bool _usePlatformDefaultWidth = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return const SizedBox(
        height: 380,
        child: AndroidView(
          viewType: 'expressive_compose_split_layout',
          creationParamsCodec: StandardMessageCodec(),
        ),
      );
    }

    // Desktop/Web/Non-Android simulated Compose ListDetailPaneScaffold preview
    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.splitscreen, color: theme.colorScheme.primary, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Android Jetpack Compose ListDetailPaneScaffold (Platform View)',
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Simulation of Android M3 Compose Split Pane & Dialog Positioning',
                        style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Checkbox(
                    value: _usePlatformDefaultWidth,
                    onChanged: (val) {
                      setState(() {
                        _usePlatformDefaultWidth = val ?? true;
                      });
                    },
                  ),
                  Expanded(
                    child: Text(
                      'usePlatformDefaultWidth (Native Android Window Bounds)',
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 220,
              child: Row(
                children: [
                  // Left Pane
                  Expanded(
                    flex: 1,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainer,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: theme.colorScheme.outlineVariant),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Left Pane (List)',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: theme.colorScheme.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              ...List.generate(3, (index) {
                                final isSel = _selectedItem == index;
                                return InkWell(
                                  onTap: () => setState(() => _selectedItem = index),
                                  borderRadius: BorderRadius.circular(8),
                                  child: Container(
                                    margin: const EdgeInsets.only(bottom: 4),
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: isSel ? theme.colorScheme.primaryContainer : Colors.transparent,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.article_outlined,
                                          size: 14,
                                          color: isSel ? theme.colorScheme.onPrimaryContainer : theme.colorScheme.onSurfaceVariant,
                                        ),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Text(
                                            'Compose Item #${index + 1}',
                                            style: theme.textTheme.bodySmall?.copyWith(
                                              color: isSel ? theme.colorScheme.onPrimaryContainer : theme.colorScheme.onSurface,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }),
                            ],
                          ),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton.tonal(
                              onPressed: () => _showComposeDemoDialog(context, 'Left Pane Dialog', _usePlatformDefaultWidth),
                              style: FilledButton.styleFrom(visualDensity: VisualDensity.compact),
                              child: const Text('Left Pane Dialog', style: TextStyle(fontSize: 11)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Right Pane
                  Expanded(
                    flex: 1,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: theme.colorScheme.outlineVariant),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Right Pane (Detail)',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: theme.colorScheme.tertiary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _selectedItem == 0
                                    ? 'Android Compose ListDetailPaneScaffold splits content dynamically across window size classes.'
                                    : _selectedItem == 1
                                        ? 'Dialogs in Compose default to Window-level scope via DialogProperties.'
                                        : 'WindowInsets handle edge-to-edge rendering across split panes.',
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton(
                              onPressed: () => _showComposeDemoDialog(context, 'Right Pane Dialog', _usePlatformDefaultWidth),
                              style: FilledButton.styleFrom(visualDensity: VisualDensity.compact),
                              child: const Text('Right Pane Dialog', style: TextStyle(fontSize: 11)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showComposeDemoDialog(BuildContext context, String title, bool usePlatformDefaultWidth) {
    showDialog(
      context: context,
      useRootNavigator: usePlatformDefaultWidth,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(
          'Triggered from $title.\n\n'
          'In Android Jetpack Compose:\n'
          '• When usePlatformDefaultWidth = true, the Dialog aligns centered in the parent Window.\n'
          '• When false, it expands across the available screen area.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
