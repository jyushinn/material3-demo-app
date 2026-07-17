import 'package:flutter/material.dart';

/// Predefined device density profiles for user quick selection
class DeviceProfile {
  final String name;
  final double dpr;
  final int dpi;
  final String densityGroup;
  final String resolution;

  const DeviceProfile({
    required this.name,
    required this.dpr,
    required this.dpi,
    required this.densityGroup,
    required this.resolution,
  });
}

const List<DeviceProfile> kDeviceProfiles = [
  DeviceProfile(
    name: 'Standard Baseline (mdpi)',
    dpr: 1.0,
    dpi: 160,
    densityGroup: 'mdpi (1.0x)',
    resolution: '480 × 800',
  ),
  DeviceProfile(
    name: 'Mid-range Phone (hdpi)',
    dpr: 1.5,
    dpi: 240,
    densityGroup: 'hdpi (1.5x)',
    resolution: '720 × 1280',
  ),
  DeviceProfile(
    name: 'High Density (xhdpi)',
    dpr: 2.0,
    dpi: 320,
    densityGroup: 'xhdpi (2.0x)',
    resolution: '1080 × 1920',
  ),
  DeviceProfile(
    name: 'Flagship Phone (xxhdpi)',
    dpr: 3.0,
    dpi: 480,
    densityGroup: 'xxhdpi (3.0x)',
    resolution: '1080 × 2400',
  ),
  DeviceProfile(
    name: 'Ultra HD Display (xxxhdpi)',
    dpr: 4.0,
    dpi: 640,
    densityGroup: 'xxxhdpi (4.0x)',
    resolution: '1440 × 3200',
  ),
];

enum PreviewElementType {
  box,
  button,
  typography,
  card,
}

class PxVsDpScreen extends StatefulWidget {
  const PxVsDpScreen({super.key});

  @override
  State<PxVsDpScreen> createState() => _PxVsDpScreenState();
}

class _PxVsDpScreenState extends State<PxVsDpScreen> {
  double _inputValue = 100.0;
  double _selectedDpr = 3.0; // Default to xxhdpi 3.0x
  PreviewElementType _selectedElementType = PreviewElementType.box;

