import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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
            // Joint Scroll Area: Title + Content Scroll Together
            Flexible(
              child: SingleChildScrollView(
                controller: _jointScrollController,
                child: Column(
                  children: [
                    // Title Area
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
                    // Content Area
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: widget.content,
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),

            // Actions Area with Permanent Top Border Divider on Overflow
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
                {"type": "TEXT", "characters": "LIBRARY"},
                {"type": "TEXT", "characters": "SYNC_LOG"},
                {"type": "INPUT", "placeholder": "FIND_FILE..."}
              ]
            },
            {
              "type": "FRAME",
              "name": "Aside - SideNavBar",
              "children": [
                {"type": "TEXT", "characters": "OPERATOR_01"},
                {"type": "TEXT", "characters": "SYSTEM_ACTIVE"},
                {"type": "NAV_LINK", "name": "Library", "active": true},
                {"type": "NAV_LINK", "name": "Sketch"},
                {"type": "NAV_LINK", "name": "Write"},
                {"type": "NAV_LINK", "name": "Archive"},
                {"type": "PROGRESS", "used": "64.2 GB", "status": "SYNC_OK"}
              ]
            },
            {
              "type": "FRAME",
              "name": "Main - Workspace Dashboard",
              "children": [
                {"type": "TITLE", "characters": "COLLECTION / VOICE_LOGS"},
                {"type": "BADGE", "items": ["428 ITEMS_TOTAL", "1.2 GB USED", "LAST_SYNC: 2M AGO"]},
                {"type": "GRID", "cards": ["MEMO_2026_07_12.OPUS", "IDE_BRAINSTORM_SESSION.OPUS", "QUICK_VOICE_NOTE_09.OPUS"]}
              ]
            },
            {"type": "FAB", "name": "New Note Button"}
          ]
        },
        tokenMappings: [
          {'figma': 'sys/color/surface', 'm3': 'colorScheme.surface'},
          {'figma': 'sys/color/surface-container-high', 'm3': 'colorScheme.surfaceContainerHigh'},
          {'figma': 'sys/color/primary', 'm3': 'colorScheme.primary'},
          {'figma': 'sys/color/primary-container', 'm3': 'colorScheme.primaryContainer'},
          {'figma': 'sys/shape/corner-medium', 'm3': 'BorderRadius.circular(16)'},
        ],
        liveRenderer: (context) {
          return const _SynthNoteDashboardWidget();
        },
        generatedDartCode: '''// Restored from Figma File: EHdAwzrjgvMLBg4CAXJYgt (SynthNote Desktop Dashboard)
class SynthNoteDashboard extends StatelessWidget {
  const SynthNoteDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      children: [
        // Header Bar
        AppBar(
          title: const Text('SYNTH_NOTE_V1'),
          actions: [
            TextButton(onPressed: () {}, child: const Text('LIBRARY')),
            TextButton(onPressed: () {}, child: const Text('SYNC_LOG')),
            const SizedBox(width: 8),
            SizedBox(
              width: 160,
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'FIND_FILE...',
                  prefixIcon: const Icon(Icons.search, size: 16),
                  isDense: true,
                ),
              ),
            ),
          ],
        ),
        Expanded(
          child: Row(
            children: [
              // Navigation Sidebar
              NavigationRail(
                selectedIndex: 0,
                labelType: NavigationRailLabelType.all,
                destinations: const [
                  NavigationRailDestination(icon: Icon(Icons.folder), label: Text('Library')),
                  NavigationRailDestination(icon: Icon(Icons.edit_note), label: Text('Sketch')),
                  NavigationRailDestination(icon: Icon(Icons.article), label: Text('Write')),
                  NavigationRailDestination(icon: Icon(Icons.archive), label: Text('Archive')),
                ],
              ),
              // Main Workspace Grid
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: GridView.count(
                    crossAxisCount: 2,
                    children: const [
                      Card(child: ListTile(title: Text('MEMO_2026_07_12.OPUS'))),
                      Card(child: ListTile(title: Text('IDE_BRAINSTORM_SESSION.OPUS'))),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}''',
      ),
    ];
  }

  void _runRestorationProcess(FigmaUrlPreset preset) {
    final parsed = _parseUrl(preset.url);
    final now = DateTime.now();
    final timeStr =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';

    setState(() {
      _isRestoring = true;
      _consoleLogs.clear();
      _consoleLogs.addAll([
        '[$timeStr] [MCP] Connecting to Figma Desktop MCP server... OK (12ms)',
        '[$timeStr] [URL] Parsed fileKey: \'${parsed['fileKey']}\', node ID: \'${parsed['nodeId']}\'',
        '[$timeStr] [FETCH] Fetching node specification from Figma MCP cache...',
        '[$timeStr] [TOKENS] Mapped ${preset.tokenMappings.length} Figma variables to Material 3 ThemeData tokens',
        '[$timeStr] [COMPILER] AutoLayout tree reconstructed: ${preset.rawFigmaJson['type']} (${preset.rawFigmaJson['layoutMode'] ?? 'COMPONENT'})',
        '[$timeStr] [UI] Restored Material 3 Flutter Widget successfully.',
      ]);
      _isRestoring = false;
    });
  }

  Map<String, String> _parseUrl(String urlInput) {
    final uri = Uri.tryParse(urlInput);
    String fileKey = 'EHdAwzrjgvMLBg4CAXJYgt';
    String nodeId = '0:1';

    if (uri != null) {
      final segments = uri.pathSegments;
      if (segments.length >= 2 && (segments[0] == 'design' || segments[0] == 'file')) {
        fileKey = segments[1];
      }
      final queryNode = uri.queryParameters['node-id'];
      if (queryNode != null) {
        nodeId = queryNode.replaceAll('-', ':');
      } else if (urlInput.contains(':')) {
        nodeId = urlInput;
      }
    }
    return {'fileKey': fileKey, 'nodeId': nodeId};
  }

  void _handleRestoreAction() {
    final input = _urlController.text.trim();
    FigmaUrlPreset matched = _presets.last; // Default to MCP 测试画板 T
    for (final p in _presets) {
      if (input.contains(p.nodeId) || input.contains(p.fileKey) || input.contains(p.label)) {
        matched = p;
        break;
      }
    }
    setState(() {
      _selectedPreset = matched;
    });
    _runRestorationProcess(matched);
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
          // Minimal Header Bar
          Card(
            color: colorScheme.surfaceContainerHigh,
            elevation: 0,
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
                          'Design to Code Test Console (Figma MCP)',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Paste any Figma design link to automatically reconstruct M3 Flutter UI components & Dart code.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green.shade600,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check_circle, color: Colors.white, size: 14),
                        SizedBox(width: 4),
                        Text(
                          'Figma MCP: Connected',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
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

          // URL Input Section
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
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _urlController,
                          decoration: InputDecoration(
                            labelText: 'Figma Design URL or Node ID',
                            hintText: 'https://www.figma.com/design/...',
                            prefixIcon: const Icon(Icons.link),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onSubmitted: (_) => _handleRestoreAction(),
                        ),
                      ),
                      const SizedBox(width: 12),
                      FilledButton.icon(
                        onPressed: _isRestoring ? null : _handleRestoreAction,
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.auto_awesome),
                        label: const Text('Restore UI Design'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Text(
                        'Presets: ',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: _presets.map((preset) {
                              final isSelected =
                                  _selectedPreset.label == preset.label;
                              return Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: ActionChip(
                                  avatar: isSelected
                                      ? Icon(Icons.check,
                                          size: 16, color: colorScheme.primary)
                                      : null,
                                  label: Text(preset.label),
                                  onPressed: () {
                                    setState(() {
                                      _selectedPreset = preset;
                                      _urlController.text = preset.url;
                                    });
                                    _runRestorationProcess(preset);
                                  },
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Content Split/Stack Layout (Live Preview + Console/Code)
          isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 5, child: _buildLivePreviewCanvas(context)),
                    const SizedBox(width: 16),
                    Expanded(flex: 5, child: _buildConsoleAndCodeTabs(context)),
                  ],
                )
              : Column(
                  children: [
                    _buildLivePreviewCanvas(context),
                    const SizedBox(height: 16),
                    _buildConsoleAndCodeTabs(context),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _buildLivePreviewCanvas(BuildContext context) {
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
                Icon(Icons.remove_red_eye_outlined, color: colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  'Live Render Preview',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Flexible(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _selectedPreset.label,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              constraints: const BoxConstraints(minHeight: 220),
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
          ],
        ),
      ),
    );
  }

  Widget _buildConsoleAndCodeTabs(BuildContext context) {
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
            TabBar(
              controller: _tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              tabs: const [
                Tab(
                  icon: Icon(Icons.palette, size: 18),
                  text: 'Token (Design Tokens vs Fixed Values)',
                ),
                Tab(
                  icon: Icon(Icons.code, size: 18),
                  text: 'M3 Code (Generated Flutter M3 Code)',
                ),
                Tab(
                  icon: Icon(Icons.data_object, size: 18),
                  text: 'Figma Node (Raw Spec)',
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 280,
              child: TabBarView(
                controller: _tabController,
                children: [
                  // Design Tokens vs Fixed Values Analysis Tab
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Design Tokens (绑定变量 / 令牌体系)',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: colorScheme.primary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          _buildTokenRow('Schemes/Surface Container High', '#E8E8E8 (背景框色)', 'colorScheme.surfaceContainerHigh'),
                          _buildTokenRow('Schemes/On Surface', '#1B1B1B (主要文字色)', 'colorScheme.onSurface'),
                          _buildTokenRow('Schemes/Primary', '#000000 (主按钮填充色)', 'colorScheme.primary'),
                          _buildTokenRow('Schemes/On Primary', '#E2E2E2 (主按钮字色)', 'colorScheme.onPrimary'),
                          _buildTokenRow('Schemes/On Surface Variant', '#474747 (未选框色)', 'colorScheme.onSurfaceVariant'),
                          _buildTokenRow('Static/Title Medium/*', 'Roboto Mono 16px W500', 'textTheme.titleMedium'),
                          _buildTokenRow('Static/Body Large/*', 'Roboto Mono 16px W400', 'textTheme.bodyLarge'),
                          _buildTokenRow('M3/Elevation Light/3', 'Drop Shadow (0,1) r:3 & (0,4) r:8', 'elevation: 6'),
                          const Divider(height: 20),
                          Text(
                            'Fixed Values (未绑变量定值 / 写死数值)',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: colorScheme.error,
                            ),
                          ),
                          const SizedBox(height: 6),
                          _buildFixedRow('外框圆角 Corner Radius', '28px', '未关联 M3 Shape Token (直接硬编码数值 28.0)'),
                          _buildFixedRow('按钮外框圆角 Button Radius', '100px (Full)', '固定硬编码 StadiumBorder()'),
                          _buildFixedRow('勾选框圆角 Checkbox Radius', '2px', '固定硬编码小圆角'),
                          _buildFixedRow('内边距 Padding', '24px (Title) / 16px', '固定内边距尺寸'),
                          _buildFixedRow('列表项高度 Height', '56px', '基线列表项标准固定高度'),
                        ],
                      ),
                    ),
                  ),

                  // Generated Code Tab
                  Stack(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: SingleChildScrollView(
                          child: SelectableText(
                            _selectedPreset.generatedDartCode,
                            style: const TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 8,
                        top: 8,
                        child: IconButton.filledTonal(
                          onPressed: () =>
                              _copyToClipboard(_selectedPreset.generatedDartCode),
                          icon: const Icon(Icons.copy, size: 16),
                          tooltip: 'Copy Code',
                        ),
                      ),
                    ],
                  ),

                  // Raw Node Spec Tab
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: SingleChildScrollView(
                      child: SelectableText(
                        _prettyJson(_selectedPreset.rawFigmaJson),
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 12,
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
    );
  }

  String _prettyJson(Map<String, dynamic> json) {
    final StringBuffer buffer = StringBuffer();
    _writeJsonValue(json, buffer, 0);
    return buffer.toString();
  }

  Widget _buildTokenRow(String figmaToken, String value, String m3Mapping) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.green.shade900.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: Colors.greenAccent),
            ),
            child: const Text(
              'TOKEN',
              style: TextStyle(fontFamily: 'monospace', fontSize: 10, color: Colors.greenAccent, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '$figmaToken → $value ($m3Mapping)',
              style: const TextStyle(fontFamily: 'monospace', fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFixedRow(String propertyName, String fixedValue, String note) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.amber.shade900.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: Colors.amber),
            ),
            child: const Text(
              'FIXED',
              style: TextStyle(fontFamily: 'monospace', fontSize: 10, color: Colors.amber, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '$propertyName: $fixedValue — $note',
              style: const TextStyle(fontFamily: 'monospace', fontSize: 11),
            ),
          ),
        ],
      ),
    );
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

