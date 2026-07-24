import 'package:flutter/material.dart';
import '../widgets/d_dialog.dart';

/// Standard Material 3 Dialogs Category Screen.
/// Contains strictly Dialogs (AlertDialog, SimpleDialog, FullscreenDialog, ConfirmationDialog, Date/Time/Color Picker Dialogs).
class DialogsScreen extends StatelessWidget {
  final Color seedColor;
  final ValueChanged<Color> onSeedColorChanged;

  const DialogsScreen({
    super.key,
    required this.seedColor,
    required this.onSeedColorChanged,
  });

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
                DialogsScreenNewOS(
                  seedColor: seedColor,
                  onSeedColorChanged: onSeedColorChanged,
                ),
                DialogsScreenMaterial(
                  seedColor: seedColor,
                  onSeedColorChanged: onSeedColorChanged,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DialogsScreenNewOS extends StatefulWidget {
  final Color seedColor;
  final ValueChanged<Color> onSeedColorChanged;

  const DialogsScreenNewOS({
    super.key,
    required this.seedColor,
    required this.onSeedColorChanged,
  });

  @override
  State<DialogsScreenNewOS> createState() => _DialogsScreenNewOSState();
}

class _DialogsScreenNewOSState extends State<DialogsScreenNewOS> {
  int _buttonCount = 2;
  String _contentType = 'imageText'; // Options: 'text', 'longText', 'imageText', 'complex'
  double _maxHeight = 440.0;

  final ScrollController _inlineContentController = ScrollController();
  final ScrollController _inlineActionsController = ScrollController();
  bool _isInlineContentOverflowing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _inlineContentController.addListener(_updateInlineOverflowState);
        _updateInlineOverflowState();
      }
    });
  }

  @override
  void dispose() {
    _inlineContentController.removeListener(_updateInlineOverflowState);
    _inlineContentController.dispose();
    _inlineActionsController.dispose();
    super.dispose();
  }

  void _updateInlineOverflowState() {
    if (_inlineContentController.hasClients) {
      final isOverflow = _inlineContentController.position.pixels > 0;
      if (isOverflow != _isInlineContentOverflowing) {
        setState(() {
          _isInlineContentOverflowing = isOverflow;
        });
      }
    }
  }

  Widget _buildComponentCard({
    required String title,
    required Widget child,
  }) {
    final theme = Theme.of(context);
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: theme.colorScheme.outlineVariant,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(16)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(height: 24.0),
            child,
          ],
        ),
      ),
    );
  }

  void _triggerDDialog() {
    Widget titleWidget;
    Widget contentWidget;
    Widget? headerWidget;
    List<Widget> actions = [];

    // Define content preset
    switch (_contentType) {
      case 'text':
        titleWidget = const Text('重置全局设置？');
        contentWidget = const Text('此操作将恢复所有默认首选项配置，该操作无法撤销。');
        break;
      case 'longText':
        titleWidget = const Text('服务条款与隐私政策');
        contentWidget = const Text(
          '在您使用本服务的过程中，我们将收集您的必要个人信息。本协议包含关于您的权利和义务的重要条款，请仔细阅读所有内容。\n\n'
          '1. 数据收集与隐私保护：我们将严格遵守隐私政策，只收集与服务直接相关的数据，包括您的设备信息、操作日志以及首选项配置。'
          '我们承诺不会将您的数据出售给第三方，并且所有敏感数据在传输和存储过程中都会进行加密处理。\n\n'
          '2. 用户行为规范：您在使用本软件时应当遵守相关法律法规，不得进行任何恶意攻击、逆向工程、或是试图破坏本服务的运行环境。\n\n'
          '3. 免责声明：在法律允许的最大范围内，我们不对因使用或无法使用本服务而导致的任何间接、偶然或特殊的损害承担责任。\n\n'
          '如果您同意以上所有条款，请点击确认开始使用。'
        );
        break;
      case 'imageText':
        headerWidget = Container(
          height: 140,
          color: Theme.of(context).colorScheme.primaryContainer,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.cloud_sync_outlined, size: 48, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 4),
              Text(
                'WEATHER_HERO_IMAGE',
                style: TextStyle(fontSize: 10, color: Theme.of(context).colorScheme.primary),
              ),
            ],
          ),
        );
        titleWidget = const Text('天气预报更新');
        contentWidget = const Text('根据您当前的位置，本地天气服务已成功更新。您可以查看接下来7天的详细降水概率与风向指数。');
        break;
      case 'complex':
        titleWidget = const Text('系统诊断详情');
        contentWidget = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('我们检测到以下系统配置项已就绪：'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '• Mode: Active\n• Latency: 24ms\n• Buffer: 100%\n• Scrim: Enabled\n• Layout: Vertical Stack',
                style: TextStyle(fontSize: 12, fontFamily: 'monospace'),
              ),
            ),
            const SizedBox(height: 12),
            const Text('点击下方按钮可以导出完整日志或手动重试。'),
          ],
        );
        break;
      default:
        titleWidget = const Text('对话框标题');
        contentWidget = const Text('对话框内容');
    }

    // Define buttons
    if (_buttonCount >= 1) {
      actions.add(
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('确认'),
        ),
      );
    }
    if (_buttonCount >= 2) {
      actions.add(
        FilledButton.tonal(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('稍后提示'),
        ),
      );
    }
    if (_buttonCount >= 3) {
      actions.add(
        OutlinedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('取消'),
        ),
      );
    }

    showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return DDialog(
          headerImage: headerWidget,
          title: titleWidget,
          content: contentWidget,
          actions: actions,
          maxHeight: _maxHeight,
        );
      },
    );
  }

  Widget _buildInlineContentBody(ColorScheme colorScheme) {
    switch (_contentType) {
      case 'text':
        return const Text('此操作将恢复所有默认首选项配置，该操作无法撤销。');
      case 'longText':
        return const Text(
          '在您使用本服务的过程中，我们将收集您的必要个人信息。本协议包含关于您的权利和义务的重要条款，请仔细阅读所有内容。\n\n'
          '1. 数据收集与隐私保护：我们将严格遵守隐私政策，只收集与服务直接相关的数据，包括您的设备信息、操作日志以及首选项配置。'
          '我们承诺不会将您的数据出售给第三方，并且所有敏感数据在传输和存储过程中都会进行加密处理。\n\n'
          '2. 用户行为规范：您在使用本软件时应当遵守相关法律法规，不得进行任何恶意攻击、逆向工程、或是试图破坏本服务的运行环境。\n\n'
          '3. 免责声明：在法律允许的最大范围内，我们不对因使用或无法使用本服务而导致的任何间接、偶然或特殊的损害承担责任。\n\n'
          '如果您同意以上所有条款，请点击确认开始使用。'
        );
      case 'imageText':
        return const Text('根据您当前的位置，本地天气服务已成功更新。您可以查看接下来7天的详细降水概率与风向指数。');
      case 'complex':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('我们检测到以下系统配置项已就绪：'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '• Mode: Active\n• Latency: 24ms\n• Buffer: 100%\n• Scrim: Enabled\n• Layout: Vertical Stack',
                style: TextStyle(fontSize: 12, fontFamily: 'monospace'),
              ),
            ),
            const SizedBox(height: 12),
            const Text('点击下方按钮可以导出完整日志或手动重试。'),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }

  List<Widget> _buildInlineActions(ColorScheme colorScheme, ThemeData theme) {
    List<Widget> actions = [];
    if (_buttonCount >= 1) {
      actions.add(
        FilledButton(
          onPressed: () {},
          child: const Text('确认'),
        ),
      );
    }
    if (_buttonCount >= 2) {
      actions.add(
        FilledButton.tonal(
          onPressed: () {},
          child: const Text('稍后提示'),
        ),
      );
    }
    if (_buttonCount >= 3) {
      actions.add(
        OutlinedButton(
          onPressed: () {},
          child: const Text('取消'),
        ),
      );
    }

    List<Widget> paddedActions = [];
    for (int i = 0; i < actions.length; i++) {
      if (i > 0) {
        paddedActions.add(const SizedBox(height: 8));
      }
      paddedActions.add(
        SizedBox(
          width: double.infinity,
          height: 40,
          child: actions[i],
        ),
      );
    }
    return paddedActions;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '对话框 (Dialogs)',
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            'DDialog represents a premium, content-adaptive dialog specification with vertically stacked action buttons and strict height management.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24.0),

          // Config and Preview Card
          _buildComponentCard(
            title: 'DDialog 规范验证与触发控制台',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Settings Control panel
                Card(
                  color: colorScheme.surfaceContainerHighest,
                  elevation: 0,
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '实时参数配置:',
                          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 16),
                        
                        // Button count selector
                        Text(
                          '按钮数量 (Button Count)',
                          style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 8),
                        SegmentedButton<int>(
                          segments: const [
                            ButtonSegment(value: 1, label: Text('1个按钮')),
                            ButtonSegment(value: 2, label: Text('2个按钮')),
                            ButtonSegment(value: 3, label: Text('3个按钮')),
                          ],
                          selected: {_buttonCount},
                          onSelectionChanged: (Set<int> newSelection) {
                            setState(() {
                              _buttonCount = newSelection.first;
                            });
                          },
                        ),
                        const SizedBox(height: 16),

                        // Content preset selector
                        Text(
                          '弹框内容 (Dialog Content)',
                          style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<String>(
                          initialValue: _contentType,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          ),
                          items: const [
                            DropdownMenuItem(value: 'text', child: Text('警告/提示文本 (Short Text)')),
                            DropdownMenuItem(value: 'longText', child: Text('服务条款/长文本 (Long Text)')),
                            DropdownMenuItem(value: 'imageText', child: Text('大图插画 + 文本 (Image + Text)')),
                            DropdownMenuItem(value: 'complex', child: Text('复杂布局/代码块 (Code / List)')),
                          ],
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              setState(() {
                                _contentType = newValue;
                              });
                            }
                          },
                        ),
                        const SizedBox(height: 16),

                        // Max height slider
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '最大高度 (Max Height)',
                              style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                            ),
                            Text(
                              '${_maxHeight.round()}dp',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colorScheme.primary,
                              ),
                            ),
                          ],
                        ),
                        Slider(
                          value: _maxHeight,
                          min: 200.0,
                          max: 600.0,
                          divisions: 40,
                          label: '${_maxHeight.round()}dp',
                          onChanged: (val) {
                            setState(() => _maxHeight = val);
                          },
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Trigger Button
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: FilledButton.icon(
                            onPressed: _triggerDDialog,
                            icon: const Icon(Icons.open_in_new),
                            label: const Text('触发模态弹框 (Trigger Modal DDialog)'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 24),
                Text(
                  '实时组件预览 (Interactive Inline Preview):',
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                
                // Centered simulated inline preview card
                Center(
                  child: Card(
                    color: colorScheme.surfaceContainerHigh,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                    elevation: 6,
                    shadowColor: Colors.black.withValues(alpha: 0.3),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      constraints: BoxConstraints(
                        minWidth: 280,
                        maxWidth: 312,
                        maxHeight: _maxHeight,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(28),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Flexible(
                              child: Scrollbar(
                                controller: _inlineContentController,
                                child: SingleChildScrollView(
                                  controller: _inlineContentController,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      if (_contentType == 'imageText')
                                        Container(
                                          height: 140,
                                          decoration: BoxDecoration(
                                            color: colorScheme.primaryContainer,
                                            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                                          ),
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Icon(Icons.cloud_sync_outlined, size: 48, color: colorScheme.primary),
                                              const SizedBox(height: 4),
                                              Text(
                                                'WEATHER_HERO_IMAGE',
                                                style: TextStyle(fontSize: 10, color: colorScheme.primary),
                                              ),
                                            ],
                                          ),
                                        ),
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                                        child: Text(
                                          _contentType == 'text'
                                              ? '重置全局设置？'
                                              : _contentType == 'longText'
                                                  ? '服务条款与隐私政策'
                                                  : _contentType == 'imageText'
                                                      ? '天气预报更新'
                                                      : '系统诊断详情',
                                          textAlign: _contentType == 'imageText' ? TextAlign.center : TextAlign.start,
                                          style: theme.textTheme.headlineSmall?.copyWith(
                                            fontWeight: FontWeight.w400,
                                            color: colorScheme.onSurface,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                                        child: _buildInlineContentBody(colorScheme),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            if (_buttonCount > 0)
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                decoration: BoxDecoration(
                                  color: colorScheme.surfaceContainerHigh,
                                  border: _isInlineContentOverflowing
                                      ? Border(top: BorderSide(color: colorScheme.outlineVariant, width: 1))
                                      : null,
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                                constraints: BoxConstraints(
                                  maxHeight: _maxHeight <= 240.0
                                      ? _maxHeight * 0.5
                                      : double.infinity,
                                ),
                                child: Scrollbar(
                                  controller: _inlineActionsController,
                                  child: SingleChildScrollView(
                                    controller: _inlineActionsController,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: _buildInlineActions(colorScheme, theme),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Spec details summary card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: colorScheme.outlineVariant),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.rule, color: colorScheme.primary, size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              '已还原的节点视觉规则与交互逻辑 (DDialog Specs)',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _buildSpecItem('标准与超长内容形态', '标准模式仅包含标题与单段核心描述文本，无图片；图片与多段辅助文字仅在特定模式下出现。'),
                      _buildSpecItem('重叠时浮现分割线', '分割线仅在内容层向上滚动产生重叠时呈现，内容未滚动到顶部时保持隐藏。'),
                      _buildSpecItem('按钮优先全显示与 50% 压缩', '按钮区通常全显示；仅当容器极度压缩 (<=240dp) 时按钮与内容区各占 50% 空间。'),
                      _buildSpecItem('标题与内容一体联动滚动', '内容超长时，标题区与内容区作为一个主体一体向上滚动。'),
                      _buildSpecItem('垂直按钮堆叠布局', '所有的操作按钮均采用垂直单列（上下布局）堆叠，优先保证主要按钮的文字易读性。'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecItem(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 12, color: Colors.grey),
                children: [
                  TextSpan(
                    text: '$title: ',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  TextSpan(text: description),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DialogsScreenMaterial extends StatefulWidget {
  final Color seedColor;
  final ValueChanged<Color> onSeedColorChanged;

  const DialogsScreenMaterial({
    super.key,
    required this.seedColor,
    required this.onSeedColorChanged,
  });

  @override
  State<DialogsScreenMaterial> createState() => _DialogsScreenMaterialState();
}

class _DialogsScreenMaterialState extends State<DialogsScreenMaterial> {
  Widget _buildComponentCard({
    required String title,
    required Widget child,
  }) {
    final theme = Theme.of(context);
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: theme.colorScheme.outlineVariant,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(16)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(height: 24.0),
            child,
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '对话框 (Dialogs)',
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            'Dialogs inform users about tasks and can contain critical information, require decisions, or involve multiple tasks.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24.0),

          // 1. 基础对话框 (Basic Dialogs)
          _buildComponentCard(
            title: '1. 基础对话框 (Basic & Alert Dialogs)',
            child: Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              children: [
                FilledButton.icon(
                  onPressed: () => _showAlertDialog(context),
                  icon: const Icon(Icons.warning_amber_rounded),
                  label: const Text('Alert Dialog (警告对话框)'),
                ),
                FilledButton.tonalIcon(
                  onPressed: () => _showSimpleDialog(context),
                  icon: const Icon(Icons.account_circle),
                  label: const Text('Simple Dialog (选择账号列表)'),
                ),
                OutlinedButton.icon(
                  onPressed: () => _showFullscreenDialog(context),
                  icon: const Icon(Icons.fullscreen),
                  label: const Text('Fullscreen Dialog (全屏表单)'),
                ),
                OutlinedButton.icon(
                  onPressed: () => _showConfirmationDialog(context),
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Confirmation (删除确认)'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16.0),

          // 2. 选择器对话框 (Selective Picker Dialogs)
          _buildComponentCard(
            title: '2. 选择类对话框 (Picker & Selective Dialogs)',
            child: Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              children: [
                FilledButton.icon(
                  onPressed: () => _showDatePickerDialog(context),
                  icon: const Icon(Icons.calendar_month),
                  label: const Text('Date Picker Dialog (日期选择器)'),
                ),
                FilledButton.tonalIcon(
                  onPressed: () => _showTimePickerDialog(context),
                  icon: const Icon(Icons.access_time),
                  label: const Text('Time Picker Dialog (时间选择器)'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 1. Show Alert Dialog
  void _showAlertDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          icon: const Icon(Icons.warning_amber_rounded),
          title: const Text('重置全局设置？'),
          content: const Text(
            '此操作将恢复所有默认首选项配置，该操作无法撤销。',
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('取消'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('重置'),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  // 2. Show Simple Dialog
  void _showSimpleDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: const Text('选择登录账号'),
          children: <Widget>[
            SimpleDialogOption(
              onPressed: () => Navigator.of(context).pop(),
              child: const Row(
                children: [
                  Icon(Icons.person, size: 36.0),
                  SizedBox(width: 16.0),
                  Text('user1@gmail.com'),
                ],
              ),
            ),
            SimpleDialogOption(
              onPressed: () => Navigator.of(context).pop(),
              child: const Row(
                children: [
                  Icon(Icons.person, size: 36.0),
                  SizedBox(width: 16.0),
                  Text('user2@gmail.com'),
                ],
              ),
            ),
            SimpleDialogOption(
              onPressed: () => Navigator.of(context).pop(),
              child: const Row(
                children: [
                  Icon(Icons.add_circle_outline, size: 36.0),
                  SizedBox(width: 16.0),
                  Text('添加新账号'),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  // 3. Show Fullscreen Dialog
  void _showFullscreenDialog(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (BuildContext context) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('全屏表单对话框'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('保存', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            body: const Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      labelText: '事件名称',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 16.0),
                  TextField(
                    decoration: InputDecoration(
                      labelText: '详细备注说明',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 3,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // 4. Show Confirmation Dialog
  void _showConfirmationDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          icon: const Icon(Icons.delete_forever, color: Colors.red),
          title: const Text('确认删除项目？'),
          content: const Text('一旦删除，数据将永久从服务器移除，无法恢复。'),
          actions: <Widget>[
            TextButton(
              child: const Text('取消'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('确认删除'),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  // 5. Show Date Picker Dialog
  Future<void> _showDatePickerDialog(BuildContext context) async {
    await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2030),
    );
  }

  // 6. Show Time Picker Dialog
  Future<void> _showTimePickerDialog(BuildContext context) async {
    await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
  }
}

class DialogsCategoryScreen extends StatelessWidget {
  final Color seedColor;
  final ValueChanged<Color> onSeedColorChanged;

  const DialogsCategoryScreen({
    super.key,
    required this.seedColor,
    required this.onSeedColorChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DialogsScreen(
      seedColor: seedColor,
      onSeedColorChanged: onSeedColorChanged,
    );
  }
}
