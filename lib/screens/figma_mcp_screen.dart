import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FigmaNodePreset {
  final String id;
  final String name;
  final String description;
  final Map<String, dynamic> rawFigmaJson;
  final List<Map<String, String>> tokenMappings;
  final Widget Function(BuildContext context) liveRenderer;
  final String generatedDartCode;

  const FigmaNodePreset({
    required this.id,
    required this.name,
    required this.description,
    required this.rawFigmaJson,
    required this.tokenMappings,
    required this.liveRenderer,
    required this.generatedDartCode,
  });
}

class FigmaMcpScreen extends StatefulWidget {
  const FigmaMcpScreen({super.key});

  @override
  State<FigmaMcpScreen> createState() => _FigmaMcpScreenState();
}

class _FigmaMcpScreenState extends State<FigmaMcpScreen> {
  final TextEditingController _nodeIdController =
      TextEditingController(text: '124:8901 (Button/Expressive/Primary)');
  late FigmaNodePreset _selectedPreset;

  late final List<FigmaNodePreset> _presets;

  @override
  void initState() {
    super.initState();
    _initPresets();
    _selectedPreset = _presets.first;
  }

  @override
  void dispose() {
    _nodeIdController.dispose();
    super.dispose();
  }

  void _initPresets() {
    _presets = [
      FigmaNodePreset(
        id: '124:8901',
        name: 'M3 Expressive Primary Button',
        description: 'AutoLayout Horizontal, Padding: 24h/16v, CornerRadius: 999px',
        rawFigmaJson: {
          "id": "124:8901",
          "name": "Button / Primary / Expressive",
          "type": "FRAME",
          "layoutMode": "HORIZONTAL",
          "primaryAxisAlignItems": "CENTER",
          "counterAxisAlignItems": "CENTER",
          "paddingLeft": 24,
          "paddingRight": 24,
          "paddingTop": 16,
          "paddingBottom": 16,
          "cornerRadius": 9999,
          "fills": [
            {
              "type": "SOLID",
              "boundVariable": "sys/color/primary",
              "color": {"r": 0.40, "g": 0.31, "b": 0.64, "a": 1.0}
            }
          ],
          "children": [
            {
              "type": "INSTANCE",
              "name": "icon/sparkles",
              "boundVariable": "sys/color/on-primary"
            },
            {
              "type": "TEXT",
              "characters": "Generate Code",
              "style": {"fontFamily": "Roboto", "fontSize": 16, "fontWeight": 500},
              "boundVariable": "sys/color/on-primary"
            }
          ]
        },
        tokenMappings: [
          {'figma': 'sys/color/primary', 'm3': 'ColorScheme.primary'},
          {'figma': 'sys/color/on-primary', 'm3': 'ColorScheme.onPrimary'},
          {'figma': 'sys/shape/corner-full', 'm3': 'BorderRadius.circular(9999)'},
          {'figma': 'sys/typescale/label-large', 'm3': 'TextTheme.labelLarge'},
        ],
        liveRenderer: (context) {
          final theme = Theme.of(context);
          return FilledButton.icon(
            onPressed: () {},
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              shape: const StadiumBorder(),
            ),
            icon: const Icon(Icons.auto_awesome),
            label: const Text('Generate Code'),
          );
        },
        generatedDartCode: '''FilledButton.icon(
  onPressed: () {},
  style: FilledButton.styleFrom(
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
    shape: const StadiumBorder(),
    backgroundColor: Theme.of(context).colorScheme.primary,
    foregroundColor: Theme.of(context).colorScheme.onPrimary,
  ),
  icon: const Icon(Icons.auto_awesome),
  label: Text(
    'Generate Code',
    style: Theme.of(context).textTheme.labelLarge,
  ),
)''',
      ),
      FigmaNodePreset(
        id: '205:4312',
        name: 'M3 Tonal Surface Card Node',
        description: 'AutoLayout Vertical, Padding: 16, CornerRadius: 16, SurfaceContainerHigh',
        rawFigmaJson: {
          "id": "205:4312",
          "name": "Card / Container / Tonal",
          "type": "FRAME",
          "layoutMode": "VERTICAL",
          "itemSpacing": 12,
          "padding": 16,
          "cornerRadius": 16,
          "fills": [
            {
              "type": "SOLID",
              "boundVariable": "sys/color/surface-container-high",
              "color": {"r": 0.95, "g": 0.93, "b": 0.97, "a": 1.0}
            }
          ],
          "children": [
            {"type": "TEXT", "characters": "Figma MCP Bridge", "style": {"fontSize": 20, "fontWeight": 600}},
            {"type": "TEXT", "characters": "Direct node translation to Flutter Material 3 widgets.", "style": {"fontSize": 14}}
          ]
        },
        tokenMappings: [
          {'figma': 'sys/color/surface-container-high', 'm3': 'ColorScheme.surfaceContainerHigh'},
          {'figma': 'sys/shape/corner-medium', 'm3': 'BorderRadius.circular(16)'},
          {'figma': 'sys/typescale/title-large', 'm3': 'TextTheme.titleLarge'},
          {'figma': 'sys/typescale/body-medium', 'm3': 'TextTheme.bodyMedium'},
        ],
        liveRenderer: (context) {
          final theme = Theme.of(context);
          return Card(
            color: theme.colorScheme.surfaceContainerHigh,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.hub, color: theme.colorScheme.primary),
                      const SizedBox(width: 8),
                      Text(
                        'Figma MCP Bridge',
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: theme.colorScheme.onSurface,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Direct node translation to Flutter Material 3 widgets.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        generatedDartCode: '''Card(
  color: Theme.of(context).colorScheme.surfaceContainerHigh,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16.0),
  ),
  child: Padding(
    padding: const EdgeInsets.all(16.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.hub, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              'Figma MCP Bridge',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Direct node translation to Flutter Material 3 widgets.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    ),
  ),
)''',
      ),
      FigmaNodePreset(
        id: '310:7721',
        name: 'M3 Interactive Switch Spec',
        description: 'Component Set: Switch (Checked/Unchecked state with thumb icon)',
        rawFigmaJson: {
          "id": "310:7721",
          "name": "Switch / Standard",
          "type": "COMPONENT_SET",
          "defaultState": "Checked",
          "boundVariable": "sys/color/primary",
          "thumbIcon": "check"
        },
        tokenMappings: [
          {'figma': 'sys/color/primary', 'm3': 'ColorScheme.primary'},
          {'figma': 'sys/color/on-primary', 'm3': 'ColorScheme.onPrimary'},
          {'figma': 'sys/color/outline', 'm3': 'ColorScheme.outline'},
        ],
        liveRenderer: (context) {
          return const _FigmaSwitchDemo();
        },
        generatedDartCode: '''Switch(
  value: isChecked,
  onChanged: (val) => setState(() => isChecked = val),
  thumbIcon: WidgetStateProperty.resolveWith<Icon?>((states) {
    if (states.contains(WidgetState.selected)) {
      return const Icon(Icons.check);
    }
    return null;
  }),
)''',
      ),
    ];
  }

  void _copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Dart code copied to clipboard!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Connection Banner
          Card(
            color: colorScheme.secondaryContainer,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.hub, color: colorScheme.onPrimary, size: 24),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Figma Desktop MCP',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colorScheme.onSecondaryContainer,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.green.shade600,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                'Connected (Local)',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Tools active: get_variable_defs, get_component_spec, parse_node_autolayout',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSecondaryContainer.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Node ID Input & Preset Selector Bar
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: colorScheme.outlineVariant),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Select Figma Preset or Query Node',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: _presets.map((preset) {
                      final isSelected = _selectedPreset.id == preset.id;
                      return ChoiceChip(
                        selected: isSelected,
                        label: Text(preset.name),
                        avatar: isSelected ? const Icon(Icons.check, size: 18) : null,
                        onSelected: (selected) {
                          if (selected) {
                            setState(() {
                              _selectedPreset = preset;
                              _nodeIdController.text = '${preset.id} (${preset.name})';
                            });
                          }
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Main Responsive Content Area
          isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _buildLeftPane(context)),
                    const SizedBox(width: 16),
                    Expanded(child: _buildRightPane(context)),
                  ],
                )
              : Column(
                  children: [
                    _buildLeftPane(context),
                    const SizedBox(height: 16),
                    _buildRightPane(context),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _buildLeftPane(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.data_object, color: colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  'Figma Node Inspection',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              _selectedPreset.description,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const Divider(height: 24),
            Text(
              'Extracted Design Token Mappings',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Table(
                columnWidths: const {
                  0: FlexColumnWidth(1),
                  1: FlexColumnWidth(1),
                },
                children: [
                  TableRow(
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: colorScheme.outlineVariant),
                      ),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'Figma Variable',
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: colorScheme.primary,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'Material 3 Token',
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: colorScheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  ..._selectedPreset.tokenMappings.map(
                    (mapping) => TableRow(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            mapping['figma']!,
                            style: theme.textTheme.bodySmall,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            mapping['m3']!,
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Raw Figma Node Schema',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: SelectableText(
                _prettyJson(_selectedPreset.rawFigmaJson),
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRightPane(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.play_circle_outline, color: colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  'Live Render Preview',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: colorScheme.outlineVariant),
              ),
              child: Center(
                child: _selectedPreset.liveRenderer(context),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.code, color: colorScheme.primary),
                    const SizedBox(width: 8),
                    Text(
                      'Generated Flutter M3 Code',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                IconButton.filledTonal(
                  onPressed: () => _copyToClipboard(_selectedPreset.generatedDartCode),
                  icon: const Icon(Icons.copy, size: 18),
                  tooltip: 'Copy Code',
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: SelectableText(
                _selectedPreset.generatedDartCode,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _prettyJson(Map<String, dynamic> json) {
    final StringBuffer buffer = StringBuffer();
    _writeJsonValue(json, buffer, 0);
    return buffer.toString();
  }

  void _writeJsonValue(dynamic value, StringBuffer buffer, int indent) {
    final spaces = '  ' * indent;
    if (value is Map) {
      buffer.writeln('{');
      final keys = value.keys.toList();
      for (int i = 0; i < keys.length; i++) {
        final key = keys[i];
        buffer.write('$spaces  "$key": ');
        _writeJsonValue(value[key], buffer, indent + 1);
        if (i < keys.length - 1) buffer.write(',');
        buffer.writeln();
      }
      buffer.write('$spaces}');
    } else if (value is List) {
      if (value.isEmpty) {
        buffer.write('[]');
      } else {
        buffer.writeln('[');
        for (int i = 0; i < value.length; i++) {
          buffer.write('$spaces  ');
          _writeJsonValue(value[i], buffer, indent + 1);
          if (i < value.length - 1) buffer.write(',');
          buffer.writeln();
        }
        buffer.write('$spaces]');
      }
    } else if (value is String) {
      buffer.write('"$value"');
    } else {
      buffer.write('$value');
    }
  }
}

class _FigmaSwitchDemo extends StatefulWidget {
  const _FigmaSwitchDemo();

  @override
  State<_FigmaSwitchDemo> createState() => _FigmaSwitchDemoState();
}

class _FigmaSwitchDemoState extends State<_FigmaSwitchDemo> {
  bool _isChecked = true;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          _isChecked ? 'Option Enabled' : 'Option Disabled',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(width: 16),
        Switch(
          value: _isChecked,
          onChanged: (val) {
            setState(() {
              _isChecked = val;
            });
          },
          thumbIcon: WidgetStateProperty.resolveWith<Icon?>((states) {
            if (states.contains(WidgetState.selected)) {
              return const Icon(Icons.check);
            }
            return null;
          }),
        ),
      ],
    );
  }
}
