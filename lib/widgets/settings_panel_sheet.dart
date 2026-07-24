import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';

/// Full Featured Global Settings Panel Sheet (Docked Bottom Sheet).
/// Converted to StatefulWidget to ensure 100% instant UI response on switch & slider taps!
class SettingsPanelSheet extends StatefulWidget {
  final bool isDark;
  final Color seedColor;
  final ColorSystemType systemType;
  final bool showPerformanceOverlay;
  final double textScaleFactor;
  final double uiDensity;
  final VoidCallback onOpenEditClassifications;

  final ValueChanged<bool> onDarkChanged;
  final ValueChanged<Color> onSeedColorChanged;
  final ValueChanged<ColorSystemType> onSystemTypeChanged;
  final ValueChanged<bool> onPerformanceOverlayChanged;
  final ValueChanged<double> onTextScaleFactorChanged;
  final ValueChanged<double> onUiDensityChanged;

  const SettingsPanelSheet({
    super.key,
    required this.isDark,
    required this.seedColor,
    required this.systemType,
    required this.showPerformanceOverlay,
    required this.textScaleFactor,
    required this.uiDensity,
    required this.onOpenEditClassifications,
    required this.onDarkChanged,
    required this.onSeedColorChanged,
    required this.onSystemTypeChanged,
    required this.onPerformanceOverlayChanged,
    required this.onTextScaleFactorChanged,
    required this.onUiDensityChanged,
  });

  @override
  State<SettingsPanelSheet> createState() => _SettingsPanelSheetState();
}

class _SettingsPanelSheetState extends State<SettingsPanelSheet> {
  late bool _isDark;
  late Color _seedColor;
  late ColorSystemType _systemType;
  late bool _showPerformanceOverlay;
  late double _textScaleFactor;
  late double _uiDensity;

  static const MethodChannel _settingsChannel =
      MethodChannel('com.example.m3_demo_app/system_settings');

  static const List<Map<String, dynamic>> _seedColors = [
    {'name': 'Deep Purple', 'color': Colors.deepPurple},
    {'name': 'Teal', 'color': Colors.teal},
    {'name': 'Amber', 'color': Colors.amber},
    {'name': 'Blue', 'color': Colors.blue},
    {'name': 'Emerald', 'color': Colors.green},
    {'name': 'Crimson', 'color': Colors.red},
    {'name': 'Rose', 'color': Colors.pink},
  ];

  @override
  void initState() {
    super.initState();
    _isDark = widget.isDark;
    _seedColor = widget.seedColor;
    _systemType = widget.systemType;
    _showPerformanceOverlay = widget.showPerformanceOverlay;
    _textScaleFactor = widget.textScaleFactor;
    _uiDensity = widget.uiDensity;
  }

