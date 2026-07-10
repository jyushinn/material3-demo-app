import 'package:flutter/material.dart';
import 'package:m3e_core/m3e_core.dart';

class DesignSystemScreen extends StatelessWidget {
  const DesignSystemScreen({super.key});

  String _colorToHex(Color color) {
    return '#${color.value.toRadixString(16).substring(2).toUpperCase()}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    final colorRoles = [
      {'name': 'Primary', 'color': colorScheme.primary, 'onColor': colorScheme.onPrimary},
      {'name': 'Primary Container', 'color': colorScheme.primaryContainer, 'onColor': colorScheme.onPrimaryContainer},
      {'name': 'Secondary', 'color': colorScheme.secondary, 'onColor': colorScheme.onSecondary},
      {'name': 'Secondary Container', 'color': colorScheme.secondaryContainer, 'onColor': colorScheme.onSecondaryContainer},
      {'name': 'Tertiary', 'color': colorScheme.tertiary, 'onColor': colorScheme.onTertiary},
      {'name': 'Tertiary Container', 'color': colorScheme.tertiaryContainer, 'onColor': colorScheme.onTertiaryContainer},
      {'name': 'Surface', 'color': colorScheme.surface, 'onColor': colorScheme.onSurface},
      {'name': 'Surface Variant', 'color': colorScheme.surfaceVariant, 'onColor': colorScheme.onSurfaceVariant},
      {'name': 'Background', 'color': colorScheme.background, 'onColor': colorScheme.onBackground},
      {'name': 'Error', 'color': colorScheme.error, 'onColor': colorScheme.onError},
    ];

    final typographyStyles = [
      {'name': 'Display Large', 'style': textTheme.displayLarge, 'desc': '57px / Regular'},
      {'name': 'Headline Medium', 'style': textTheme.headlineMedium, 'desc': '28px / Regular'},
      {'name': 'Title Large', 'style': textTheme.titleLarge, 'desc': '22px / Medium'},
      {'name': 'Body Large', 'style': textTheme.bodyLarge, 'desc': '16px / Regular'},
      {'name': 'Body Medium', 'style': textTheme.bodyMedium, 'desc': '14px / Regular'},
      {'name': 'Label Small', 'style': textTheme.labelSmall, 'desc': '11px / Medium'},
    ];

    final radiusTokens = [
      {'name': 'XS (xs)', 'value': 4.0},
      {'name': 'SM (sm)', 'value': 8.0},
      {'name': 'MD (md)', 'value': 12.0},
      {'name': 'LG (lg)', 'value': 16.0},
      {'name': 'XL (xl)', 'value': 28.0},
    ];

    final elevationTokens = [
      {'level': 0, 'elevation': 0.0},
      {'level': 1, 'elevation': 1.0},
      {'level': 2, 'elevation': 3.0},
      {'level': 3, 'elevation': 6.0},
      {'level': 4, 'elevation': 8.0},
      {'level': 5, 'elevation': 12.0},
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Design System Visualizer', style: textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Interactive specification dashboard for active color schemes, typographic scales, borders, elevations, and motion styles.',
            style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),

