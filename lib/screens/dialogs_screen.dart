import 'package:flutter/material.dart';
import '../widgets/alarm_form_content.dart';
import '../widgets/color_picker_content.dart';
import '../widgets/adaptive_panel.dart';

class DialogsScreen extends StatefulWidget {
  final Color seedColor;
  final ValueChanged<Color> onSeedColorChanged;

  const DialogsScreen({
    super.key,
    required this.seedColor,
    required this.onSeedColorChanged,
  });

  @override
  State<DialogsScreen> createState() => _DialogsScreenState();
}

class _DialogsScreenState extends State<DialogsScreen> {
  final GlobalKey _colorPickerButtonKey = GlobalKey();
  final LayerLink _colorPickerLink = LayerLink();

  // State tuning configurations
  bool _isDocked = true;
  String _selectedPreset = 'M3 Expressive Spring';
  Curve _selectedCurve = AppMotionTokens.scaleCurve;
  Duration _selectedDuration = AppMotionTokens.entranceDuration;

  static const List<Map<String, dynamic>> _presets = [
    {
      'name': 'M3 Emphasized',
      'curve': Cubic(0.2, 0.0, 0.0, 1.0),
      'duration': Duration(milliseconds: 400),
    },
    {
      'name': 'M3 Decelerate',
      'curve': Cubic(0.0, 0.0, 0.2, 1.0),
      'duration': Duration(milliseconds: 300),
    },
    {
      'name': 'M3 Expressive Spring',
      'curve': Curves.easeOutBack,
      'duration': Duration(milliseconds: 400),
    },
    {
      'name': 'M3 Expressive Elastic',
      'curve': Curves.elasticOut,
      'duration': Duration(milliseconds: 650),
    },
    {
      'name': 'Fluid / Linear',
      'curve': Curves.linear,
      'duration': Duration(milliseconds: 300),
    },
  ];