  @override
  void didUpdateWidget(covariant SettingsPanelSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isDark != widget.isDark) _isDark = widget.isDark;
    if (oldWidget.seedColor != widget.seedColor) _seedColor = widget.seedColor;
    if (oldWidget.systemType != widget.systemType) _systemType = widget.systemType;
    if (oldWidget.showPerformanceOverlay != widget.showPerformanceOverlay) {
      _showPerformanceOverlay = widget.showPerformanceOverlay;
    }
    if (oldWidget.textScaleFactor != widget.textScaleFactor) {
      _textScaleFactor = widget.textScaleFactor;
    }
    if (oldWidget.uiDensity != widget.uiDensity) _uiDensity = widget.uiDensity;
  }

  Future<void> _openAndroidDisplaySettings() async {
    try {
      await _settingsChannel.invokeMethod('openDisplaySettings');
    } catch (_) {
      // Platform fallback gracefully
    }
  }

  Future<void> _openAndroidAccessibilitySettings() async {
    try {
      await _settingsChannel.invokeMethod('openAccessibilitySettings');
    } catch (_) {
      // Platform fallback gracefully
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Android 原生系统能力直调
          Container(
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(16.0),
              border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.5)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.android, color: colorScheme.primary),
                    const SizedBox(width: 8.0),
                    Text(
                      'Android 系统原生显示与字体能力',
                      style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 6.0),
                Text(
                  '直接调起 Android 系统 Settings 原生 Intent，修改系统级字体缩放与显示密度：',
                  style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: 10.0),
                Wrap(
                  spacing: 8.0,
                  runSpacing: 8.0,
                  children: [
                    FilledButton.icon(
                      onPressed: _openAndroidDisplaySettings,
                      icon: const Icon(Icons.settings_display, size: 18),
                      label: const Text('系统显示设置 (Display)'),
                    ),
                    OutlinedButton.icon(
                      onPressed: _openAndroidAccessibilitySettings,
                      icon: const Icon(Icons.accessibility_new, size: 18),
                      label: const Text('无障碍字体设置 (Accessibility)'),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16.0),

          // 2. 性能与帧率常驻浮层 (Performance & FPS Overlay)
          SwitchListTile(
            secondary: Icon(Icons.speed, color: colorScheme.primary),
            title: const Text('常驻性能与帧率浮层 (FPS Meter)', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('画面右上角常驻显示 FPS、帧耗时与 3D 矩阵开销'),
            value: _showPerformanceOverlay,
            onChanged: (val) {
              setState(() {
                _showPerformanceOverlay = val;
              });
              Future.delayed(const Duration(milliseconds: 300), () {
                if (mounted) widget.onPerformanceOverlayChanged(val);
              });
            },
          ),

          const Divider(),

          // 3. 深色模式 (Dark Theme Switch)
          SwitchListTile(
            secondary: Icon(_isDark ? Icons.dark_mode : Icons.light_mode, color: colorScheme.secondary),
            title: const Text('深色模式 (Dark Theme)', style: TextStyle(fontWeight: FontWeight.bold)),
            value: _isDark,
            onChanged: (val) {
              setState(() {
                _isDark = val;
              });
              Future.delayed(const Duration(milliseconds: 300), () {
                if (mounted) widget.onDarkChanged(val);
              });
            },
          ),

          const Divider(),

          // 4. 动态吸色 (Dynamic Seed Theme)
          SwitchListTile(
            secondary: Icon(
              _systemType == ColorSystemType.dynamicSeed ? Icons.palette_outlined : Icons.palette,
              color: colorScheme.secondary,
            ),
            title: const Text('动态吸色 (M3 Dynamic Seed)', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(
              _systemType == ColorSystemType.dynamicSeed ? 'Material 3 算法提取色调' : 'Figma 静态 Token 映射',
              style: theme.textTheme.bodySmall,
            ),
            value: _systemType == ColorSystemType.dynamicSeed,
            onChanged: (val) {
              final newType = val ? ColorSystemType.dynamicSeed : ColorSystemType.brand;
              setState(() {
                _systemType = newType;
              });
              Future.delayed(const Duration(milliseconds: 300), () {
                if (mounted) widget.onSystemTypeChanged(newType);
              });
            },
          ),

          const Divider(),

          // 5. 主题选色 (Seed Color Selector)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '主题主色调 (Seed Palette):',
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8.0),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _seedColors.map((c) {
                      final color = c['color'] as Color;
                      final isSelected = _seedColor.value == color.value;
                      return Padding(
                        padding: const EdgeInsets.only(right: 10.0),
                        child: ChoiceChip(
                          selected: isSelected,
                          label: Text(c['name'] as String),
                          avatar: CircleAvatar(backgroundColor: color, radius: 8.0),
                          onSelected: (selected) {
                            if (selected) {
                              setState(() {
                                _seedColor = color;
                              });
                              Future.delayed(const Duration(milliseconds: 300), () {
                                if (mounted) widget.onSeedColorChanged(color);
                              });
                            }
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),

          const Divider(),

          // 6. 应用内字体大小预览调节 (Font Size / Text Scale Factor)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.text_fields, size: 20, color: colorScheme.primary),
                        const SizedBox(width: 8.0),
                        Text(
                          '应用内字体调节 (Text Scale): ${_textScaleFactor.toStringAsFixed(2)}x',
                          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _textScaleFactor = 1.0;
                        });
                        Future.delayed(const Duration(milliseconds: 300), () {
                          if (mounted) widget.onTextScaleFactorChanged(1.0);
                        });
                      },
                      child: const Text('重置 1.0x'),
                    ),
                  ],
                ),
                Slider(
                  value: _textScaleFactor,
                  min: 0.85,
                  max: 1.30,
                  divisions: 9,
                  label: '${_textScaleFactor.toStringAsFixed(2)}x',
                  onChanged: (val) {
                    setState(() {
                      _textScaleFactor = val;
                    });
                  },
                  onChangeEnd: (val) {
                    widget.onTextScaleFactorChanged(val);
                  },
                ),
              ],
            ),
          ),

          const Divider(),

          // 7. 应用内显示大小预览调节 (Display Size / Density)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.aspect_ratio, size: 20, color: colorScheme.primary),
                        const SizedBox(width: 8.0),
                        Text(
                          '应用内显示密度 (UI Density): ${_uiDensity.toStringAsFixed(1)}',
                          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _uiDensity = 0.0;
                        });
                        Future.delayed(const Duration(milliseconds: 300), () {
                          if (mounted) widget.onUiDensityChanged(0.0);
                        });
                      },
                      child: const Text('重置 0.0'),
                    ),
                  ],
                ),
                Slider(
                  value: _uiDensity,
                  min: -2.0,
                  max: 2.0,
                  divisions: 8,
                  label: _uiDensity.toStringAsFixed(1),
                  onChanged: (val) {
                    setState(() {
                      _uiDensity = val;
                    });
                  },
                  onChangeEnd: (val) {
                    widget.onUiDensityChanged(val);
                  },
                ),
              ],
            ),
          ),

          const Divider(),

          // 8. 编辑页面分类数据入口
          ListTile(
            leading: Icon(Icons.edit_note, color: colorScheme.primary),
            title: const Text('编辑页面分类数据', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('自定义并保存每个页签的批次与组件/模式类型'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.of(context).maybePop();
              widget.onOpenEditClassifications();
            },
          ),
        ],
      ),
    );
  }
}
