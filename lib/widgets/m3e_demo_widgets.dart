import 'package:flutter/material.dart';
import 'package:m3e_core/m3e_core.dart';

/// Shared M3 Expressive demo widget wrappers.
/// Extracted so they can be reused across multiple screens
/// (design_system_screen, buttons_screen, category_screens, etc.)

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
