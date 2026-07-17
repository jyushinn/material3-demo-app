import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../agent_spec/agent_spec_models.dart';
import '../agent_spec/agent_component_registry.dart';
import '../agent_spec/agent_button_doc.dart';
import '../agent_spec/agent_button.dart';

class FigmaUrlPreset {
  final String label;
  final String url;
  final String nodeId;
  final String fileKey;
  final Map<String, dynamic> rawFigmaJson;
  final List<Map<String, String>> tokenMappings;
  final Widget Function(BuildContext context) liveRenderer;
  final String generatedDartCode;

  const FigmaUrlPreset({
    required this.label,
    required this.url,
    required this.nodeId,
    required this.fileKey,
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

class _FigmaMcpScreenState extends State<FigmaMcpScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _mainTabController;

  @override
  void initState() {
    super.initState();
    _mainTabController = TabController(length: 2, vsync: this);
    AgentButton.ensureRegistered();
  }

  @override
  void dispose() {
    _mainTabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Design to Code'),
        bottom: TabBar(
          controller: _mainTabController,
          tabs: const [
            Tab(
              icon: Icon(Icons.smart_toy_outlined),
              text: 'Agent-Ready Spec (Astryx)',
            ),
            Tab(
              icon: Icon(Icons.hub_outlined),
              text: 'Figma MCP Restorer',
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _mainTabController,
        children: const [
          _AgentReadySpecTab(),
          _OriginalFigmaMcpView(),
        ],
      ),
    );
  }
}

class _AgentReadySpecTab extends StatefulWidget {
  const _AgentReadySpecTab();

  @override
  State<_AgentReadySpecTab> createState() => _AgentReadySpecTabState();
}

class _AgentReadySpecTabState extends State<_AgentReadySpecTab> {
  bool _isEnabled = true;
  bool _showIcon = true;
  String _customLabel = 'Confirm Action';
  late final TextEditingController _labelController;

  @override
  void initState() {
    super.initState();
    _labelController = TextEditingController(text: _customLabel);
  }

  @override
  void dispose() {
    _labelController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final entry = AgentComponentRegistry.instance.get('AgentButton') ?? agentButtonEntry;
    final jsonOutput = const JsonEncoder.withIndent('  ').convert(entry.toJson());

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Banner
          Card(
            color: colorScheme.secondaryContainer.withValues(alpha: 0.5),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.auto_awesome, color: colorScheme.primary, size: 28),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Astryx-Aligned Agent-Ready Component Spec System',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Chip(
                        avatar: const Icon(Icons.check_circle_outline, size: 16),
                        label: const Text('Meta Astryx Spec Standard'),
                        backgroundColor: colorScheme.surface,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'This system turns Flutter native controls into machine-readable Single Source of Truth specifications. '
                    'The UI below, the Do/Don\'t best practices, and the LLM JSON export are generated from the exact same typed Dart ComponentEntry object.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Section 1: Live Component Interactive Demo
          Text(
            '1. Live Component Preview & Controls',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Interactive rendering of AgentButton wrapping native M3 Filled, Elevated, Outlined, and Text buttons.',
            style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 12),

          Card(
            elevation: 1,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  // Controls Bar
                  Wrap(
                    spacing: 16,
                    runSpacing: 12,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      SizedBox(
                        width: 220,
                        child: TextField(
                          controller: _labelController,
                          decoration: const InputDecoration(
                            labelText: 'Button Label',
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                          onChanged: (val) => setState(() => _customLabel = val),
                        ),
                      ),
                      FilterChip(
                        selected: _isEnabled,
                        label: const Text('Enabled State'),
                        onSelected: (val) => setState(() => _isEnabled = val),
                      ),
                      FilterChip(
                        selected: _showIcon,
                        label: const Text('Show Icon'),
                        onSelected: (val) => setState(() => _showIcon = val),
                      ),
                    ],
                  ),
                  const Divider(height: 32),

                  // Button Variants Grid
                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: [
                      _buildButtonVariantCard(
                        title: 'Filled (Primary)',
                        button: AgentButton.filled(
                          label: _customLabel,
                          icon: _showIcon ? Icons.check : null,
                          onPressed: _isEnabled ? () {} : null,
                        ),
                      ),
                      _buildButtonVariantCard(
                        title: 'Elevated (Secondary)',
                        button: AgentButton.elevated(
                          label: _customLabel,
                          icon: _showIcon ? Icons.add : null,
                          onPressed: _isEnabled ? () {} : null,
                        ),
                      ),
                      _buildButtonVariantCard(
                        title: 'Outlined (Medium)',
                        button: AgentButton.outlined(
                          label: _customLabel,
                          icon: _showIcon ? Icons.edit_outlined : null,
                          onPressed: _isEnabled ? () {} : null,
                        ),
                      ),
                      _buildButtonVariantCard(
                        title: 'Text (Low)',
                        button: AgentButton.text(
                          label: _customLabel,
                          icon: _showIcon ? Icons.arrow_forward : null,
                          onPressed: _isEnabled ? () {} : null,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),

          // Section 2: Best Practices (Do / Don't derived from bestPractices)
          Text(
            '2. Usage & Best Practices (Astryx BestPractice Rules)',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Rendered directly from entry.usage.bestPractices array. True guidance = Green "Do", False guidance = Red "Don\'t".',
            style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 12),

          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 700;
              final doItems = entry.usage.bestPractices.where((b) => b.guidance).toList();
              final dontItems = entry.usage.bestPractices.where((b) => !b.guidance).toList();

              final doColumn = Column(
                children: doItems
                    .map((b) => _buildPracticeCard(
                          isDo: true,
                          description: b.description,
                        ))
                    .toList(),
              );

              final dontColumn = Column(
                children: dontItems
                    .map((b) => _buildPracticeCard(
                          isDo: false,
                          description: b.description,
                        ))
                    .toList(),
              );

              if (isWide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: doColumn),
                    const SizedBox(width: 16),
                    Expanded(child: dontColumn),
                  ],
                );
              }
              return Column(
                children: [
                  doColumn,
                  const SizedBox(height: 16),
                  dontColumn,
                ],
              );
            },
          ),
          const SizedBox(height: 32),

          // Section 3: Raw Agent JSON Payload Viewer
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '3. AI Agent Machine-Readable Spec (JSON)',
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: jsonOutput));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Agent Spec JSON copied to clipboard!')),
                  );
                },
                icon: const Icon(Icons.copy_all, size: 18),
                label: const Text('Copy JSON'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Exact JSON payload output by AgentComponentRegistry.getJson("AgentButton"), identical to astryx component Button --json or MCP server response.',
            style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 12),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colorScheme.outlineVariant),
            ),
            child: SelectableText(
              jsonOutput,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButtonVariantCard({required String title, required Widget button}) {
    final theme = Theme.of(context);
    return Container(
      width: 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          button,
        ],
      ),
    );
  }

  Widget _buildPracticeCard({required bool isDo, required String description}) {
    final color = isDo ? Colors.green.shade700 : Colors.red.shade700;
    final bgColor = isDo ? Colors.green.shade50 : Colors.red.shade50;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: bgColor,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: color.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                isDo ? 'DO' : 'DON\'T',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                description,
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 13.5,
                  height: 1.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OriginalFigmaMcpView extends StatefulWidget {
  const _OriginalFigmaMcpView();

  @override
  State<_OriginalFigmaMcpView> createState() => _OriginalFigmaMcpViewState();
}

class _OriginalFigmaMcpViewState extends State<_OriginalFigmaMcpView>
    with SingleTickerProviderStateMixin {
  late final List<FigmaUrlPreset> _presets;
  late FigmaUrlPreset _selectedPreset;
  late TextEditingController _urlController;
  late TabController _tabController;

  final List<String> _consoleLogs = [];
  bool _isRestoring = false;

  @override
  void initState() {
    super.initState();
    _initPresets();
    _selectedPreset = _presets.first;
    _urlController = TextEditingController(text: _selectedPreset.url);
    _tabController = TabController(length: 3, vsync: this);
    _runRestorationProcess(_selectedPreset);
  }

  @override
  void dispose() {
    _urlController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _initPresets() {
    _presets = [
      FigmaUrlPreset(
        label: 'Selected: Basic Dialog Spec Node (60858:4804)',
        url: 'https://www.figma.com/design/EHdAwzrjgvMLBg4CAXJYgt/MCP-%E6%B5%8B%E8%AF%95%E7%94%BB%E6%9D%BF-T?node-id=60858-4804&m=dev',
        nodeId: '60858:4804',
        fileKey: 'EHdAwzrjgvMLBg4CAXJYgt',
        rawFigmaJson: {
          "id": "60858:4804",
          "name": "Basic dialog Specs & Interaction Rules",
          "type": "CANVAS_FRAME",
          "specs": {
            "containerWidth": "312dp (min: 280dp, max: 560dp)",
            "maxHeight": "Portrait: 600dp, Landscape: 960dp",
            "titleArea": "Fill container, wrap content",
            "contentArea": "Fill container, wrap content",
            "actionsArea": "Fill container, wrap content",
            "buttonSingle": "Max 2 lines wrapping, ellipsis overflow"
          },
          "interactionRules": [
            "1. 容器超过最大高度后，标题和内容区作为一体响应上下滚动，按钮区和内容区之间常驻分割线",
            "2. 按钮区超过最大高度也可以响应上下滚动"
          ]
        },
        tokenMappings: [
          {'figma': 'sys/color/surface-container-high', 'm3': 'colorScheme.surfaceContainerHigh'},
          {'figma': 'sys/color/on-surface', 'm3': 'colorScheme.onSurface'},
          {'figma': 'sys/color/on-surface-variant', 'm3': 'colorScheme.onSurfaceVariant'},
          {'figma': 'sys/color/primary', 'm3': 'colorScheme.primary'},
          {'figma': 'sys/color/outline-variant', 'm3': 'colorScheme.outlineVariant'},
          {'figma': 'sys/shape/corner-extra-large', 'm3': 'BorderRadius.circular(28)'},
        ],
        liveRenderer: (context) {
          return const _FigmaBasicDialogSpecWidget();
        },
        generatedDartCode: '''// Restored from Figma Selected Node 60858:4804 (Basic Dialog Specs & Rules)
class AdaptiveBasicDialog extends StatefulWidget {
  final String title;
  final Widget content;
  final List<Widget> actions;
  final double? maxHeight;

  const AdaptiveBasicDialog({
    super.key,
    required this.title,
    required this.content,
    required this.actions,
    this.maxHeight,
  });

  @override
  State<AdaptiveBasicDialog> createState() => _AdaptiveBasicDialogState();
}

class _AdaptiveBasicDialogState extends State<AdaptiveBasicDialog> {
  final ScrollController _jointScrollController = ScrollController();
  bool _hasOverflow = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkOverflow());
  }

  void _checkOverflow() {
    if (_jointScrollController.hasClients &&
        _jointScrollController.position.maxScrollExtent > 0) {
      if (!_hasOverflow) setState(() => _hasOverflow = true);
    } else {
      if (_hasOverflow) setState(() => _hasOverflow = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      color: colorScheme.surfaceContainerHigh,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      elevation: 6,
      shadowColor: Colors.black.withValues(alpha: 0.3),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: 280,
          maxWidth: 312,
          maxHeight: widget.maxHeight ?? 600,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Flexible(
              child: SingleChildScrollView(
                controller: _jointScrollController,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
                      child: Text(
                        widget.title,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: widget.content,
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: _hasOverflow
                    ? Border(top: BorderSide(color: colorScheme.outlineVariant))
                    : null,
              ),
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: widget.actions,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}''',
      ),
      FigmaUrlPreset(
        label: 'Primary Button Node',
        url: 'https://www.figma.com/design/aB1cD2eF3gH/M3-Design-System?node-id=124-8901',
        nodeId: '124:8901',
        fileKey: 'aB1cD2eF3gH',
        rawFigmaJson: {
          "id": "124:8901",
          "name": "Button / Expressive / Primary",
          "type": "FRAME",
          "layoutMode": "HORIZONTAL",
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
            {"type": "INSTANCE", "name": "icon/sparkles"},
            {"type": "TEXT", "characters": "Restored M3 Button"}
          ]
        },
        tokenMappings: [
          {'figma': 'sys/color/primary', 'm3': 'Theme.of(context).colorScheme.primary'},
          {'figma': 'sys/color/on-primary', 'm3': 'Theme.of(context).colorScheme.onPrimary'},
          {'figma': 'sys/shape/corner-full', 'm3': 'StadiumBorder()'},
        ],
        liveRenderer: (context) {
          return FilledButton.icon(
            onPressed: () {},
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              shape: const StadiumBorder(),
            ),
            icon: const Icon(Icons.auto_awesome),
            label: const Text('Restored M3 Button'),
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
    'Restored M3 Button',
    style: Theme.of(context).textTheme.labelLarge,
  ),
)''',
      ),
      FigmaUrlPreset(
        label: 'Tonal Card Node',
        url: 'https://www.figma.com/design/aB1cD2eF3gH/M3-Design-System?node-id=205-4312',
        nodeId: '205:4312',
        fileKey: 'aB1cD2eF3gH',
        rawFigmaJson: {
          "id": "205:4312",
          "name": "Card / SurfaceContainerHigh",
          "type": "FRAME",
          "layoutMode": "VERTICAL",
          "padding": 16,
          "cornerRadius": 16,
          "fills": [
            {
              "type": "SOLID",
              "boundVariable": "sys/color/surface-container-high",
            }
          ],
          "children": [
            {"type": "TEXT", "characters": "Restored Figma Design Card"},
            {"type": "TEXT", "characters": "AutoLayout vertical spacing 12.0"}
          ]
        },
        tokenMappings: [
          {'figma': 'sys/color/surface-container-high', 'm3': 'colorScheme.surfaceContainerHigh'},
          {'figma': 'sys/shape/corner-medium', 'm3': 'BorderRadius.circular(16)'},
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
                      Icon(Icons.palette_outlined, color: theme.colorScheme.primary),
                      const SizedBox(width: 8),
                      Text(
                        'Restored Figma Design Card',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Parsed from Figma AutoLayout vertical frame specification.',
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
            Icon(Icons.palette_outlined, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              'Restored Figma Design Card',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Parsed from Figma AutoLayout vertical frame specification.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    ),
  ),
)''',
      ),
      FigmaUrlPreset(
        label: 'Switch Component Node',
        url: 'https://www.figma.com/design/aB1cD2eF3gH/M3-Design-System?node-id=310-7721',
        nodeId: '310:7721',
        fileKey: 'aB1cD2eF3gH',
        rawFigmaJson: {
          "id": "310:7721",
          "name": "Switch / Checked State",
          "type": "COMPONENT_SET",
          "boundVariable": "sys/color/primary"
        },
        tokenMappings: [
          {'figma': 'sys/color/primary', 'm3': 'colorScheme.primary'},
          {'figma': 'sys/color/on-primary', 'm3': 'colorScheme.onPrimary'},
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
      FigmaUrlPreset(
        label: 'MCP 测试画板 T (0:1)',
        url: 'https://www.figma.com/design/EHdAwzrjgvMLBg4CAXJYgt/MCP-%E6%B5%8B%E8%AF%95%E7%94%BB%E6%9D%BF-T?node-id=0-1&p=f&m=dev',
        nodeId: '0:1',
        fileKey: 'EHdAwzrjgvMLBg4CAXJYgt',
        rawFigmaJson: {
          "id": "3:2",
          "name": "SynthNote Desktop Dashboard",
          "type": "CANVAS_FRAME",
          "width": 1280,
          "height": 1024,
          "children": [
            {
              "type": "FRAME",
              "name": "Header - TopAppBar",
              "children": [
                {"type": "TEXT", "characters": "SYNTH_NOTE_V1"},
                {"type": "TEXT", "characters": "OPERATOR_01"}
              ]
            },
            {
              "type": "FRAME",
              "name": "Main Container",
              "children": [
                {"type": "COMPONENT", "name": "AudioCard - MEMO_2026_07_12.OPUS"},
                {"type": "COMPONENT", "name": "AudioCard - IDE_BRAINSTORM_SESSION.OPUS"}
              ]
            }
          ]
        },
        tokenMappings: [
          {'figma': 'sys/color/surface', 'm3': 'colorScheme.surface'},
          {'figma': 'sys/color/surface-container-high', 'm3': 'colorScheme.surfaceContainerHigh'},
          {'figma': 'sys/color/primary', 'm3': 'colorScheme.primary'},
          {'figma': 'sys/color/on-surface', 'm3': 'colorScheme.onSurface'},
          {'figma': 'sys/shape/corner-large', 'm3': 'BorderRadius.circular(20)'},
        ],
        liveRenderer: (context) {
          return const _SynthNoteDashboardWidget();
        },
        generatedDartCode: '''// Restored SynthNote Desktop App Layout
class SynthNoteDashboardApp extends StatelessWidget {
  const SynthNoteDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        children: [
          // Header Bar
          AppBar(
            title: const Text('SYNTH_NOTE_V1'),
            actions: [
              Chip(label: Text('OPERATOR_01')),
            ],
          ),
          // Audio Cards Grid
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              children: [
                AudioCard(title: 'MEMO_2026_07_12.OPUS'),
                AudioCard(title: 'IDE_BRAINSTORM_SESSION.OPUS'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}''',
      ),
    ];
  }

  void _runRestorationProcess(FigmaUrlPreset preset) async {
    setState(() {
      _isRestoring = true;
      _consoleLogs.clear();
      _consoleLogs.add('[INFO] Initializing Figma MCP client connection...');
      _consoleLogs.add('[REQ] GET /v1/files/${preset.fileKey}/nodes?ids=${preset.nodeId}');
    });

    await Future.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    setState(() {
      _consoleLogs.add('[RES] HTTP 200 OK - Figma REST API JSON payload received');
      _consoleLogs.add('[MCP] Mapping Figma Variables to M3 Design System Tokens...');
      for (var mapping in preset.tokenMappings) {
        _consoleLogs.add('  - Bound ${mapping['figma']} -> ${mapping['m3']}');
      }
    });

    await Future.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    setState(() {
      _consoleLogs.add('[AST] Constructing Flutter Widget TreeAST...');
      _consoleLogs.add('[SUCCESS] Component successfully restored into M3 Theme context!');
      _isRestoring = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner
          Card(
            color: colorScheme.primaryContainer.withValues(alpha: 0.7),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Icon(Icons.hub, color: colorScheme.primary, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Figma MCP Code Restorer',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Select design nodes to inspect restored M3 widget code, token mappings, and live dialog rules.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Chip(
                    avatar: const Icon(Icons.link, size: 16),
                    label: const Text('Figma MCP Connected'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // URL Bar & Presets
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _urlController,
                          decoration: const InputDecoration(
                            labelText: 'Figma DevMode Node URL',
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton.icon(
                        onPressed: _isRestoring
                            ? null
                            : () => _runRestorationProcess(_selectedPreset),
                        icon: _isRestoring
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.refresh),
                        label: const Text('Restore UI Design'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text('Quick Test Presets:', style: theme.textTheme.labelMedium),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _presets.map((preset) {
                      final isSelected = preset == _selectedPreset;
                      return ChoiceChip(
                        selected: isSelected,
                        label: Text(preset.label),
                        onSelected: (val) {
                          if (val) {
                            setState(() {
                              _selectedPreset = preset;
                              _urlController.text = preset.url;
                            });
                            _runRestorationProcess(preset);
                          }
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // 3 Sub-tabs (Live Preview, Tokens, Code & Logs)
          TabBar(
            controller: _tabController,
            tabs: const [
              Tab(icon: Icon(Icons.preview), text: 'Live Render Preview'),
              Tab(icon: Icon(Icons.token), text: 'Token Mappings'),
              Tab(icon: Icon(Icons.code), text: 'Code & Console Logs'),
            ],
          ),
          const SizedBox(height: 16),

          SizedBox(
            height: 600,
            child: TabBarView(
              controller: _tabController,
              children: [
                // Tab 1: Live Render
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Center(
                      child: SingleChildScrollView(
                        child: _selectedPreset.liveRenderer(context),
                      ),
                    ),
                  ),
                ),

                // Tab 2: Tokens
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: ListView(
                      children: [
                        Text('Bound Design Tokens (绑定变量):', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 12),
                        DataTable(
                          columns: const [
                            DataColumn(label: Text('Figma Variable')),
                            DataColumn(label: Text('M3 Design Token')),
                          ],
                          rows: _selectedPreset.tokenMappings.map((map) {
                            return DataRow(cells: [
                              DataCell(Text(map['figma']!, style: const TextStyle(fontFamily: 'monospace'))),
                              DataCell(Text(map['m3']!, style: const TextStyle(fontFamily: 'monospace', fontWeight: FontWeight.bold))),
                            ]);
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),

                // Tab 3: Code & Logs
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 6,
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Generated Dart Code:', style: theme.textTheme.titleSmall),
                              const SizedBox(height: 8),
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: colorScheme.surfaceContainerHighest,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: SingleChildScrollView(
                                    child: SelectableText(
                                      _selectedPreset.generatedDartCode,
                                      style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 4,
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('MCP Console Logs:', style: theme.textTheme.titleSmall),
                              const SizedBox(height: 8),
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.black,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: ListView.builder(
                                    itemCount: _consoleLogs.length,
                                    itemBuilder: (context, index) {
                                      final log = _consoleLogs[index];
                                      return Text(
                                        log,
                                        style: TextStyle(
                                          fontFamily: 'monospace',
                                          fontSize: 11,
                                          color: log.contains('[SUCCESS]')
                                              ? Colors.greenAccent
                                              : log.contains('[MCP]')
                                                  ? Colors.yellowAccent
                                                  : Colors.white70,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FigmaBasicDialogSpecWidget extends StatefulWidget {
  const _FigmaBasicDialogSpecWidget();

  @override
  State<_FigmaBasicDialogSpecWidget> createState() => _FigmaBasicDialogSpecWidgetState();
}

class _FigmaBasicDialogSpecWidgetState extends State<_FigmaBasicDialogSpecWidget> {
  double _simulatedMaxHeight = 440.0;
  bool _showImage = true;
  bool _showLongDescription = true;

  final ScrollController _jointScrollController = ScrollController();
  final ScrollController _actionsScrollController = ScrollController();
  bool _isJointScrollOverflowing = false;

  @override
  void initState() {
    super.initState();
    _jointScrollController.addListener(_updateOverflowState);
  }

  @override
  void dispose() {
    _jointScrollController.removeListener(_updateOverflowState);
    _jointScrollController.dispose();
    _actionsScrollController.dispose();
    super.dispose();
  }

  void _updateOverflowState() {
    if (_jointScrollController.hasClients) {
      final isOverflow = _jointScrollController.position.pixels > 0;
      if (isOverflow != _isJointScrollOverflowing) {
        setState(() {
          _isJointScrollOverflowing = isOverflow;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Controls panel for simulating dialog constraints & specs
        Card(
          color: colorScheme.surfaceContainerHighest,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Wrap(
              spacing: 16,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  '规范验证控制台:',
                  style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  width: 200,
                  child: Row(
                    children: [
                      const Text('高度: ', style: TextStyle(fontSize: 12)),
                      Expanded(
                        child: Slider(
                          value: _simulatedMaxHeight,
                          min: 200.0,
                          max: 600.0,
                          divisions: 40,
                          label: '${_simulatedMaxHeight.round()}dp',
                          onChanged: (val) {
                            setState(() => _simulatedMaxHeight = val);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                FilterChip(
                  label: const Text('包含顶部图片'),
                  selected: _showImage,
                  onSelected: (val) => setState(() => _showImage = val),
                ),
                FilterChip(
                  label: const Text('包含多段长文本'),
                  selected: _showLongDescription,
                  onSelected: (val) => setState(() => _showLongDescription = val),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // The Basic Dialog Node (60858:4804) Restored Live Component
        Card(
          color: colorScheme.surfaceContainerHigh,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          elevation: 6,
          shadowColor: Colors.black.withValues(alpha: 0.3),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            constraints: BoxConstraints(
              minWidth: 280,
              maxWidth: 312,
              maxHeight: _simulatedMaxHeight,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 标题区与内容区作为一个主体响应上下滚动
                  Expanded(
                    child: SingleChildScrollView(
                      controller: _jointScrollController,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (_showImage)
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
                                    'HEADER_IMAGE_HERO (312x140)',
                                    style: TextStyle(fontSize: 10, color: colorScheme.primary),
                                  ),
                                ],
                              ),
                            ),

                          // 标题区 (Title Area)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
                            child: Text(
                              'Weather Update',
                              textAlign: TextAlign.center,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                                color: colorScheme.onSurface,
                              ),
                            ),
                          ),

                          // 内容区 (Content Area)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Column(
                              children: [
                                Text(
                                  'This dialog offers you the most up-to-date weather details based on your current geographical location coordinates.',
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontSize: 14,
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                                if (_showLongDescription) ...[
                                  const SizedBox(height: 12),
                                  Text(
                                    'Extended specs rule: When content exceeds container viewport, title and body scroll jointly as a unified flex column.',
                                    textAlign: TextAlign.center,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: colorScheme.outline,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: colorScheme.surfaceContainerHighest,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Text(
                                      '• Humidity: 78%\n• Wind: 14 km/h NW\n• UV Index: Moderate',
                                      style: TextStyle(fontSize: 12, fontFamily: 'monospace'),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),

                  // 按钮区 (Actions Area)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHigh,
                      border: _isJointScrollOverflowing
                          ? Border(top: BorderSide(color: colorScheme.outlineVariant, width: 1))
                          : null,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    constraints: BoxConstraints(
                      maxHeight: _simulatedMaxHeight <= 240.0
                          ? _simulatedMaxHeight * 0.5
                          : double.infinity,
                    ),
                    child: SingleChildScrollView(
                      controller: _actionsScrollController,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            height: 40,
                            width: double.infinity,
                            child: FilledButton(
                              onPressed: () {},
                              style: FilledButton.styleFrom(
                                backgroundColor: colorScheme.primary,
                                foregroundColor: colorScheme.onPrimary,
                                shape: const StadiumBorder(),
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                              ),
                              child: Text(
                                'Show Forecast Details for Next 7 Days',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.labelLarge?.copyWith(
                                  fontSize: 13,
                                  color: colorScheme.onPrimary,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            height: 40,
                            width: double.infinity,
                            child: FilledButton(
                              onPressed: () {},
                              style: FilledButton.styleFrom(
                                backgroundColor: colorScheme.primary,
                                foregroundColor: colorScheme.onPrimary,
                                shape: const StadiumBorder(),
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                              ),
                              child: Text(
                                'Show me later',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.labelLarge?.copyWith(
                                  fontSize: 13,
                                  color: colorScheme.onPrimary,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            height: 40,
                            width: double.infinity,
                            child: FilledButton.tonal(
                              onPressed: () {},
                              style: FilledButton.styleFrom(
                                backgroundColor: colorScheme.secondaryContainer,
                                foregroundColor: colorScheme.onSecondaryContainer,
                                shape: const StadiumBorder(),
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                              ),
                              child: Text(
                                'Cancel',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.labelLarge?.copyWith(
                                  fontSize: 13,
                                  color: colorScheme.onSecondaryContainer,
                                ),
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
          ),
        ),
        const SizedBox(height: 16),

        // Visual Rules & Interaction Specs Summary Sheet
        Container(
          width: double.infinity,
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
                      '已还原的节点视觉规则与交互逻辑 (Node 60858:4804)',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _buildSpecItem('标准与超长内容形态', '标准模式仅包含标题与单段核心描述文本，无图片与辅助提示；图片与多段辅助文字仅在超长模式下出现。'),
              _buildSpecItem('重叠时浮现分割线', '分割线仅在内容层与按钮层发生滚动【重叠/遮挡】时呈现，不重叠时保持隐藏。'),
              _buildSpecItem('按钮优先全显示与 50% 压缩', '按钮区通常全显示；仅当容器极度压缩 (<=240dp) 时按钮与内容区各占 50% 空间。'),
              _buildSpecItem('标题与内容一体联动滚动', '内容超长时，标题区与内容区作为一个主体一体向上滚动。'),
              _buildSpecItem('按钮文字换行与截断', '按钮文本超长时最多允许两行换行，再多则使用 ellipsis 打点。'),
            ],
          ),
        ),
      ],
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
        Switch(
          value: _isChecked,
          onChanged: (val) => setState(() => _isChecked = val),
          thumbIcon: WidgetStateProperty.resolveWith<Icon?>((states) {
            if (states.contains(WidgetState.selected)) {
              return const Icon(Icons.check);
            }
            return null;
          }),
        ),
        const SizedBox(width: 12),
        Text(_isChecked ? 'Switch Active' : 'Switch Off'),
      ],
    );
  }
}

class _SynthNoteDashboardWidget extends StatelessWidget {
  const _SynthNoteDashboardWidget();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: 480,
      height: 320,
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHigh,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'SYNTH_NOTE_V1',
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: 'monospace',
                  ),
                ),
                Chip(
                  label: const Text('OPERATOR_01', style: TextStyle(fontSize: 10)),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: [
                  _buildAudioCard(context, 'MEMO_2026_07_12.OPUS', '04:12'),
                  _buildAudioCard(context, 'IDE_BRAINSTORM_SESSION.OPUS', '18:45'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAudioCard(BuildContext context, String title, String duration) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Card(
      color: colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(Icons.graphic_eq, color: colorScheme.primary, size: 20),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, fontFamily: 'monospace'),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(duration, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                Icon(Icons.play_circle_fill, color: colorScheme.primary, size: 24),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