  DeviceProfile get _currentProfile {
    return kDeviceProfiles.firstWhere(
      (p) => (p.dpr - _selectedDpr).abs() < 0.1,
      orElse: () => DeviceProfile(
        name: 'Custom Density',
        dpr: _selectedDpr,
        dpi: (_selectedDpr * 160).round(),
        densityGroup: '${_selectedDpr.toStringAsFixed(1)}x Custom',
        resolution: 'Custom Screen',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildConceptExplainerCard(theme, colorScheme),
            const SizedBox(height: 16.0),
            _buildControlsCard(theme, colorScheme),
            const SizedBox(height: 16.0),
            _buildFormulaCard(theme, colorScheme),
            const SizedBox(height: 24.0),
            _buildVisualComparisonHeader(theme, colorScheme),
            const SizedBox(height: 12.0),
            _buildDualDeviceCanvas(theme, colorScheme),
            const SizedBox(height: 32.0),
          ],
        ),
      ),
    );
  }

  /// 1. Educational Explainer Card
  Widget _buildConceptExplainerCard(ThemeData theme, ColorScheme colorScheme) {
    return Card(
      elevation: 0,
      color: colorScheme.surfaceContainerHigh,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.lightbulb_outline, color: colorScheme.primary, size: 28),
                const SizedBox(width: 12.0),
                Expanded(
                  child: Text(
                    'PX vs DP 核心原理解析',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12.0),
            Text(
              '在移动 UI 开发中，物理像素 (PX) 与 密度无关像素 (DP / DIP) 的选择直接影响应用在不同设备上的物理视觉尺寸。',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16.0),
            Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              children: [
                _buildConceptChip(
                  theme,
                  colorScheme,
                  title: 'PX (Pixel)',
                  subtitle: '物理像素点',
                  desc: '屏幕上的实体发光二极管/点阵。在高 PPI 屏幕上物理点更小。若 UI 直接使用 PX，高分屏上元素会被“急剧微缩”。',
                  accentColor: colorScheme.error,
                ),
                _buildConceptChip(
                  theme,
                  colorScheme,
                  title: 'DP / DIP (Density-Independent Pixel)',
                  subtitle: '密度无关逻辑像素',
                  desc: '基于 160 dpi 基准屏（1dp = 1px）的逻辑单位。底层按 DPR 自动拉伸物理像素，保证在任意精细度的设备上拥有恒定的物理视觉大小与触摸区。',
                  accentColor: colorScheme.primary,
                ),
              ],
            ),
            const SizedBox(height: 20.0),
            Text(
              'Android 屏幕密度等级基准速查表 (Baseline 160 dpi = 1.0x)：',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 10.0),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: kDeviceProfiles.map((profile) {
                  final isSelected = (profile.dpr - _selectedDpr).abs() < 0.1;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      selected: isSelected,
                      label: Text('${profile.densityGroup} • ${profile.dpi} dpi'),
                      onSelected: (_) {
                        setState(() {
                          _selectedDpr = profile.dpr;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConceptChip(
    ThemeData theme,
    ColorScheme colorScheme, {
    required String title,
    required String subtitle,
    required String desc,
    required Color accentColor,
  }) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(14.0),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: accentColor.withOpacity(0.4), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: accentColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: accentColor,
                  ),
                ),
              ),
            ],
          ),
          Text(
            subtitle,
            style: theme.textTheme.labelMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8.0),
          Text(
            desc,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }

  /// 2. Interactive Controls Card
  Widget _buildControlsCard(ThemeData theme, ColorScheme colorScheme) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '演示控制面板 (Interactive Control Panel)',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16.0),
            // Slider for numerical dimension
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '设计稿给定数值 N: ${_inputValue.round()}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Slider(
                        value: _inputValue,
                        min: 20.0,
                        max: 200.0,
                        divisions: 36,
                        label: '${_inputValue.round()}',
                        onChanged: (val) {
                          setState(() {
                            _inputValue = val;
                          });
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16.0),
                // DPR selector slider
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '设备像素比 (DPR): ${_selectedDpr.toStringAsFixed(1)}x',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Slider(
                        value: _selectedDpr,
                        min: 1.0,
                        max: 4.0,
                        divisions: 6, // 1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0
                        label: '${_selectedDpr.toStringAsFixed(1)}x',
                        onChanged: (val) {
                          setState(() {
                            _selectedDpr = val;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12.0),
            Text(
              '对比测试控件类型：',
              style: theme.textTheme.labelLarge?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8.0),
            SegmentedButton<PreviewElementType>(
              segments: const [
                ButtonSegment(
                  value: PreviewElementType.box,
                  icon: Icon(Icons.check_box_outline_blank),
                  label: Text('基础方块'),
                ),
                ButtonSegment(
                  value: PreviewElementType.button,
                  icon: Icon(Icons.smart_button),
                  label: Text('M3 按钮'),
                ),
                ButtonSegment(
                  value: PreviewElementType.typography,
                  icon: Icon(Icons.text_format),
                  label: Text('文本字号'),
                ),
                ButtonSegment(
                  value: PreviewElementType.card,
                  icon: Icon(Icons.style),
                  label: Text('卡片 Padding'),
                ),
              ],
              selected: {_selectedElementType},
              onSelectionChanged: (set) {
                setState(() {
                  _selectedElementType = set.first;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  /// 3. Formula Card
  Widget _buildFormulaCard(ThemeData theme, ColorScheme colorScheme) {
    final n = _inputValue.round();
    final dpr = _selectedDpr;
    final pxInDpMode = (n * dpr).round();
    final dpInPxMode = (n / dpr).toStringAsFixed(1);

    return Card(
      elevation: 0,
      color: colorScheme.secondaryContainer.withOpacity(0.4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
        side: BorderSide(color: colorScheme.secondary.withOpacity(0.3)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(Icons.functions, color: colorScheme.secondary, size: 28),
            const SizedBox(width: 12.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '当前模拟屏动态换算结果 (${_currentProfile.densityGroup}, DPR = $dpr)：',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(height: 6.0),
                  RichText(
                    text: TextSpan(
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSecondaryContainer,
                      ),
                      children: [
                        const TextSpan(text: '当设计给出 '),
                        TextSpan(
                          text: '$n dp',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(text: ' 时 ➔ 实际渲染发光物理像素 = $n × $dpr = '),
                        TextSpan(
                          text: '$pxInDpMode px',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: colorScheme.primary,
                          ),
                        ),
                        const TextSpan(text: '（按比例扩展，物理视觉尺寸保持一致）\n'),
                        const TextSpan(text: '当设计误给 '),
                        TextSpan(
                          text: '$n px',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(text: ' 时 ➔ 在 Flutter/Android 逻辑渲染中相当于仅 '),
                        TextSpan(
                          text: '$dpInPxMode dp',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: colorScheme.error,
                          ),
                        ),
                        TextSpan(text: '（高分屏上缩小为原来的 1/$dpr！）'),
                      ],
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

  Widget _buildVisualComparisonHeader(ThemeData theme, ColorScheme colorScheme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '同屏视觉渲染效果对比 Demo Showcase',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Chip(
          avatar: const Icon(Icons.devices, size: 16),
          label: Text('模拟设备: ${_currentProfile.name} (${_currentProfile.resolution})'),
        ),
      ],
    );
  }

  /// 4. Dual Device Frame Canvas
  Widget _buildDualDeviceCanvas(ThemeData theme, ColorScheme colorScheme) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 700;
        final leftCard = _buildDevicePreviewFrame(
          theme,
          colorScheme,
          isPxMode: true,
          title: '❌ 设计图若直接使用 PX 数值 ($n px)',
          subtitle: '在高 DPR 设备上未放大学素，控件急剧变小',
          headerColor: colorScheme.error,
        );

        final rightCard = _buildDevicePreviewFrame(
          theme,
          colorScheme,
          isPxMode: false,
          title: '✅ 设计图使用 DP / DIP 数值 ($n dp)',
          subtitle: '系统按 DPR 自动换算，保持标准物理尺寸与触摸按压区',
          headerColor: colorScheme.primary,
        );

        if (isMobile) {
          return Column(
            children: [
              leftCard,
              const SizedBox(height: 16.0),
              rightCard,
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: leftCard),
            const SizedBox(width: 16.0),
            Expanded(child: rightCard),
          ],
        );
      },
    );
  }

  int get n => _inputValue.round();

  Widget _buildDevicePreviewFrame(
    ThemeData theme,
    ColorScheme colorScheme, {
    required bool isPxMode,
    required String title,
    required String subtitle,
    required Color headerColor,
  }) {
    // In PX Mode, visual logical size shrinks proportionally to (n / _selectedDpr).
    // In DP Mode, visual logical size stays (n).
    final double logicalRenderSize = isPxMode ? (_inputValue / _selectedDpr) : _inputValue;

    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
        side: BorderSide(color: headerColor.withOpacity(0.5), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: headerColor.withOpacity(0.12),
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: headerColor,
                  ),
                ),
                const SizedBox(height: 2.0),
                Text(
                  subtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 320,
            color: colorScheme.surfaceContainerLowest,
            padding: const EdgeInsets.all(16.0),
            child: Stack(
              children: [
                // Simulated Screen Grid lines
                Positioned.fill(
                  child: CustomPaint(
                    painter: GridPainter(color: colorScheme.outlineVariant.withOpacity(0.3)),
                  ),
                ),
                Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _renderTestedElement(
                          theme,
                          colorScheme,
                          logicalSize: logicalRenderSize,
                          isPxMode: isPxMode,
                        ),
                        const SizedBox(height: 16.0),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            isPxMode
                                ? '逻辑宽度: ${logicalRenderSize.toStringAsFixed(1)} dp\n(屏幕物理占用: $n px)'
                                : '逻辑宽度: ${logicalRenderSize.toStringAsFixed(1)} dp\n(屏幕物理占用: ${(n * _selectedDpr).round()} px)',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.labelMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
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
    );
  }

  Widget _renderTestedElement(
    ThemeData theme,
    ColorScheme colorScheme, {
    required double logicalSize,
    required bool isPxMode,
  }) {
    final elementColor = isPxMode ? colorScheme.error : colorScheme.primary;

    switch (_selectedElementType) {
      case PreviewElementType.box:
        return Container(
          width: logicalSize,
          height: logicalSize,
          decoration: BoxDecoration(
            color: elementColor.withOpacity(0.2),
            border: Border.all(color: elementColor, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: Text(
            '${logicalSize.round()}dp',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: (logicalSize / 4).clamp(10.0, 24.0),
              color: elementColor,
            ),
          ),
        );

      case PreviewElementType.button:
        return SizedBox(
          width: logicalSize.clamp(40.0, 300.0),
          height: (logicalSize * 0.45).clamp(24.0, 64.0),
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: elementColor,
              foregroundColor: colorScheme.onPrimary,
              padding: EdgeInsets.zero,
            ),
            onPressed: () {},
            icon: Icon(
              Icons.touch_app,
              size: (logicalSize * 0.2).clamp(12.0, 24.0),
            ),
            label: Text(
              'Tap Area',
              style: TextStyle(
                fontSize: (logicalSize * 0.15).clamp(8.0, 16.0),
              ),
            ),
          ),
        );

      case PreviewElementType.typography:
        final fontSize = logicalSize.clamp(8.0, 48.0);
        return Column(
          children: [
            Text(
              'Typography Text',
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
            Text(
              'Font Size: ${fontSize.toStringAsFixed(1)} pt/dp',
              style: theme.textTheme.labelSmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        );

      case PreviewElementType.card:
        final paddingVal = (logicalSize * 0.2).clamp(2.0, 32.0);
        return Card(
          color: elementColor.withOpacity(0.15),
          shape: RoundedRectangleBorder(
            side: BorderSide(color: elementColor),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: EdgeInsets.all(paddingVal),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.info, color: elementColor, size: paddingVal * 1.5 + 10),
                const SizedBox(width: 8),
                Text(
                  'Card Padding: ${paddingVal.toStringAsFixed(1)}dp',
                  style: TextStyle(
                    fontSize: (paddingVal * 0.8 + 8).clamp(9.0, 16.0),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        );
    }
  }
}

class GridPainter extends CustomPainter {
  final Color color;
  const GridPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.0;

    const double step = 20.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant GridPainter oldDelegate) => oldDelegate.color != color;
}