          // 1. Color Palette Card
          Card(
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Color Palette Tokens', style: textTheme.titleLarge),
                  const SizedBox(height: 16.0),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 220,
                      mainAxisSpacing: 12.0,
                      crossAxisSpacing: 12.0,
                      childAspectRatio: 2.2,
                    ),
                    itemCount: colorRoles.length,
                    itemBuilder: (context, index) {
                      final role = colorRoles[index];
                      final Color bg = role['color'] as Color;
                      final Color fg = role['onColor'] as Color;
                      return Container(
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius: BorderRadius.circular(8.0),
                          border: Border.all(color: colorScheme.outline.withOpacity(0.2)),
                        ),
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              role['name'] as String,
                              style: TextStyle(color: fg, fontSize: 12.0, fontWeight: FontWeight.bold),
                            ),
                            Text(
                              _colorToHex(bg),
                              style: TextStyle(color: fg.withOpacity(0.8), fontSize: 11.0, fontFamily: 'monospace'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16.0),

          // 2. Typography Card
          Card(
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Typography Scale Tokens', style: textTheme.titleLarge),
                  const SizedBox(height: 16.0),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: typographyStyles.length,
                    separatorBuilder: (context, index) => const Divider(),
                    itemBuilder: (context, index) {
                      final font = typographyStyles[index];
                      final style = font['style'] as TextStyle?;
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Sample Text (${font['name']})',
                              style: style,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4.0),
                            Text(
                              font['desc'] as String,
                              style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16.0),

          // 3. Shapes & Elevations Card
          Card(
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Border Radius & Elevation Shapes', style: textTheme.titleLarge),
                  const SizedBox(height: 16.0),
                  Text('Border Radius (Corner Shapes)', style: textTheme.titleMedium),
                  const SizedBox(height: 12.0),
                  Wrap(
                    spacing: 12.0,
                    runSpacing: 12.0,
                    children: radiusTokens.map((t) {
                      final val = t['value'] as double;
                      return Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(val),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          '${t['name']}\n${val.toInt()}px',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: colorScheme.onPrimaryContainer, fontSize: 11, fontWeight: FontWeight.bold),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24.0),
                  Text('Shadow Elevation Levels', style: textTheme.titleMedium),
                  const SizedBox(height: 12.0),
                  Wrap(
                    spacing: 16.0,
                    runSpacing: 16.0,
                    children: elevationTokens.map((e) {
                      final lvl = e['level'] as int;
                      final val = e['elevation'] as double;
                      return Material(
                        elevation: val,
                        borderRadius: BorderRadius.circular(8.0),
                        shadowColor: theme.shadowColor,
                        color: colorScheme.surface,
                        child: Container(
                          width: 70,
                          height: 70,
                          alignment: Alignment.center,
                          child: Text(
                            'Level $lvl\n${val.toInt()}dp',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: colorScheme.onSurface, fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16.0),

          // 4. Motion Lab Card
          const MotionLabCard(),
          const SizedBox(height: 16.0),

          // 5. M3 Expressive (M3E) Card
          Card(
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('🎨 Material 3 Expressive (M3E) Showcase', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8.0),
                  Text(
                    'Physics-based animations, shape morphing, and expressive spring behaviors.',
                    style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 20.0),
                  Text('Expressive Shape Containers', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12.0),
                  Wrap(
                    spacing: 16.0,
                    runSpacing: 16.0,
                    children: [
                      Column(
                        children: [
                          M3EContainer.flower(
                            width: 80,
                            height: 80,
                            color: colorScheme.primary,
                            child: const SizedBox.shrink(),
                          ),
                          const SizedBox(height: 4.0),
                          Text('Flower', style: theme.textTheme.bodySmall),
                        ],
                      ),
                      Column(
                        children: [
                          M3EContainer.gem(
                            width: 80,
                            height: 80,
                            color: colorScheme.secondary,
                            child: const SizedBox.shrink(),
                          ),
                          const SizedBox(height: 4.0),
                          Text('Gem', style: theme.textTheme.bodySmall),
                        ],
                      ),
                      Column(
                        children: [
                          M3EContainer.softBurst(
                            width: 80,
                            height: 80,
                            color: colorScheme.tertiary,
                            child: const SizedBox.shrink(),
                          ),
                          const SizedBox(height: 4.0),
                          Text('Soft Burst', style: theme.textTheme.bodySmall),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24.0),
                  Text('Expressive Tactile Buttons', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12.0),
                  Wrap(
                    spacing: 16.0,
                    runSpacing: 16.0,
                    children: [
                      M3EFilledButton(
                        onPressed: () {},
                        child: const Text('Spring Filled Button'),
                      ),
                      M3EOutlinedButton(
                        onPressed: () {},
                        child: const Text('Spring Outlined'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12.0),
                  const M3EToggleButtonsDemo(),
                  const SizedBox(height: 24.0),
                  Text('Expressive Dynamic Radii Card List', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12.0),
                  const M3ECardListDemo(),
                  const SizedBox(height: 24.0),
                  Text('Expressive Floating Toolbar', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12.0),
                  const M3EFloatingToolbarDemo(),
                  const SizedBox(height: 24.0),
                  Text('Expressive Tactile Slider', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12.0),
                  const M3ESliderDemo(),
                  const SizedBox(height: 24.0),
                  Text('Expressive Expandable Accordion', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12.0),
                  const M3EExpandableDemo(),
                  const SizedBox(height: 24.0),
                  Text('Expressive Dropdown Menu', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12.0),
                  const M3EDropdownDemo(),
                  const SizedBox(height: 24.0),
                  Text('Expressive Swipe-to-Dismiss Cards', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12.0),
                  const M3EDismissibleDemo(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MotionLabCard extends StatefulWidget {
  const MotionLabCard({super.key});

  @override
  State<MotionLabCard> createState() => _MotionLabCardState();
}

class _MotionLabCardState extends State<MotionLabCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  Curve _selectedCurve = Curves.easeInOut;
  Duration _selectedDuration = const Duration(milliseconds: 300);
  bool _isExpanded = false;

  final List<Map<String, dynamic>> _curves = [
    {'name': 'Linear', 'curve': Curves.linear},
    {'name': 'Ease In Out', 'curve': Curves.easeInOut},
    {'name': 'M3 Emphasized', 'curve': const Cubic(0.2, 0.0, 0.0, 1.0)},
  ];

  final List<Map<String, dynamic>> _durations = [
    {'name': 'Short (150ms)', 'duration': const Duration(milliseconds: 150)},
    {'name': 'Medium (300ms)', 'duration': const Duration(milliseconds: 300)},
    {'name': 'Long (500ms)', 'duration': const Duration(milliseconds: 500)},
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: _selectedDuration,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _runAnimation() {
    _controller.duration = _selectedDuration;
    if (_isExpanded) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('⚡ Motion Lab', style: theme.textTheme.titleLarge),
            const SizedBox(height: 16.0),
            Text('Select Duration:', style: theme.textTheme.titleSmall),
            const SizedBox(height: 8.0),
            Wrap(
              spacing: 8.0,
              children: _durations.map((d) {
                final dur = d['duration'] as Duration;
                final isSelected = _selectedDuration == dur;
                return ChoiceChip(
                  label: Text(d['name'] as String),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _selectedDuration = dur;
                      });
                    }
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16.0),
            Text('Select Easing Curve:', style: theme.textTheme.titleSmall),
            const SizedBox(height: 8.0),
            Wrap(
              spacing: 8.0,
              children: _curves.map((c) {
                final curve = c['curve'] as Curve;
                final isSelected = _selectedCurve == curve;
                return ChoiceChip(
                  label: Text(c['name'] as String),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _selectedCurve = curve;
                      });
                    }
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 24.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  onPressed: _runAnimation,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Play Transition'),
                ),
                Text(
                  _isExpanded ? 'State: B' : 'State: A',
                  style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16.0),
            Container(
              height: 100,
              width: double.infinity,
              decoration: BoxDecoration(
                color: colorScheme.surfaceVariant.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12.0),
              ),
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  final t = _selectedCurve.transform(_controller.value);
                  final double offset = t * 150.0;
                  final Color color = Color.lerp(colorScheme.primary, colorScheme.tertiary, t)!;
                  final double size = 40.0 + (t * 20.0);
                  final double radius = 8.0 + (t * 22.0);

                  return Transform.translate(
                    offset: Offset(offset, 0),
                    child: Container(
                      width: size,
                      height: size,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(radius),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class M3EDropdownDemo extends StatefulWidget {
  const M3EDropdownDemo({super.key});

  @override
  State<M3EDropdownDemo> createState() => _M3EDropdownDemoState();
}

class _M3EDropdownDemoState extends State<M3EDropdownDemo> {
  final List<M3EDropdownItem<String>> _items = const [
    M3EDropdownItem(label: 'Figma Variables', value: 'figma'),
    M3EDropdownItem(label: 'Tokens Studio', value: 'tokens_studio'),
    M3EDropdownItem(label: 'Style Dictionary', value: 'style_dictionary'),
    M3EDropdownItem(label: 'Flutter Theme', value: 'flutter_theme'),
  ];

  @override
  Widget build(BuildContext context) {
    return M3EDropdownMenu<String>(
      items: _items,
      singleSelect: false,
      searchEnabled: true,
      showChipAnimation: true,
      onSelectionChanged: (selected) {
        debugPrint('Selection changed: ${selected.map((e) => e.label).toList()}');
      },
    );
  }
}

class M3EDismissibleDemo extends StatefulWidget {
  const M3EDismissibleDemo({super.key});

  @override
  State<M3EDismissibleDemo> createState() => _M3EDismissibleDemoState();
}

class _M3EDismissibleDemoState extends State<M3EDismissibleDemo> {
  final List<String> _items = [
    'Swipe left/right to dismiss me!',
    'Feel the neighbor-pull spring physics',
    'Tactile swipe-to-dismiss items',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return M3EDismissibleCardList(
      itemCount: _items.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      onDismiss: (index, direction) async {
        setState(() {
          _items.removeAt(index);
        });
        return true;
      },
      itemBuilder: (context, index) {
        return Card(
          color: theme.colorScheme.secondaryContainer,
          child: ListTile(
            leading: Icon(Icons.swipe, color: theme.colorScheme.onSecondaryContainer),
            title: Text(
              _items[index],
              style: TextStyle(color: theme.colorScheme.onSecondaryContainer),
            ),
          ),
        );
      },
    );
  }
}

class M3EExpandableDemo extends StatelessWidget {
  const M3EExpandableDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return M3EExpandableCardList(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      data: [
        M3EExpandableData(
          title: 'How do Figma variables sync?',
          leading: const Icon(Icons.sync),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Variables export to JSON, which are then parsed by Style Dictionary to automatically compile Dart theme classes.',
              style: TextStyle(color: colorScheme.onSurfaceVariant),
            ),
          ),
        ),
        M3EExpandableData(
          title: 'What animations are supported?',
          leading: const Icon(Icons.animation),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'M3E uses motor spring-driven physical animations for highly realistic, fluid transitions.',
              style: TextStyle(color: colorScheme.onSurfaceVariant),
            ),
          ),
        ),
      ],
    );
  }
}

class M3ECardListDemo extends StatelessWidget {
  const M3ECardListDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return M3ECardList.builder(
      itemCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(8.0),
      itemBuilder: (context, index) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Dynamic Card Item #${index + 1}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4.0),
            Text(
              index == 0
                  ? 'First item: Rounded top corners.'
                  : index == 1
                      ? 'Middle item: Completely flat corners.'
                      : 'Last item: Rounded bottom corners.',
              style: TextStyle(color: theme.colorScheme.onSurfaceVariant.withOpacity(0.8)),
            ),
          ],
        );
      },
    );
  }
}

class M3EToggleButtonsDemo extends StatefulWidget {
  const M3EToggleButtonsDemo({super.key});

  @override
  State<M3EToggleButtonsDemo> createState() => _M3EToggleButtonsDemoState();
}

class _M3EToggleButtonsDemoState extends State<M3EToggleButtonsDemo> {
  int? _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return M3EToggleButtonGroup(
      selectedIndex: _selectedIndex,
      onSelectedIndexChanged: (index) {
        setState(() {
          _selectedIndex = index;
        });
      },
      actions: const [
        M3EToggleButtonGroupAction(
          icon: Icon(Icons.format_align_left),
          label: Text('Left'),
        ),
        M3EToggleButtonGroupAction(
          icon: Icon(Icons.format_align_center),
          label: Text('Center'),
        ),
        M3EToggleButtonGroupAction(
          icon: Icon(Icons.format_align_right),
          label: Text('Right'),
        ),
      ],
    );
  }
}

class M3EFloatingToolbarDemo extends StatefulWidget {
  const M3EFloatingToolbarDemo({super.key});

  @override
  State<M3EFloatingToolbarDemo> createState() => _M3EFloatingToolbarDemoState();
}

class _M3EFloatingToolbarDemoState extends State<M3EFloatingToolbarDemo> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ElevatedButton.icon(
          onPressed: () {
            setState(() {
              _expanded = !_expanded;
            });
          },
          icon: Icon(_expanded ? Icons.unfold_less : Icons.unfold_more),
          label: Text(_expanded ? 'Collapse Toolbar' : 'Expand Toolbar'),
        ),
        const SizedBox(height: 12.0),
        M3EHorizontalFloatingToolbar(
          expanded: _expanded,
          content: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(icon: const Icon(Icons.edit), onPressed: () {}),
              IconButton(icon: const Icon(Icons.copy), onPressed: () {}),
              IconButton(icon: const Icon(Icons.share), onPressed: () {}),
            ],
          ),
          leadingContent: const Icon(Icons.menu),
          trailingContent: const Icon(Icons.more_vert),
        ),
      ],
    );
  }
}

class M3ESliderDemo extends StatefulWidget {
  const M3ESliderDemo({super.key});

  @override
  State<M3ESliderDemo> createState() => _M3ESliderDemoState();
}

class _M3ESliderDemoState extends State<M3ESliderDemo> {
  double _value = 0.5;

  @override
  Widget build(BuildContext context) {
    return M3ESlider(
      value: _value,
      onChanged: (val) {
        setState(() {
          _value = val;
        });
      },
      label: '${(_value * 100).toInt()}%',
      icon: const Icon(Icons.volume_up),
    );
  }
}