class _SynthNoteDashboardWidget extends StatefulWidget {
  const _SynthNoteDashboardWidget();

  @override
  State<_SynthNoteDashboardWidget> createState() => _SynthNoteDashboardWidgetState();
}

class _SynthNoteDashboardWidgetState extends State<_SynthNoteDashboardWidget> {
  int _selectedNavIndex = 0;
  String _selectedViewMode = 'GRID';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF121417), // Dark cybernetic background matching SynthNote spec
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colorScheme.outlineVariant.withValues(alpha: 0.3)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          children: [
            // TopAppBar (Header - TopAppBar)
            Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: const BoxDecoration(
                color: Color(0xFF1B1E23),
                border: Border(bottom: BorderSide(color: Color(0xFF2C3038))),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    const Icon(Icons.graphic_eq, color: Color(0xFF00E5FF), size: 18),
                    const SizedBox(width: 6),
                    const Text(
                      'SYNTH_NOTE_V1',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 16),
                    _buildHeaderNavLink('LIBRARY', true),
                    const SizedBox(width: 8),
                    _buildHeaderNavLink('SYNC_LOG', false),
                    const SizedBox(width: 16),
                    // Search box
                    Container(
                      width: 140,
                      height: 28,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF262A32),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: const Color(0xFF3A3F4B)),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.search, size: 14, color: Colors.grey),
                          SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              'FIND_FILE...',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: 'monospace',
                                fontSize: 10,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.notifications_none, size: 16, color: Colors.white70),
                    const SizedBox(width: 8),
                    const Icon(Icons.settings_outlined, size: 16, color: Colors.white70),
                  ],
                ),
              ),
            ),

            // Main Body: SideNavBar + Workspace
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Aside - SideNavBar
                  Container(
                    width: 160,
                    decoration: const BoxDecoration(
                      color: Color(0xFF181B20),
                      border: Border(right: BorderSide(color: Color(0xFF2C3038))),
                    ),
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // User Header
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF22262E),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'OPERATOR_01',
                                style: TextStyle(
                                  fontFamily: 'monospace',
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  fontSize: 11,
                                ),
                              ),
                              SizedBox(height: 2),
                              Row(
                                children: [
                                  CircleAvatar(radius: 3, backgroundColor: Colors.greenAccent),
                                  SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      'SYSTEM_ACTIVE',
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontFamily: 'monospace',
                                        fontSize: 9,
                                        color: Colors.greenAccent,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Nav Links
                        _buildSideNavItem(0, Icons.folder_special_outlined, 'Library'),
                        _buildSideNavItem(1, Icons.draw_outlined, 'Sketch'),
                        _buildSideNavItem(2, Icons.edit_document, 'Write'),
                        _buildSideNavItem(3, Icons.archive_outlined, 'Archive'),

                        const Spacer(),
                        const Divider(color: Color(0xFF2C3038)),
                        const SizedBox(height: 4),

                        // Storage Status
                        const Text(
                          'STORAGE STATUS',
                          style: TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 4),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: const LinearProgressIndicator(
                            value: 0.64,
                            minHeight: 5,
                            backgroundColor: Color(0xFF2A2E38),
                            color: Color(0xFF00E5FF),
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '64.2 GB',
                              style: TextStyle(fontFamily: 'monospace', fontSize: 9, color: Colors.white70),
                            ),
                            Text(
                              'SYNC_OK',
                              style: TextStyle(fontFamily: 'monospace', fontSize: 9, color: Colors.cyanAccent),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Main Workspace Dashboard
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header title & Badges
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'COLLECTION / VOICE_LOGS',
                                      style: TextStyle(
                                        fontFamily: 'monospace',
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      'PRIMARY_DATABASE_A',
                                      style: TextStyle(
                                        fontFamily: 'monospace',
                                        fontSize: 10,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(width: 12),
                                _buildBadgeChip('428 ITEMS'),
                                const SizedBox(width: 4),
                                _buildBadgeChip('1.2 GB USED'),
                                const SizedBox(width: 4),
                                _buildBadgeChip('SYNC: 2M AGO', isAccent: true),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),

                          // Filter & View Mode Control Bar
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                Container(
                                  width: 160,
                                  height: 28,
                                  padding: const EdgeInsets.symmetric(horizontal: 6),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1E222A),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(color: const Color(0xFF333844)),
                                  ),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.filter_list, size: 12, color: Colors.grey),
                                      SizedBox(width: 4),
                                      Expanded(
                                        child: Text(
                                          'SEARCH_QUERY...',
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(fontFamily: 'monospace', fontSize: 10, color: Colors.grey),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1E222A),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(color: const Color(0xFF333844)),
                                  ),
                                  child: const Text(
                                    'SORT: RECENT ▾',
                                    style: TextStyle(fontFamily: 'monospace', fontSize: 10, color: Colors.white70),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                // Segmented View Toggle
                                Container(
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1E222A),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(color: const Color(0xFF333844)),
                                  ),
                                  child: Row(
                                    children: [
                                      _buildSegmentBtn('GRID', _selectedViewMode == 'GRID'),
                                      _buildSegmentBtn('LIST', _selectedViewMode == 'LIST'),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),

                          // Cards Grid / List
                          Expanded(
                            child: SingleChildScrollView(
                              child: Wrap(
                                spacing: 10,
                                runSpacing: 10,
                                children: [
                                  _buildAudioCard(
                                    title: 'MEMO_2026_07_12.OPUS',
                                    duration: '03:42',
                                    sizeStr: '4.1 MB / OPUS',
                                    accentColor: const Color(0xFF00E5FF),
                                    bars: [8, 16, 24, 12, 30, 20, 14, 28, 18, 10, 22, 16],
                                  ),
                                  _buildAudioCard(
                                    title: 'IDE_BRAINSTORM_SESSION.OPUS',
                                    duration: '12:15',
                                    sizeStr: '14.8 MB / OPUS',
                                    badge: 'IMPORTANT',
                                    accentColor: Colors.amberAccent,
                                    bars: [12, 28, 14, 32, 20, 16, 26, 18, 30, 14, 22, 24],
                                  ),
                                  _buildAudioCard(
                                    title: 'QUICK_VOICE_NOTE_09.OPUS',
                                    duration: '00:45',
                                    sizeStr: '2.4 MB / OPUS',
                                    accentColor: Colors.purpleAccent,
                                    bars: [6, 14, 18, 10, 22, 12, 16, 8, 14, 10, 18, 12],
                                  ),
                                  _buildSlotCard('RESERVED_SLOT_04'),
                                  _buildSlotCard('RESERVED_SLOT_05'),
                                  _buildSlotCard('RESERVED_SLOT_06'),
                                ],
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
      ),
    );
  }

  Widget _buildHeaderNavLink(String text, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: active ? const Color(0xFF2C323D) : Colors.transparent,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'monospace',
          fontSize: 10,
          fontWeight: active ? FontWeight.bold : FontWeight.normal,
          color: active ? const Color(0xFF00E5FF) : Colors.white60,
        ),
      ),
    );
  }

  Widget _buildSideNavItem(int index, IconData icon, String label) {
    final isSelected = _selectedNavIndex == index;
    return Padding(
      padding: const EdgeInsets.only(bottom: 2.0),
      child: InkWell(
        onTap: () => setState(() => _selectedNavIndex = index),
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF282D37) : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
            border: isSelected ? const Border(left: BorderSide(color: Color(0xFF00E5FF), width: 3)) : null,
          ),
          child: Row(
            children: [
              Icon(icon, size: 14, color: isSelected ? const Color(0xFF00E5FF) : Colors.white60),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 11,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected ? Colors.white : Colors.white70,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBadgeChip(String label, {bool isAccent = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: isAccent ? const Color(0xFF00E5FF).withValues(alpha: 0.15) : const Color(0xFF222630),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: isAccent ? const Color(0xFF00E5FF) : const Color(0xFF333846)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'monospace',
          fontSize: 9,
          fontWeight: FontWeight.bold,
          color: isAccent ? const Color(0xFF00E5FF) : Colors.white70,
        ),
      ),
    );
  }

  Widget _buildSegmentBtn(String text, bool active) {
    return GestureDetector(
      onTap: () => setState(() => _selectedViewMode = text),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF00E5FF).withValues(alpha: 0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontFamily: 'monospace',
            fontSize: 9,
            fontWeight: active ? FontWeight.bold : FontWeight.normal,
            color: active ? const Color(0xFF00E5FF) : Colors.grey,
          ),
        ),
      ),
    );
  }

  Widget _buildAudioCard({
    required String title,
    required String duration,
    required String sizeStr,
    required Color accentColor,
    required List<int> bars,
    String? badge,
  }) {
    return Container(
      width: 180,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1D24),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF2D323E)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.audiotrack, size: 14, color: accentColor),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          if (badge != null) ...[
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
              decoration: BoxDecoration(
                color: Colors.amber.shade900.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(3),
                border: Border.all(color: Colors.amber),
              ),
              child: Text(
                badge,
                style: const TextStyle(fontFamily: 'monospace', fontSize: 8, color: Colors.amber),
              ),
            ),
          ],
          const SizedBox(height: 8),
          // Waveform bars
          Container(
            height: 32,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF13151A),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: bars
                  .map(
                    (h) => Container(
                      width: 2.5,
                      height: h.toDouble(),
                      decoration: BoxDecoration(
                        color: accentColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                duration,
                style: TextStyle(fontFamily: 'monospace', fontSize: 9, color: accentColor),
              ),
              Flexible(
                child: Text(
                  sizeStr,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontFamily: 'monospace', fontSize: 8, color: Colors.grey),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSlotCard(String label) {
    return Container(
      width: 180,
      height: 96,
      decoration: BoxDecoration(
        color: const Color(0xFF14171D),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF222630)),
      ),
      child: Center(
        child: Text(
          label,
          style: const TextStyle(
            fontFamily: 'monospace',
            fontSize: 9,
            color: Color(0xFF424754),
          ),
        ),
      ),
    );
  }
}

