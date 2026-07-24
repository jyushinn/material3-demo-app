import 'package:flutter/material.dart';
import '../widgets/expressive_split_layout_platform_view.dart';

class LayoutsCategoryScreen extends StatelessWidget {
  const LayoutsCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                LayoutsCategoryScreenNewOS(),
                LayoutsCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LayoutsCategoryScreenNewOS extends StatefulWidget {
  const LayoutsCategoryScreenNewOS({super.key});

  @override
  State<LayoutsCategoryScreenNewOS> createState() => _LayoutsCategoryScreenNewOSState();
}

class _LayoutsCategoryScreenNewOSState extends State<LayoutsCategoryScreenNewOS> {
  // Full screen dialog alignment setting
  Alignment _fullScreenDialogAlignment = Alignment.center;
  bool _fullScreenBarrierDismissible = true;

  // Split screen settings
  bool _usePaneLocalScope = false;
  int _selectedLeftIndex = 0;

  final GlobalKey _leftPaneKey = GlobalKey();
  final GlobalKey _rightPaneKey = GlobalKey();
  final GlobalKey _leftButtonKey = GlobalKey();
  final GlobalKey _rightButtonKey = GlobalKey();

  // Local Navigator Keys for Pane Scoping
  final GlobalKey<NavigatorState> _leftPaneNavKey = GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> _rightPaneNavKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('布局 (Layouts & Dialog Positioning)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Demonstrating Full-Screen layouts, Split-Screen (Multi-Pane) layouts, Android Jetpack Compose split pane implementations, and how dialogs/popovers position and scope within them.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),

          // -----------------------------------------------------------------
          // 1. 全屏布局 (Full-Screen Layout)
          // -----------------------------------------------------------------
          _buildCard(
            context,
            title: '1. 全屏布局 (Full-Screen Layout)',
            subtitle: 'Standard single-pane full window layout. Test dialog, bottom sheet, and popover positioning.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Controls for Dialog position
                Text('弹框位置与属性调节 (Dialog Positioning Controls):', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text('对齐方式:'),
                    SegmentedButton<Alignment>(
                      segments: const [
                        ButtonSegment(value: Alignment.topCenter, label: Text('顶部 Top')),
                        ButtonSegment(value: Alignment.center, label: Text('居中 Center')),
                        ButtonSegment(value: Alignment.bottomCenter, label: Text('底部 Bottom')),
                        ButtonSegment(value: Alignment.bottomRight, label: Text('右下 Right-Bottom')),
                      ],
                      selected: {_fullScreenDialogAlignment},
                      onSelectionChanged: (set) {
                        setState(() {
                          _fullScreenDialogAlignment = set.first;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    FilterChip(
                      selected: _fullScreenBarrierDismissible,
                      onSelected: (val) => setState(() => _fullScreenBarrierDismissible = val),
                      label: Text('点击背景可关闭 (Barrier Dismissible: $_fullScreenBarrierDismissible)'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Full Screen Action Triggers
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    FilledButton.icon(
                      onPressed: () => _showFullScreenDialog(context),
                      icon: const Icon(Icons.picture_in_picture),
                      label: const Text('触发全屏 Dialog'),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: () => _showFullScreenBottomSheet(context),
                      icon: const Icon(Icons.vertical_align_bottom),
                      label: const Text('触发 BottomSheet'),
                    ),
                    Builder(
                      builder: (btnContext) => OutlinedButton.icon(
                        onPressed: () => _showFullScreenPopover(btnContext),
                        icon: const Icon(Icons.arrow_drop_down_circle),
                        label: const Text('触发 Popover/Menu (锚点定位)'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24.0),

          // -----------------------------------------------------------------
          // 2. 分栏布局 (Split-Screen / Multi-Column Layout - Flutter)
          // -----------------------------------------------------------------
          _buildCard(
            context,
            title: '2. 分栏布局 (Split-Screen / Multi-Pane Layout)',
            subtitle: 'Responsive List-Detail multi-column layout. Compare global window dialogs vs pane-localized dialogs.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Mode switch: Localized Scope vs Global Window Scope
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Switch(
                        value: _usePaneLocalScope,
                        onChanged: (val) => setState(() => _usePaneLocalScope = val),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _usePaneLocalScope
                                  ? '当前弹框模式：分栏局域遮罩 (Pane Local Scope)'
                                  : '当前弹框模式：全屏全局遮罩 (Root Window Scope)',
                              style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              _usePaneLocalScope
                                  ? '弹框仅居中显示在点击的具体左栏或右栏内部，遮罩亦局限在该栏中。'
                                  : '弹框使用全局 Root Navigator 居中全屏，遮罩盖住整页。',
                              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Interactive Split Layout Canvas
                Container(
                  height: 320,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: theme.colorScheme.outlineVariant),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Row(
                    children: [
                      // Left Column / Pane (List)
                      Expanded(
                        flex: 1,
                        child: KeyedSubtree(
                          key: _leftPaneKey,
                          child: Material(
                            color: theme.colorScheme.surfaceContainer,
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Navigator(
                                key: _leftPaneNavKey,
                                onGenerateRoute: (settings) => MaterialPageRoute(
                                  builder: (paneCtx) => Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(Icons.list_alt, color: theme.colorScheme.primary, size: 20),
                                              const SizedBox(width: 6),
                                              Expanded(
                                                child: Text(
                                                  'Left Pane (列表栏)',
                                                  style: theme.textTheme.titleSmall?.copyWith(
                                                    color: theme.colorScheme.primary,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 12),
                                          ...List.generate(3, (index) {
                                            final isSelected = _selectedLeftIndex == index;
                                            return ListTile(
                                              dense: true,
                                              selected: isSelected,
                                              selectedTileColor: theme.colorScheme.primaryContainer,
                                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                              title: Text('项目条目 #${index + 1}'),
                                              onTap: () => setState(() => _selectedLeftIndex = index),
                                            );
                                          }),
                                        ],
                                      ),
                                      SizedBox(
                                        width: double.infinity,
                                        child: FilledButton.tonal(
                                          key: _leftButtonKey,
                                          onPressed: () => _triggerPaneDialog(
                                            context,
                                            paneNavContext: paneCtx,
                                            paneName: 'Left Pane (左栏)',
                                            buttonKey: _leftButtonKey,
                                          ),
                                          child: const Text('左栏弹框'),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      VerticalDivider(width: 1, color: theme.colorScheme.outlineVariant),
                      // Right Column / Pane (Detail)
                      Expanded(
                        flex: 2,
                        child: KeyedSubtree(
                          key: _rightPaneKey,
                          child: Material(
                            color: theme.colorScheme.surfaceContainerLow,
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Navigator(
                                key: _rightPaneNavKey,
                                onGenerateRoute: (settings) => MaterialPageRoute(
                                  builder: (paneCtx) => Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(Icons.article_outlined, color: theme.colorScheme.tertiary, size: 20),
                                              const SizedBox(width: 6),
                                              Expanded(
                                                child: Text(
                                                  'Right Pane (详情栏)',
                                                  style: theme.textTheme.titleSmall?.copyWith(
                                                    color: theme.colorScheme.tertiary,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 12),
                                          Text(
                                            '当前选中：项目 #${_selectedLeftIndex + 1}',
                                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            '在多栏/分栏布局中，弹框可有两种处理策略：\n'
                                            '1. 根 Navigator (showDialog/useRootNavigator: true) — 遮罩全屏居中；\n'
                                            '2. 局域 Navigator (showDialog/useRootNavigator: false) — 仅在该分栏内部居中及遮罩。',
                                            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        width: double.infinity,
                                        child: FilledButton(
                                          key: _rightButtonKey,
                                          onPressed: () => _triggerPaneDialog(
                                            context,
                                            paneNavContext: paneCtx,
                                            paneName: 'Right Pane (右栏)',
                                            buttonKey: _rightButtonKey,
                                          ),
                                          child: const Text('右栏弹框'),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24.0),

          // -----------------------------------------------------------------
          // 3. 分栏布局安卓实现方式 (Android Jetpack Compose Split Layout)
          // -----------------------------------------------------------------
          _buildCard(
            context,
            title: '3. 分栏布局安卓实现方式 (Android Jetpack Compose)',
            subtitle: 'Android Material 3 ListDetailPaneScaffold architecture & native Compose dialog positioning.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '安卓 官方 M3 规范推荐方案：',
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(
                  '• Compose Material 3 Adaptive: 使用 ListDetailPaneScaffold / SupportingPaneScaffold 自动根据 WindowSizeClass (Compact / Medium / Expanded) 切换单双栏。\n'
                  '• 安卓 Dialog 机制: Compose 中的 Dialog 默认使用 DialogProperties(usePlatformDefaultWidth = true) 在屏幕/Window 居中；若需在单栏内沉浸展示，可自定 Popup 位置。',
                  style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: 16),
                // Platform view component
                const ExpressiveSplitLayoutPlatformView(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- Helpers for Dialog Triggers ---

  void _showFullScreenDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: _fullScreenBarrierDismissible,
      builder: (ctx) => Dialog(
        alignment: _fullScreenDialogAlignment,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.aspect_ratio, size: 36),
              const SizedBox(height: 12),
              const Text('全屏布局 Dialog', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('当前对齐方式 (Alignment): $_fullScreenDialogAlignment'),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('关闭 (Close)'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showFullScreenBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(24),
        width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 32, height: 4, decoration: BoxDecoration(color: Colors.grey[400], borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 16),
            const Text('全屏 BottomSheet', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('在全屏布局中，Modal BottomSheet 贴附在屏幕最底部，背景层遮盖整屏。'),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('确定'),
            ),
          ],
        ),
      ),
    );
  }

  void _showFullScreenPopover(BuildContext buttonContext) {
    final renderBox = buttonContext.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final offset = renderBox.localToGlobal(Offset.zero);
    final size = renderBox.size;

    showMenu(
      context: buttonContext,
      position: RelativeRect.fromLTRB(
        offset.dx,
        offset.dy + size.height,
        offset.dx + size.width,
        offset.dy + size.height + 100,
      ),
      items: const [
        PopupMenuItem(value: 1, child: Text('锚点菜单选项 1')),
        PopupMenuItem(value: 2, child: Text('锚点菜单选项 2')),
      ],
    );
  }

  void _triggerPaneDialog(
    BuildContext rootContext, {
    required BuildContext paneNavContext,
    required String paneName,
    required GlobalKey buttonKey,
  }) {
    if (_usePaneLocalScope) {
      // Show inside local Pane Navigator
      showDialog(
        context: paneNavContext,
        useRootNavigator: false,
        builder: (ctx) => AlertDialog(
          title: Text('$paneName 局域 Dialog'),
          content: Text('这是在 $paneName 内部 Navigator 弹出的 Dialog。遮罩和居中严格限定在 $paneName 区域内。'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('确定'),
            ),
          ],
        ),
      );
    } else {
      // Show in Root Navigator
      showDialog(
        context: rootContext,
        useRootNavigator: true,
        builder: (ctx) => AlertDialog(
          title: Text('$paneName 全局 Dialog'),
          content: Text('这是由 $paneName 触发但使用 Root Navigator 弹出的 Dialog。居中在整屏窗口，遮罩覆盖双栏。'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('确定'),
            ),
          ],
        ),
      );
    }
  }

  Widget _buildCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    final theme = Theme.of(context);
    return Card(
      elevation: 0,
      color: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4.0),
            Text(subtitle, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            const Divider(height: 24.0),
            child,
          ],
        ),
      ),
    );
  }
}

class LayoutsCategoryScreenMaterial extends StatefulWidget {
  const LayoutsCategoryScreenMaterial({super.key});

  @override
  State<LayoutsCategoryScreenMaterial> createState() => _LayoutsCategoryScreenMaterialState();
}

class _LayoutsCategoryScreenMaterialState extends State<LayoutsCategoryScreenMaterial> {
  // Full screen dialog alignment setting
  Alignment _fullScreenDialogAlignment = Alignment.center;
  bool _fullScreenBarrierDismissible = true;

  // Split screen settings
  bool _usePaneLocalScope = false;
  int _selectedLeftIndex = 0;

  final GlobalKey _leftPaneKey = GlobalKey();
  final GlobalKey _rightPaneKey = GlobalKey();
  final GlobalKey _leftButtonKey = GlobalKey();
  final GlobalKey _rightButtonKey = GlobalKey();

  // Local Navigator Keys for Pane Scoping
  final GlobalKey<NavigatorState> _leftPaneNavKey = GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> _rightPaneNavKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('布局 (Layouts & Dialog Positioning)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Demonstrating Full-Screen layouts, Split-Screen (Multi-Pane) layouts, Android Jetpack Compose split pane implementations, and how dialogs/popovers position and scope within them.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),

          // -----------------------------------------------------------------
          // 1. 全屏布局 (Full-Screen Layout)
          // -----------------------------------------------------------------
          _buildCard(
            context,
            title: '1. 全屏布局 (Full-Screen Layout)',
            subtitle: 'Standard single-pane full window layout. Test dialog, bottom sheet, and popover positioning.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Controls for Dialog position
                Text('弹框位置与属性调节 (Dialog Positioning Controls):', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text('对齐方式:'),
                    SegmentedButton<Alignment>(
                      segments: const [
                        ButtonSegment(value: Alignment.topCenter, label: Text('顶部 Top')),
                        ButtonSegment(value: Alignment.center, label: Text('居中 Center')),
                        ButtonSegment(value: Alignment.bottomCenter, label: Text('底部 Bottom')),
                        ButtonSegment(value: Alignment.bottomRight, label: Text('右下 Right-Bottom')),
                      ],
                      selected: {_fullScreenDialogAlignment},
                      onSelectionChanged: (set) {
                        setState(() {
                          _fullScreenDialogAlignment = set.first;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    FilterChip(
                      selected: _fullScreenBarrierDismissible,
                      onSelected: (val) => setState(() => _fullScreenBarrierDismissible = val),
                      label: Text('点击背景可关闭 (Barrier Dismissible: $_fullScreenBarrierDismissible)'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Full Screen Action Triggers
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    FilledButton.icon(
                      onPressed: () => _showFullScreenDialog(context),
                      icon: const Icon(Icons.picture_in_picture),
                      label: const Text('触发全屏 Dialog'),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: () => _showFullScreenBottomSheet(context),
                      icon: const Icon(Icons.vertical_align_bottom),
                      label: const Text('触发 BottomSheet'),
                    ),
                    Builder(
                      builder: (btnContext) => OutlinedButton.icon(
                        onPressed: () => _showFullScreenPopover(btnContext),
                        icon: const Icon(Icons.arrow_drop_down_circle),
                        label: const Text('触发 Popover/Menu (锚点定位)'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24.0),

          // -----------------------------------------------------------------
          // 2. 分栏布局 (Split-Screen / Multi-Column Layout - Flutter)
          // -----------------------------------------------------------------
          _buildCard(
            context,
            title: '2. 分栏布局 (Split-Screen / Multi-Pane Layout)',
            subtitle: 'Responsive List-Detail multi-column layout. Compare global window dialogs vs pane-localized dialogs.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Mode switch: Localized Scope vs Global Window Scope
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Switch(
                        value: _usePaneLocalScope,
                        onChanged: (val) => setState(() => _usePaneLocalScope = val),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _usePaneLocalScope
                                  ? '当前弹框模式：分栏局域遮罩 (Pane Local Scope)'
                                  : '当前弹框模式：全屏全局遮罩 (Root Window Scope)',
                              style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              _usePaneLocalScope
                                  ? '弹框仅居中显示在点击的具体左栏或右栏内部，遮罩亦局限在该栏中。'
                                  : '弹框使用全局 Root Navigator 居中全屏，遮罩盖住整页。',
                              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Interactive Split Layout Canvas
                Container(
                  height: 320,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: theme.colorScheme.outlineVariant),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Row(
                    children: [
                      // Left Column / Pane (List)
                      Expanded(
                        flex: 1,
                        child: KeyedSubtree(
                          key: _leftPaneKey,
                          child: Material(
                            color: theme.colorScheme.surfaceContainer,
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Navigator(
                                key: _leftPaneNavKey,
                                onGenerateRoute: (settings) => MaterialPageRoute(
                                  builder: (paneCtx) => Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(Icons.list_alt, color: theme.colorScheme.primary, size: 20),
                                              const SizedBox(width: 6),
                                              Expanded(
                                                child: Text(
                                                  'Left Pane (列表栏)',
                                                  style: theme.textTheme.titleSmall?.copyWith(
                                                    color: theme.colorScheme.primary,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 12),
                                          ...List.generate(3, (index) {
                                            final isSelected = _selectedLeftIndex == index;
                                            return ListTile(
                                              dense: true,
                                              selected: isSelected,
                                              selectedTileColor: theme.colorScheme.primaryContainer,
                                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                              title: Text('项目条目 #${index + 1}'),
                                              onTap: () => setState(() => _selectedLeftIndex = index),
                                            );
                                          }),
                                        ],
                                      ),
                                      SizedBox(
                                        width: double.infinity,
                                        child: FilledButton.tonal(
                                          key: _leftButtonKey,
                                          onPressed: () => _triggerPaneDialog(
                                            context,
                                            paneNavContext: paneCtx,
                                            paneName: 'Left Pane (左栏)',
                                            buttonKey: _leftButtonKey,
                                          ),
                                          child: const Text('左栏弹框'),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      VerticalDivider(width: 1, color: theme.colorScheme.outlineVariant),
                      // Right Column / Pane (Detail)
                      Expanded(
                        flex: 2,
                        child: KeyedSubtree(
                          key: _rightPaneKey,
                          child: Material(
                            color: theme.colorScheme.surfaceContainerLow,
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Navigator(
                                key: _rightPaneNavKey,
                                onGenerateRoute: (settings) => MaterialPageRoute(
                                  builder: (paneCtx) => Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(Icons.article_outlined, color: theme.colorScheme.tertiary, size: 20),
                                              const SizedBox(width: 6),
                                              Expanded(
                                                child: Text(
                                                  'Right Pane (详情栏)',
                                                  style: theme.textTheme.titleSmall?.copyWith(
                                                    color: theme.colorScheme.tertiary,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 12),
                                          Text(
                                            '当前选中：项目 #${_selectedLeftIndex + 1}',
                                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            '在多栏/分栏布局中，弹框可有两种处理策略：\n'
                                            '1. 根 Navigator (showDialog/useRootNavigator: true) — 遮罩全屏居中；\n'
                                            '2. 局域 Navigator (showDialog/useRootNavigator: false) — 仅在该分栏内部居中及遮罩。',
                                            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        width: double.infinity,
                                        child: FilledButton(
                                          key: _rightButtonKey,
                                          onPressed: () => _triggerPaneDialog(
                                            context,
                                            paneNavContext: paneCtx,
                                            paneName: 'Right Pane (右栏)',
                                            buttonKey: _rightButtonKey,
                                          ),
                                          child: const Text('右栏弹框'),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24.0),

          // -----------------------------------------------------------------
          // 3. 分栏布局安卓实现方式 (Android Jetpack Compose Split Layout)
          // -----------------------------------------------------------------
          _buildCard(
            context,
            title: '3. 分栏布局安卓实现方式 (Android Jetpack Compose)',
            subtitle: 'Android Material 3 ListDetailPaneScaffold architecture & native Compose dialog positioning.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '安卓 官方 M3 规范推荐方案：',
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(
                  '• Compose Material 3 Adaptive: 使用 ListDetailPaneScaffold / SupportingPaneScaffold 自动根据 WindowSizeClass (Compact / Medium / Expanded) 切换单双栏。\n'
                  '• 安卓 Dialog 机制: Compose 中的 Dialog 默认使用 DialogProperties(usePlatformDefaultWidth = true) 在屏幕/Window 居中；若需在单栏内沉浸展示，可自定 Popup 位置。',
                  style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: 16),
                // Platform view component
                const ExpressiveSplitLayoutPlatformView(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- Helpers for Dialog Triggers ---

  void _showFullScreenDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: _fullScreenBarrierDismissible,
      builder: (ctx) => Dialog(
        alignment: _fullScreenDialogAlignment,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.aspect_ratio, size: 36),
              const SizedBox(height: 12),
              const Text('全屏布局 Dialog', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('当前对齐方式 (Alignment): $_fullScreenDialogAlignment'),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('关闭 (Close)'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showFullScreenBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(24),
        width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 32, height: 4, decoration: BoxDecoration(color: Colors.grey[400], borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 16),
            const Text('全屏 BottomSheet', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('在全屏布局中，Modal BottomSheet 贴附在屏幕最底部，背景层遮盖整屏。'),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('确定'),
            ),
          ],
        ),
      ),
    );
  }

  void _showFullScreenPopover(BuildContext buttonContext) {
    final renderBox = buttonContext.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final offset = renderBox.localToGlobal(Offset.zero);
    final size = renderBox.size;

    showMenu(
      context: buttonContext,
      position: RelativeRect.fromLTRB(
        offset.dx,
        offset.dy + size.height,
        offset.dx + size.width,
        offset.dy + size.height + 100,
      ),
      items: const [
        PopupMenuItem(value: 1, child: Text('锚点菜单选项 1')),
        PopupMenuItem(value: 2, child: Text('锚点菜单选项 2')),
      ],
    );
  }

  void _triggerPaneDialog(
    BuildContext rootContext, {
    required BuildContext paneNavContext,
    required String paneName,
    required GlobalKey buttonKey,
  }) {
    if (_usePaneLocalScope) {
      // Show inside local Pane Navigator
      showDialog(
        context: paneNavContext,
        useRootNavigator: false,
        builder: (ctx) => AlertDialog(
          title: Text('$paneName 局域 Dialog'),
          content: Text('这是在 $paneName 内部 Navigator 弹出的 Dialog。遮罩和居中严格限定在 $paneName 区域内。'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('确定'),
            ),
          ],
        ),
      );
    } else {
      // Show in Root Navigator
      showDialog(
        context: rootContext,
        useRootNavigator: true,
        builder: (ctx) => AlertDialog(
          title: Text('$paneName 全局 Dialog'),
          content: Text('这是由 $paneName 触发但使用 Root Navigator 弹出的 Dialog。居中在整屏窗口，遮罩覆盖双栏。'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('确定'),
            ),
          ],
        ),
      );
    }
  }

  Widget _buildCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    final theme = Theme.of(context);
    return Card(
      elevation: 0,
      color: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4.0),
            Text(subtitle, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            const Divider(height: 24.0),
            child,
          ],
        ),
      ),
    );
  }
}
