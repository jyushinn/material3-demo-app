import 'package:flutter/material.dart';

class DisplaysScreen extends StatefulWidget {
  const DisplaysScreen({super.key});

  @override
  State<DisplaysScreen> createState() => _DisplaysScreenState();
}

class _DisplaysScreenState extends State<DisplaysScreen> {
  bool _showBanner = false;
  final PageController _pageController = PageController();
  final ScrollController _scrollbarController = ScrollController();
  int _currentPageIndex = 0;

  // List selection states
  int _selectedRadioGrouped = 1;
  int _selectedRadioUngrouped = 1;
  final Set<int> _checkedGrouped = {0};
  final Set<int> _checkedUngrouped = {1};
  late List<String> _reorderableItems;
  ListTileControlAffinity _controlAffinity = ListTileControlAffinity.leading;

  @override
  void initState() {
    super.initState();
    _reorderableItems = List.generate(5, (index) => 'List Item ${String.fromCharCode(65 + index)}');
  }

  @override
  void dispose() {
    _pageController.dispose();
    _scrollbarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Information Display & Feedback',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            'Cards hold content and actions. Badges, Progress Indicators, and Tooltips display state and information. Snackbars and Banners provide feedback.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24.0),

          // Banner Demo (if active)
          if (_showBanner)
            MaterialBanner(
              content: const Text('This is a Material 3 Banner. It displays important message and requires user action to dismiss.'),
              leading: const CircleAvatar(child: Icon(Icons.info_outline)),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    setState(() {
                      _showBanner = false;
                    });
                  },
                  child: const Text('DISMISS'),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text('LEARN MORE'),
                ),
              ],
            ),
          if (_showBanner) const SizedBox(height: 16.0),

          // Cards Card
          _buildComponentCard(
            title: 'Cards',
            child: GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 1,
              crossAxisSpacing: 12.0,
              mainAxisSpacing: 12.0,
              childAspectRatio: 1.5,
              children: [
                // Elevated Card
                Card(
                  elevation: 2, // Standard M3 elevated card
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Elevated Card',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8.0),
                        const Text('Has a subtle drop shadow and a container matching light/dark colors.'),
                      ],
                    ),
                  ),
                ),
                // Filled Card
                Card(
                  elevation: 0,
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Filled Card',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8.0),
                        const Text('Uses a filled background color instead of shadow elevation.'),
                      ],
                    ),
                  ),
                ),
                // Outlined Card
                Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    borderRadius: const BorderRadius.all(Radius.circular(12)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Outlined Card',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8.0),
                        const Text('Defined by a boundary outline without filled surface color or shadow.'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Badges & Tooltips
          _buildComponentCard(
            title: 'Badges & Tooltips (Plain & Rich)',
            child: Wrap(
              spacing: 24.0,
              runSpacing: 16.0,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Small Badge: '),
                    const SizedBox(width: 8.0),
                    Badge(
                      child: IconButton(
                        icon: const Icon(Icons.notifications),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Count Badge (15): '),
                    const SizedBox(width: 8.0),
                    Badge(
                      label: const Text('15'),
                      child: IconButton(
                        icon: const Icon(Icons.mail),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Overflow Badge (99+): '),
                    const SizedBox(width: 8.0),
                    Badge(
                      label: const Text('99+'),
                      child: IconButton(
                        icon: const Icon(Icons.chat_bubble),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Plain Tooltip: '),
                    const SizedBox(width: 8.0),
                    Tooltip(
                      message: 'System Settings & Preferences',
                      child: IconButton(
                        icon: const Icon(Icons.settings),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Rich Tooltip: '),
                    const SizedBox(width: 8.0),
                    Tooltip(
                      richMessage: WidgetSpan(
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text('Rich Tooltip Title', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                              SizedBox(height: 4),
                              Text('Detailed explanatory text inside M3 rich tooltip span.', style: TextStyle(fontSize: 12, color: Colors.white70)),
                            ],
                          ),
                        ),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.info),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Progress Indicators
          _buildComponentCard(
            title: 'Progress Indicators (Determinate, Indeterminate, Custom Track)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Circular Progress (Indeterminate & Determinate):'),
                const SizedBox(height: 16.0),
                Row(
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(width: 24.0),
                    const CircularProgressIndicator(value: 0.7, strokeWidth: 6.0),
                    const SizedBox(width: 12.0),
                    Text('70%', style: Theme.of(context).textTheme.labelLarge),
                  ],
                ),
                const SizedBox(height: 24.0),
                const Text('Linear Progress (Indeterminate & Determinate):'),
                const SizedBox(height: 16.0),
                const LinearProgressIndicator(),
                const SizedBox(height: 16.0),
                LinearProgressIndicator(
                  value: 0.4,
                  minHeight: 8.0,
                  borderRadius: BorderRadius.circular(4.0),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Feedback Trigger Buttons
          _buildComponentCard(
            title: 'Feedback (Snackbars & Banners)',
            child: Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              children: [
                FilledButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('This is a Material 3 Snackbar!'),
                        behavior: SnackBarBehavior.floating,
                        action: SnackBarAction(
                          label: 'UNDO',
                          onPressed: () {},
                        ),
                      ),
                    );
                  },
                  child: const Text('Show Snackbar'),
                ),
                OutlinedButton(
                  onPressed: () {
                    setState(() {
                      _showBanner = !_showBanner;
                    });
                  },
                  child: Text(_showBanner ? 'Hide Banner' : 'Show Banner'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Lists & Subheaders Card
          _buildComponentCard(
            title: 'Lists & Subheaders (列表与打组设计)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Section 1: Contained Group (打组列表 - Card)
                Text(
                  'Grouped Segmented List (M3 Expressive 打组与分段间距设计)',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  'M3 Expressive utilizes segmented gaps and filled list items to define a list group. Checkboxes/Radios default to the leading edge (head), while reorder handles reside on the trailing edge (tail).',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 16.0),
                       Wrap(
                  spacing: 8.0,
                  runSpacing: 8.0,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text('Control Position (单选/多选位置): '),
                    ChoiceChip(
                      label: const Text('Leading (头部 / 默认)'),
                      selected: _controlAffinity == ListTileControlAffinity.leading,
                      onSelected: (bool selected) {
                        if (selected) {
                          setState(() {
                            _controlAffinity = ListTileControlAffinity.leading;
                          });
                        }
                      },
                    ),
                    ChoiceChip(
                      label: const Text('Trailing (尾部 / 备选)'),
                      selected: _controlAffinity == ListTileControlAffinity.trailing,
                      onSelected: (bool selected) {
                        if (selected) {
                          setState(() {
                            _controlAffinity = ListTileControlAffinity.trailing;
                          });
                        }
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16.0),
                // Segmented Card Items (M3 Expressive style)
                Material(
                  color: Theme.of(context).colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(16.0),
                  clipBehavior: Clip.antiAlias,
                  child: CheckboxListTile(
                    value: _checkedGrouped.contains(0),
                    controlAffinity: _controlAffinity,
                    onChanged: (val) {
                      setState(() {
                        if (val == true) {
                          _checkedGrouped.add(0);
                        } else {
                          _checkedGrouped.remove(0);
                        }
                      });
                    },
                    title: const Text('Multi-choice Item (Checkbox)'),
                    subtitle: const Text('Checkboxes default to the leading edge.'),
                  ),
                ),
                const SizedBox(height: 8.0), // Segmented gap
                Material(
                  color: Theme.of(context).colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(16.0),
                  clipBehavior: Clip.antiAlias,
                  child: RadioListTile<int>(
                    value: 1,
                    groupValue: _selectedRadioGrouped,
                    controlAffinity: _controlAffinity,
                    onChanged: (val) {
                      if (val != null) {
                        setState(() {
                          _selectedRadioGrouped = val;
                        });
                      }
                    },
                    title: const Text('Single-choice Item (Radio)'),
                    subtitle: const Text('Radio buttons default to the leading edge.'),
                  ),
                ),
                const SizedBox(height: 8.0), // Segmented gap
                Material(
                  color: Theme.of(context).colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(16.0),
                  clipBehavior: Clip.antiAlias,
                  child: RadioListTile<int>(
                    value: 2,
                    groupValue: _selectedRadioGrouped,
                    controlAffinity: _controlAffinity,
                    onChanged: (val) {
                      if (val != null) {
                        setState(() {
                          _selectedRadioGrouped = val;
                        });
                      }
                    },
                    title: const Text('Single-choice Option 2 (Radio)'),
                    subtitle: const Text('Radio buttons default to the leading edge.'),
                  ),
                ),
                const SizedBox(height: 8.0), // Segmented gap
                Material(
                  color: Theme.of(context).colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(16.0),
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                      child: const Icon(Icons.touch_app, size: 16),
                    ),
                    title: const Text('Draggable Item (Drag Handle)'),
                    subtitle: const Text('Drag handles are positioned on the trailing edge.'),
                    trailing: const Icon(Icons.drag_handle),
                  ),
                ),
                const SizedBox(height: 24.0),

                // Section 2: Uncontained Group (不打组列表 - Gaps/Dividers)
                Text(
                  'Ungrouped List (未打组列表 - 间隙分割)',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8.0),
                CheckboxListTile(
                  value: _checkedUngrouped.contains(0),
                  controlAffinity: _controlAffinity,
                  onChanged: (val) {
                    setState(() {
                      if (val == true) {
                        _checkedUngrouped.add(0);
                      } else {
                        _checkedUngrouped.remove(0);
                      }
                    });
                  },
                  title: const Text('Ungrouped Multi-choice Checkbox'),
                  subtitle: const Text('Checkbox position matches selection affinity'),
                ),
                const Divider(height: 1, indent: 16),
                RadioListTile<int>(
                  value: 1,
                  groupValue: _selectedRadioUngrouped,
                  controlAffinity: _controlAffinity,
                  onChanged: (val) {
                    if (val != null) {
                      setState(() {
                        _selectedRadioUngrouped = val;
                      });
                    }
                  },
                  title: const Text('Ungrouped Single-choice Radio'),
                  subtitle: const Text('Radio position matches selection affinity'),
                ),
                const Divider(height: 1, indent: 16),
                ListTile(
                  title: const Text('Ungrouped Draggable Item'),
                  subtitle: const Text('Drag handle remains on the trailing edge (tail)'),
                  trailing: const Icon(Icons.drag_handle),
                ),
                const SizedBox(height: 24.0),

                // Section 3: Functional Reorderable List (可拖拽列表演示)
                Text(
                  'Reorderable List Demo (拖拽列表演示)',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8.0),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: ReorderableListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    buildDefaultDragHandles: false,
                    itemCount: _reorderableItems.length,
                    onReorder: (oldIndex, newIndex) {
                      setState(() {
                        if (oldIndex < newIndex) {
                          newIndex -= 1;
                        }
                        final item = _reorderableItems.removeAt(oldIndex);
                        _reorderableItems.insert(newIndex, item);
                      });
                    },
                    itemBuilder: (context, index) {
                      final item = _reorderableItems[index];
                      return ListTile(
                        key: ValueKey(item),
                        leading: CircleAvatar(
                          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                          child: Text(
                            '${index + 1}',
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.onPrimaryContainer,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        title: Text(item),
                        subtitle: const Text('Hold and drag from the trailing handle to reorder.'),
                        trailing: ReorderableDragStartListener(
                          index: index,
                          child: const Icon(Icons.drag_handle),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Scrollbar Card
          _buildComponentCard(
            title: 'Scrollbars (滚动条)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('A scrollable container wrapped with an explicit, styled Scrollbar:'),
                const SizedBox(height: 12.0),
                Container(
                  height: 150,
                  decoration: BoxDecoration(
                    border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Scrollbar(
                    controller: _scrollbarController,
                    thumbVisibility: true,
                    thickness: 8.0,
                    radius: const Radius.circular(4.0),
                    child: ListView.builder(
                      controller: _scrollbarController,
                      itemCount: 20,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text('Scrollable Item #${index + 1}'),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Page Indicator Card
          _buildComponentCard(
            title: 'Page Indicators (页面指示器)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('A PageView linked to interactive Carousel Indicator Dots:'),
                const SizedBox(height: 12.0),
                SizedBox(
                  height: 120,
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (int index) {
                      setState(() {
                        _currentPageIndex = index;
                      });
                    },
                    children: [
                      Container(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        alignment: Alignment.center,
                        child: Text(
                          'Slide Page 1',
                          style: TextStyle(color: Theme.of(context).colorScheme.onPrimaryContainer),
                        ),
                      ),
                      Container(
                        color: Theme.of(context).colorScheme.secondaryContainer,
                        alignment: Alignment.center,
                        child: Text(
                          'Slide Page 2',
                          style: TextStyle(color: Theme.of(context).colorScheme.onSecondaryContainer),
                        ),
                      ),
                      Container(
                        color: Theme.of(context).colorScheme.tertiaryContainer,
                        alignment: Alignment.center,
                        child: Text(
                          'Slide Page 3',
                          style: TextStyle(color: Theme.of(context).colorScheme.onTertiaryContainer),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (index) {
                    final isSelected = _currentPageIndex == index;
                    return GestureDetector(
                      onTap: () {
                        _pageController.animateToPage(
                          index,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4.0),
                        height: 8.0,
                        width: isSelected ? 24.0 : 8.0,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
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