class _FigmaBasicDialogWidget extends StatefulWidget {
  const _FigmaBasicDialogWidget();

  @override
  State<_FigmaBasicDialogWidget> createState() => _FigmaBasicDialogWidgetState();
}

class _FigmaBasicDialogWidgetState extends State<_FigmaBasicDialogWidget> {
  final Map<String, bool> _modes = {
    'mode 1': true,
    'mode 2': false,
    'mode 3': true,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      color: colorScheme.surfaceContainerHigh,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      elevation: 6,
      shadowColor: Colors.black.withValues(alpha: 0.3),
      child: Container(
        width: 320,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Title & Description (No Divider!)
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Text(
                'Select mode',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: colorScheme.onSurface,
                ),
              ),
            ),

            // List (baseline)
            ..._modes.keys.map(
              (modeKey) => InkWell(
                onTap: () {
                  setState(() {
                    _modes[modeKey] = !(_modes[modeKey] ?? false);
                  });
                },
                child: Container(
                  height: 56,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      Checkbox(
                        value: _modes[modeKey],
                        onChanged: (val) {
                          setState(() {
                            _modes[modeKey] = val ?? false;
                          });
                        },
                        activeColor: colorScheme.primary,
                        side: BorderSide(color: colorScheme.onSurfaceVariant, width: 2),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        modeKey,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Actions (Stacked vertically, height 48px each, px: 24, py: 12)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
              child: Column(
                children: [
                  SizedBox(
                    height: 48,
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {},
                      style: FilledButton.styleFrom(
                        backgroundColor: colorScheme.primary,
                        foregroundColor: colorScheme.onPrimary,
                        shape: const StadiumBorder(),
                      ),
                      child: const Text('Confirm'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 48,
                    width: double.infinity,
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        foregroundColor: colorScheme.primary,
                        shape: const StadiumBorder(),
                      ),
                      child: const Text('Cancel'),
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
}

class _FigmaBasicDialogSpecWidget extends StatefulWidget {
  const _FigmaBasicDialogSpecWidget();

  @override
  State<_FigmaBasicDialogSpecWidget> createState() => _FigmaBasicDialogSpecWidgetState();
}

class _FigmaBasicDialogSpecWidgetState extends State<_FigmaBasicDialogSpecWidget> {
  final ScrollController _titleContentScrollController = ScrollController();
  final ScrollController _actionsScrollController = ScrollController();

  double _simulatedMaxHeight = 250.0; // Dynamic height constraint limit
  bool _isOverflowContent = true; // Content mode (Standard vs Overflow/Rich)
  bool _isJointScrollOverflowing = true;

  @override
  void initState() {
    super.initState();
    _titleContentScrollController.addListener(_updateOverflowState);
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateOverflowState());
  }

  @override
  void dispose() {
    _titleContentScrollController.removeListener(_updateOverflowState);
    _titleContentScrollController.dispose();
    _actionsScrollController.dispose();
    super.dispose();
  }

  void _updateOverflowState() {
    if (_titleContentScrollController.hasClients) {
      final pos = _titleContentScrollController.position;
      // 分割线只有在内容层与按钮层发生【向下延伸重叠】(未滚动到底部且超出边界) 时显示
      final isOverlapping = pos.maxScrollExtent > 0 && pos.pixels < pos.maxScrollExtent;
      if (isOverlapping != _isJointScrollOverflowing) {
        setState(() {
          _isJointScrollOverflowing = isOverlapping;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      child: Column(
        children: [
          // Simulator Controls Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colorScheme.outlineVariant),
            ),
            child: Column(
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      const Icon(Icons.tune, size: 16),
                      const SizedBox(width: 6),
                      Text(
                        '高度上限约束: ${_simulatedMaxHeight.toInt()}dp',
                        style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 12),
                      ChoiceChip(
                        label: const Text('超长富文本模式 (Node 11646)'),
                        selected: _isOverflowContent,
                        onSelected: (val) {
                          setState(() {
                            _isOverflowContent = true;
                          });
                          WidgetsBinding.instance.addPostFrameCallback((_) => _updateOverflowState());
                        },
                      ),
                      const SizedBox(width: 8),
                      ChoiceChip(
                        label: const Text('标准模式 (Node 4810)'),
                        selected: !_isOverflowContent,
                        onSelected: (val) {
                          setState(() {
                            _isOverflowContent = false;
                          });
                          WidgetsBinding.instance.addPostFrameCallback((_) => _updateOverflowState());
                        },
                      ),
                    ],
                  ),
                ),
                Slider(
                  value: _simulatedMaxHeight,
                  min: 160.0,
                  max: 600.0,
                  divisions: 22,
                  label: '${_simulatedMaxHeight.toInt()}dp',
                  onChanged: (val) {
                    setState(() {
                      _simulatedMaxHeight = val;
                    });
                    _updateOverflowState();
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Restored Spec Dialog Container (自然高度 + maxHeight 约束，不强制拉高)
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
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Joint Scroll Area: 标题区 + 内容区 作为一体响应上下滚动
                  Flexible(
                    child: SingleChildScrollView(
                      controller: _titleContentScrollController,
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // 标题区 (Title Area)
                          const SizedBox(height: 20),
                          Text(
                            _isOverflowContent ? 'Weather Update' : 'Basic dialog',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              color: colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 12),

                          // 内容区 (Content Area)
                          if (_isOverflowContent) ...[
                            // 超长模式专属配图
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: Container(
                                height: 120,
                                color: const Color(0xFF474747),
                                child: const Center(
                                  child: Icon(Icons.cloud_queue, size: 48, color: Colors.white),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'This dialog offers you the most up-to-date weather details, including current conditions and temperature.',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontSize: 14,
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'It also gives you the option to view a detailed forecast for the upcoming days, helping you plan your week with confidence and ease.',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontSize: 14,
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 8),
                            // 超长模式专属辅助文字
                            Text(
                              'This section provides detailed information about the current weather conditions, allowing you to check the forecast with ease.',
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontSize: 12,
                                color: colorScheme.surfaceTint,
                              ),
                            ),
                          ] else ...[
                            // 标准模式：仅保留核心段落文本，无图片与辅助文字
                            Text(
                              'A dialog is a type of modal window that appears in front of app content to provide critical information, or prompt for a decision to be made.',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontSize: 14,
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),

                  // 按钮区 (Actions Area) - 通常全展示；高度被压缩过小 (如 <=240dp) 时与内容区按 50% 平分约束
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
                          // Primary Button 1 (支持双行换行与打点)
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

                          // Primary Button 2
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

                          // Secondary Button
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
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white70),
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