  void _showColorPickerPopover(BuildContext context) {
    showAdaptivePanel(
      context: context,
      desktopLayout: DesktopLayout.anchoredPopover,
      anchorKey: _colorPickerButtonKey,
      layerLink: _colorPickerLink,
      popoverHeight: 240.0,
      detents: const [0.5],
      isDraggable: false,
      isDocked: _isDocked,
      entranceDuration: _selectedDuration,
      scaleCurve: _selectedCurve,
      slideCurve: _selectedCurve,
      builder: (onClose) => ColorPickerContent(
        currentSeed: widget.seedColor,
        onColorSelected: (color) {
          widget.onSeedColorChanged(color);
        },
        onClose: onClose,
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Dialogs & Sheets',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            'Dialogs inform users about tasks and can contain critical information, require decisions, or involve multiple tasks. Sheets slide up from the bottom to show additional content.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24.0),

          // Tuning Card
          _buildComponentCard(
            title: 'Adaptive Panel Motion & Layout Settings (面板自适应与动效调试)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Customize the mobile docking style and entrance animation curve presets dynamically to test animations and configurations:\n'
                  '在线配置自适应通用面板的贴底布局和动效曲线：',
                  style: TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 16.0),
                SwitchListTile(
                  title: const Text('Docked Bottom Sheet Mode (贴底模式 / isDocked)'),
                  subtitle: const Text('When disabled, sheets display as floating cards with margins on mobile viewports.'),
                  value: _isDocked,
                  onChanged: (bool value) {
                    setState(() {
                      _isDocked = value;
                    });
                  },
                ),
                const Divider(height: 24.0),
                const Text(
                  'Entrance Transition Preset (动效曲线与时间预设):',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 8.0,
                  runSpacing: 8.0,
                  children: _presets.map((preset) {
                    final bool isSelected = _selectedPreset == preset['name'];
                    return ChoiceChip(
                      label: Text(preset['name'] as String),
                      selected: isSelected,
                      onSelected: (bool selected) {
                        if (selected) {
                          setState(() {
                            _selectedPreset = preset['name'] as String;
                            _selectedCurve = preset['curve'] as Curve;
                            _selectedDuration = preset['duration'] as Duration;
                          });
                        }
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Dialogs Card
          _buildComponentCard(
            title: 'Dialogs',
            child: Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              children: [
                FilledButton(
                  onPressed: () => _showAlertDialog(context),
                  child: const Text('Alert Dialog'),
                ),
                FilledButton.tonal(
                  onPressed: () => _showSimpleDialog(context),
                  child: const Text('Simple Dialog'),
                ),
                OutlinedButton(
                  onPressed: () => _showFullscreenDialog(context),
                  child: const Text('Fullscreen Dialog'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Bottom Sheets Card
          _buildComponentCard(
            title: 'Bottom Sheets',
            child: Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              children: [
                FilledButton(
                  onPressed: () => _showModalBottomSheet(context),
                  child: const Text('Show Modal Bottom Sheet'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Adaptive Popover Modal Card
          _buildComponentCard(
            title: 'Adaptive Popover Modal (自适应气泡/模态弹窗)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'On large screens (desktop/tablet), this launches a centered popover overlay card. '
                  'On smaller直板手机 screens (width <= 600), it transitions dynamically to a full-screen modal page with Cancel/Save headers:\n'
                  '在大屏设备上呈现为定宽小窗口气泡，在窄屏手机上自适应切换为全屏模态页面，非常适用于新建闹钟等表单输入场景。',
                  style: TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 16.0),
                FilledButton.icon(
                  onPressed: () => _showAdaptiveAlarmModal(context),
                  icon: const Icon(Icons.alarm_add),
                  label: const Text('Add Alarm (新建闹钟)'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // iOS-style Adaptive Bottom Sheet Card
          _buildComponentCard(
            title: 'iOS-Style Adaptive Sheets (iOS 贴底与大屏适配抽屉)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'On mobile/narrow width screens (width <= 600), this slides up as a bottom sheet. '
                  'On wide screens (width > 600), it transitions dynamically into a centered modal card. '
                  'We support adjustable snapping detents and fixed configurations:\n'
                  '自适应适配抽屉，大屏端自适应切换为居中大面板。支持拖拽弹性停靠，高度限制，以及全屏不可调节的配置。',
                  style: TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 16.0),
                Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  children: [
                    FilledButton.icon(
                      onPressed: () => _showAdaptiveIOSSheet(context),
                      icon: const Icon(Icons.alarm_add),
                      label: const Text('Create Alarm (iOS Adaptive Sheet)'),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: () => _showSnappingListSheet(context),
                      icon: const Icon(Icons.swap_vert),
                      label: const Text('Draggable List (Medium/Large Only)'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => _showFixedFullscreenListSheet(context),
                      icon: const Icon(Icons.fullscreen),
                      label: const Text('Fixed Fullscreen List (No Resize)'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // iOS-style Anchored Popover Color Picker Card
          _buildComponentCard(
            title: 'iOS-Style Anchored Popovers (iOS 气泡浮层与背景交互)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'On mobile/narrow width screens (width <= 600), this slides up as a bottom sheet. '
                  'On wide screens (width > 600), it behaves as an anchored popover follow widget with NO dimming barrier. '
                  'You can directly interact with the background page elements while the popover remains open:\n'
                  '大屏上呈现在触发按钮正下方的随手气泡浮层，没有灰色遮罩背景，可以直接穿透点击操作背景页面（更改主题色时背景组件同步实时更新）；手机上自适应降级为常规贴底面板。',
                  style: TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 16.0),
                CompositedTransformTarget(
                  link: _colorPickerLink,
                  child: FilledButton.icon(
                    key: _colorPickerButtonKey,
                    onPressed: () => _showColorPickerPopover(context),
                    icon: const Icon(Icons.palette_outlined),
                    label: const Text('Pick Color (iOS Popover)'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Unified Adaptive Panel API Guide Card
          _buildComponentCard(
            title: 'Unified Adaptive Panel API & Usage Guide (自适应通用面板接口指南)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'We have unified the snapping bottom sheet, centered modal dialog, and anchored popover into a single reusable layout engine. Developers can invoke it via a single static call `showAdaptivePanel`:\n'
                  '已将贴底抽屉、居中大面板、气泡浮层合并为一套自适应方案，统一使用 `showAdaptivePanel` 函数发起调用：',
                  style: TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 12.0),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Text(
                    'void showAdaptivePanel({\n'
                    '  required BuildContext context,\n'
                    '  required Widget Function(VoidCallback onClose) builder,\n'
                    '  List<double> detents = const [0.5, 0.88, 1.0], // Snapping levels (mobile)\n'
                    '  bool isDraggable = true, // Drag gesture resizing (mobile)\n'
                    '  DesktopLayout desktopLayout = DesktopLayout.centeredDialog, // centeredDialog / anchoredPopover\n'
                    '  GlobalKey? anchorKey, // Trigger button GlobalKey (for popover orientation)\n'
                    '  LayerLink? layerLink, // CompositedTransform link (for popover scroll follow)\n'
                    '  double popoverHeight = 240.0, // Anchored card dimensions\n'
                    '  bool isDocked = true, // Docked bottom sheet vs. floating card (mobile)\n'
                    '});',
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 12.0,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(height: 12.0),
                const Text(
                  'Example Usage (Centered Dialog Mode):\n'
                  '双端适配居中大面板调用示例：',
                  style: TextStyle(fontSize: 12.0, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4.0),
                Container(
                  padding: const EdgeInsets.all(12.0),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Text(
                    'showAdaptivePanel(\n'
                    '  context: context,\n'
                    '  desktopLayout: DesktopLayout.centeredDialog,\n'
                    '  builder: (onClose) => AlarmFormContent(onCancel: onClose),\n'
                    ');',
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 12.0,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(height: 12.0),
                const Text(
                  'Example Usage (Anchored Popover Mode):\n'
                  '大屏气泡浮层（带背景点击穿透交互与自动方向调整）调用示例：',
                  style: TextStyle(fontSize: 12.0, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4.0),
                Container(
                  padding: const EdgeInsets.all(12.0),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Text(
                    'showAdaptivePanel(\n'
                    '  context: context,\n'
                    '  desktopLayout: DesktopLayout.anchoredPopover,\n'
                    '  anchorKey: buttonGlobalKey,\n'
                    '  layerLink: buttonLayerLink,\n'
                    '  builder: (onClose) => ColorPicker(onClose: onClose),\n'
                    ');',
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 12.0,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 120.0),
        ],
      ),
    );
  }

  // Show Alert Dialog
  void _showAlertDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          icon: const Icon(Icons.warning_amber_rounded),
          title: const Text('Reset settings?'),
          content: const Text(
            'This will reset all your application preferences to default. This action cannot be undone.',
          ),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Reset'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  // Show Simple Dialog
  void _showSimpleDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: const Text('Select account'),
          children: <Widget>[
            SimpleDialogOption(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Row(
                children: [
                  Icon(Icons.person, size: 36.0),
                  SizedBox(width: 16.0),
                  Text('user1@gmail.com'),
                ],
              ),
            ),
            SimpleDialogOption(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Row(
                children: [
                  Icon(Icons.person, size: 36.0),
                  SizedBox(width: 16.0),
                  Text('user2@gmail.com'),
                ],
              ),
            ),
            SimpleDialogOption(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Row(
                children: [
                  Icon(Icons.add, size: 36.0),
                  SizedBox(width: 16.0),
                  Text('Add new account'),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  // Show Fullscreen Dialog
  void _showFullscreenDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      useSafeArea: false,
      builder: (BuildContext context) {
        return Dialog.fullscreen(
          child: Scaffold(
            appBar: AppBar(
              title: const Text('Fullscreen Dialog'),
              leading: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('SAVE'),
                ),
              ],
            ),
            body: const Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Event Title',
                      border: UnderlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // Show Modal Bottom Sheet
  void _showModalBottomSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
          height: 250,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Text('This is an M3 Bottom Sheet'),
                const SizedBox(height: 16.0),
                ElevatedButton(
                  child: const Text('Close Bottom Sheet'),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Show Adaptive Alarm Modal
  void _showAdaptiveAlarmModal(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Dismiss adaptive modal',
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (BuildContext buildContext, Animation<double> animation, Animation<double> secondaryAnimation) {
        final isLarge = MediaQuery.of(context).size.width > 600;
        if (isLarge) {
          // Centered Popover style
          return Center(
            child: Hero(
              tag: 'alarm_modal',
              child: Card(
                elevation: 12,
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Container(
                  width: 420,
                  height: 520,
                  color: Theme.of(context).colorScheme.surface,
                  child: const _AlarmFormContent(isPopover: true),
                ),
              ),
            ),
          );
        } else {
          // Full Screen modal
          return Scaffold(
            appBar: AppBar(
              leading: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
              title: const Text('New Alarm / 新建闹钟'),
              actions: [
                TextButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Alarm saved successfully!')),
                    );
                    Navigator.pop(context);
                  },
                  child: const Text('Save', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            body: const SafeArea(
              child: _AlarmFormContent(isPopover: false),
            ),
          );
        }
      },
    );
  }

  void _showAdaptiveIOSSheet(BuildContext context) {
    showAdaptivePanel(
      context: context,
      detents: const [0.5, 0.88, 1.0],
      isDraggable: true,
      desktopLayout: DesktopLayout.centeredDialog,
      isDocked: _isDocked,
      entranceDuration: _selectedDuration,
      scaleCurve: _selectedCurve,
      slideCurve: _selectedCurve,
      builder: (onClose) => AlarmFormContent(
        onCancel: onClose,
        onSave: (data) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Alarm saved: ${data['time']} ("${data['label']}") snooze: ${data['snooze']}',
              ),
            ),
          );
          onClose();
        },
      ),
    );
  }

  void _showSnappingListSheet(BuildContext context) {
    showAdaptivePanel(
      context: context,
      detents: const [0.5, 0.88],
      isDraggable: true,
      desktopLayout: DesktopLayout.centeredDialog,
      isDocked: _isDocked,
      entranceDuration: _selectedDuration,
      scaleCurve: _selectedCurve,
      slideCurve: _selectedCurve,
      builder: (onClose) => _RepeatingListContent(
        title: 'Draggable List (M/L)',
        onCancel: onClose,
        onSave: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Draggable List saved successfully!')),
          );
          onClose();
        },
      ),
    );
  }

  void _showFixedFullscreenListSheet(BuildContext context) {
    showAdaptivePanel(
      context: context,
      detents: const [1.0],
      isDraggable: false,
      desktopLayout: DesktopLayout.centeredDialog,
      isDocked: _isDocked,
      entranceDuration: _selectedDuration,
      scaleCurve: _selectedCurve,
      slideCurve: _selectedCurve,
      builder: (onClose) => _RepeatingListContent(
        title: 'Fixed Fullscreen List',
        onCancel: onClose,
        onSave: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Fixed Fullscreen List saved successfully!')),
          );
          onClose();
        },
      ),
    );
  }

  Widget _buildComponentCard({required String title, required Widget child}) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: Theme.of(context).colorScheme.outlineVariant,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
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
}

class _AlarmFormContent extends StatefulWidget {
  final bool isPopover;
  const _AlarmFormContent({required this.isPopover});

  @override
  State<_AlarmFormContent> createState() => _AlarmFormContentState();
}

class _AlarmFormContentState extends State<_AlarmFormContent> {
  TimeOfDay _time = const TimeOfDay(hour: 7, minute: 0);
  bool _repeatMon = true;
  bool _repeatTue = true;
  bool _repeatWed = true;
  bool _repeatThu = true;
  bool _repeatFri = true;
  bool _repeatSat = false;
  bool _repeatSun = false;
  String _label = 'Wake Up';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    Widget content = SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Time selector
          Text('Time / 时间', style: theme.textTheme.titleSmall),
          const SizedBox(height: 8.0),
          InkWell(
            onTap: () async {
              final picked = await showTimePicker(context: context, initialTime: _time);
              if (picked != null) {
                setState(() => _time = picked);
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              decoration: BoxDecoration(
                border: Border.all(color: theme.colorScheme.outlineVariant),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _time.format(context),
                    style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const Icon(Icons.access_time),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24.0),

          // Label
          Text('Alarm Label / 闹钟标签', style: theme.textTheme.titleSmall),
          const SizedBox(height: 8.0),
          TextField(
            decoration: const InputDecoration(
              hintText: 'e.g. Work, Gym',
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            ),
            controller: TextEditingController(text: _label)..selection = TextSelection.collapsed(offset: _label.length),
            onChanged: (val) => _label = val,
          ),
          const SizedBox(height: 24.0),

          // Repeat weekdays
          Text('Repeat / 重复', style: theme.textTheme.titleSmall),
          const SizedBox(height: 8.0),
          Wrap(
            spacing: 6.0,
            children: [
              _buildDayChip('M', _repeatMon, (v) => setState(() => _repeatMon = v)),
              _buildDayChip('T', _repeatTue, (v) => setState(() => _repeatTue = v)),
              _buildDayChip('W', _repeatWed, (v) => setState(() => _repeatWed = v)),
              _buildDayChip('T', _repeatThu, (v) => setState(() => _repeatThu = v)),
              _buildDayChip('F', _repeatFri, (v) => setState(() => _repeatFri = v)),
              _buildDayChip('S', _repeatSat, (v) => setState(() => _repeatSat = v)),
              _buildDayChip('S', _repeatSun, (v) => setState(() => _repeatSun = v)),
            ],
          ),
        ],
      ),
    );

    if (widget.isPopover) {
      return Column(
        children: [
          AppBar(
            elevation: 0,
            title: const Text('New Alarm / 新建闹钟'),
            automaticallyImplyLeading: false,
            actions: [
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          Expanded(child: content),
          Divider(height: 1, color: theme.colorScheme.outlineVariant),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 8.0),
                FilledButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Alarm saved successfully!')),
                    );
                    Navigator.pop(context);
                  },
                  child: const Text('Save'),
                ),
              ],
            ),
          )
        ],
      );
    }

    return content;
  }

  Widget _buildDayChip(String label, bool isSelected, ValueChanged<bool> onChanged) {
    final theme = Theme.of(context);
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: onChanged,
      selectedColor: theme.colorScheme.primaryContainer,
      labelStyle: TextStyle(
        color: isSelected ? theme.colorScheme.onPrimaryContainer : theme.colorScheme.onSurface,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class _RepeatingListContent extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onSave;
  final String title;

  const _RepeatingListContent({
    required this.onCancel,
    required this.onSave,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: Colors.transparent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppBar(
            elevation: 0,
            scrolledUnderElevation: 0,
            backgroundColor: Colors.transparent,
            centerTitle: true,
            leading: IconButton(
              onPressed: onCancel,
              icon: const Icon(Icons.close),
              color: theme.colorScheme.error,
              tooltip: 'Cancel',
            ),
            title: Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
            actions: [
              IconButton(
                onPressed: onSave,
                icon: const Icon(Icons.check),
                color: theme.colorScheme.primary,
                tooltip: 'Save',
              ),
            ],
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.builder(
              itemCount: 50,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: theme.colorScheme.primaryContainer,
                    child: Text(
                      '${index + 1}',
                      style: TextStyle(
                        color: theme.colorScheme.onPrimaryContainer,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text('Repeating Item #${index + 1}'),
                  subtitle: Text('This is demo item number ${index + 1} in the list.'),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  onTap: () {},
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
