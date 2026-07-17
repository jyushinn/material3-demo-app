import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../agent_spec/agent_spec_models.dart';
import '../agent_spec/agent_component_registry.dart';
import '../agent_spec/agent_button_doc.dart';
import '../agent_spec/agent_button.dart';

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
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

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
              icon: Icon(Icons.code_outlined),
              text: 'Code Restorer & Inspector',
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _mainTabController,
        children: [
          const _AgentReadySpecTab(),
          const _CodeInspectorTab(),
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

class _CodeInspectorTab extends StatefulWidget {
  const _CodeInspectorTab();

  @override
  State<_CodeInspectorTab> createState() => _CodeInspectorTabState();
}

class _CodeInspectorTabState extends State<_CodeInspectorTab> {
  int _selectedPresetIndex = 0;

  final List<Map<String, dynamic>> _presets = [
    {
      'label': 'Basic Dialog Spec & Guidelines',
      'specs': {
        'containerWidth': '312dp (min: 280dp, max: 560dp)',
        'maxHeight': 'Portrait: 600dp, Landscape: 960dp',
        'titleArea': 'Fill container, wrap content',
        'contentArea': 'Fill container, wrap content',
        'actionsArea': 'Fill container, wrap content',
      },
      'dartCode': '''// Restored M3 Basic Dialog
class AdaptiveBasicDialog extends StatelessWidget {
  final String title;
  final Widget content;
  final List<Widget> actions;

  const AdaptiveBasicDialog({
    super.key,
    required this.title,
    required this.content,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 312, maxHeight: 600),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Text(title, style: Theme.of(context).textTheme.headlineSmall),
            ),
            Expanded(child: SingleChildScrollView(child: content)),
            Row(mainAxisAlignment: MainAxisAlignment: MainAxisAlignment.end, children: actions),
          ],
        ),
      ),
    );
  }
}''',
      'widget': const _DialogDemo(),
    },
    {
      'label': 'Surface Card Spec',
      'specs': {
        'backgroundColor': 'surfaceContainerHigh',
        'borderRadius': '16.0',
        'padding': '16.0',
      },
      'dartCode': '''Card(
  color: Theme.of(context).colorScheme.surfaceContainerHigh,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  child: const Padding(
    padding: EdgeInsets.all(16.0),
    child: Text('Surface Container Card'),
  ),
);''',
      'widget': const Card(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text('Surface Container High Card Preview'),
        ),
      ),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final current = _presets[_selectedPresetIndex];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Select Preset Spec Node:',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 16),
              DropdownButton<int>(
                value: _selectedPresetIndex,
                onChanged: (val) {
                  if (val != null) setState(() => _selectedPresetIndex = val);
                },
                items: List.generate(
                  _presets.length,
                  (index) => DropdownMenuItem(
                    value: index,
                    child: Text(_presets[index]['label'] as String),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          Wrap(
            spacing: 24,
            runSpacing: 24,
            children: [
              // Live Widget
              SizedBox(
                width: 340,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Live Component Preview', style: theme.textTheme.titleSmall),
                    const SizedBox(height: 8),
                    Center(child: current['widget'] as Widget),
                  ],
                ),
              ),

              // Generated Dart Code
              SizedBox(
                width: 500,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Generated Dart Code', style: theme.textTheme.titleSmall),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: SelectableText(
                        current['dartCode'] as String,
                        style: const TextStyle(fontFamily: 'monospace', fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DialogDemo extends StatelessWidget {
  const _DialogDemo();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: Container(
        width: 320,
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.info_outline, color: theme.colorScheme.primary, size: 36),
            const SizedBox(height: 12),
            Text('Basic Dialog Title', style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            Text(
              'This is a clean restored basic dialog layout following Material 3 specification.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              children: [
                TextButton(onPressed: () {}, child: const Text('Cancel')),
                FilledButton(onPressed: () {}, child: const Text('Confirm')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
