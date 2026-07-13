import 'package:flutter/material.dart';

enum EditMenuStyle { androidM3, iosStyle }

class EditMenuComparisonCard extends StatefulWidget {
  const EditMenuComparisonCard({super.key});

  @override
  State<EditMenuComparisonCard> createState() => _EditMenuComparisonCardState();
}

class _EditMenuComparisonCardState extends State<EditMenuComparisonCard> {
  EditMenuStyle _selectedStyle = EditMenuStyle.androidM3;
  final TextEditingController _textController = TextEditingController(
    text: 'Material Design 3 is Google\'s personal and adaptive design system. '
          'Select any text in this box or click "Force Show" to trigger the floating selection menu!',
  );
  String _lastActionText = 'Try selecting text, right-clicking, or tapping "Force Show Floating Toolbar" below.';
  final ContextMenuController _contextMenuController = ContextMenuController();

  // CAB Selection state
  final Set<int> _selectedListIndices = {};
  final List<Map<String, String>> _sampleEmails = [
    {
      'sender': 'Material Design Team',
      'subject': 'Welcome to M3 Expressive Components',
      'time': '10:42 AM',
      'snippet': 'Check out the latest dynamic color tokens and adaptive layout scaffolds...',
    },
    {
      'sender': 'Flutter Developer News',
      'subject': 'Flutter M3 Selection Toolbar Features',
      'time': '9:15 AM',
      'snippet': 'Learn how contextMenuBuilder allows complete control over floating text menus...',
    },
    {
      'sender': 'Design Systems Digest',
      'subject': 'iOS Edit Menu vs Android Floating Toolbar',
      'time': 'Yesterday',
      'snippet': 'A visual UX comparison of text selection controls across modern mobile OS...',
    },
    {
      'sender': 'Google Cloud Platform',
      'subject': 'API Monthly Usage Report',
      'time': 'Jul 11',
      'snippet': 'Your monthly summary is ready for view in the cloud developer portal...',
    },
  ];

  void _logAction(String actionName, String details) {
    if (!mounted) return;
    setState(() {
      _lastActionText = '$actionName: "$details"';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$actionName: $details'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showFloatingMenuForcefully(BuildContext context) {
    // Select all text in field to demonstrate visual selection state
    _textController.selection = TextSelection(
      baseOffset: 0,
      extentOffset: _textController.text.length,
    );

    final RenderBox? box = context.findRenderObject() as RenderBox?;
    final Offset targetOffset = box != null
        ? box.localToGlobal(Offset(box.size.width / 2, 100))
        : const Offset(300, 250);

    _contextMenuController.show(
      context: context,
      contextMenuBuilder: (BuildContext ctx) {
        final List<ContextMenuButtonItem> buttonItems = [
          ContextMenuButtonItem(
            label: '✨ AI Summary',
            onPressed: () {
              _contextMenuController.remove();
              _logAction('AI Summary', _textController.text);
            },
          ),
          ContextMenuButtonItem(
            label: 'Cut',
            onPressed: () {
              _contextMenuController.remove();
              _logAction('Cut', 'Text cut to clipboard');
            },
          ),
          ContextMenuButtonItem(
            label: 'Copy',
            onPressed: () {
              _contextMenuController.remove();
              _logAction('Copy', 'Text copied to clipboard');
            },
          ),
          ContextMenuButtonItem(
            label: 'Paste',
            onPressed: () {
              _contextMenuController.remove();
              _logAction('Paste', 'Text pasted from clipboard');
            },
          ),
          ContextMenuButtonItem(
            label: '🌐 Translate',
            onPressed: () {
              _contextMenuController.remove();
              _logAction('Translate', _textController.text);
            },
          ),
        ];

        if (_selectedStyle == EditMenuStyle.iosStyle) {
          return AdaptiveTextSelectionToolbar(
            anchors: TextSelectionToolbarAnchors(primaryAnchor: targetOffset),
            children: buttonItems.map((buttonItem) {
              return TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: buttonItem.onPressed,
                child: Text(
                  buttonItem.label ?? '',
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                ),
              );
            }).toList(),
          );
        } else {
          return AdaptiveTextSelectionToolbar.buttonItems(
            anchors: TextSelectionToolbarAnchors(primaryAnchor: targetOffset),
            buttonItems: buttonItems,
          );
        }
      },
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Section 1: Text Selection Toolbar Demo
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            side: BorderSide(color: theme.colorScheme.outlineVariant),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Icon(Icons.touch_app_outlined, color: theme.colorScheme.primary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        '1. Text Selection Toolbar (文本选中浮动菜单)',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Web说明：桌面端 Web 浏览器默认习惯使用右键或快捷键（Cmd+C/V）。在 Web 端，你可以直接在下方输入框中选中文本、鼠标右键，或点击右侧“强制呼出”按钮，即可在 Web 上直接测试浮动气泡菜单！',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 16),

                // Style Mode Selector & Force Trigger Button
                Builder(
                  builder: (buttonContext) {
                    return Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text('Menu Style:', style: theme.textTheme.labelLarge),
                        SegmentedButton<EditMenuStyle>(
                          segments: const [
                            ButtonSegment<EditMenuStyle>(
                              value: EditMenuStyle.androidM3,
                              icon: Icon(Icons.android),
                              label: Text('Android M3 Floating'),
                            ),
                            ButtonSegment<EditMenuStyle>(
                              value: EditMenuStyle.iosStyle,
                              icon: Icon(Icons.apple),
                              label: Text('iOS Edit Pill'),
                            ),
                          ],
                          selected: {_selectedStyle},
                          onSelectionChanged: (Set<EditMenuStyle> newSelection) {
                            setState(() {
                              _selectedStyle = newSelection.first;
                            });
                          },
                        ),
                        FilledButton.icon(
                          onPressed: () => _showFloatingMenuForcefully(buttonContext),
                          icon: const Icon(Icons.bolt),
                          label: const Text('Web 强制呼出浮动菜单 (Force Show)'),
                          style: FilledButton.styleFrom(
                            backgroundColor: theme.colorScheme.tertiaryContainer,
                            foregroundColor: theme.colorScheme.onTertiaryContainer,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 16),

                // Text Selection Box with custom contextMenuBuilder
                TextField(
                  controller: _textController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: 'Text Selection Sandbox',
                    hintText: 'Select text or right-click to test floating toolbar...',
                    border: const OutlineInputBorder(),
                    filled: true,
                    fillColor: theme.colorScheme.surfaceContainerLow,
                  ),
                  contextMenuBuilder: (BuildContext context, EditableTextState editableTextState) {
                    final List<ContextMenuButtonItem> buttonItems = List.from(editableTextState.contextMenuButtonItems);
                    
                    // Add custom actions
                    buttonItems.insert(
                      0,
                      ContextMenuButtonItem(
                        label: '✨ AI Summary',
                        onPressed: () {
                          final selectedText = editableTextState.textEditingValue.selection.textInside(
                            editableTextState.textEditingValue.text,
                          );
                          ContextMenuController.removeAny();
                          _logAction('AI Summary', selectedText.isEmpty ? 'All text' : selectedText);
                        },
                      ),
                    );
                    buttonItems.add(
                      ContextMenuButtonItem(
                        label: '🌐 Translate',
                        onPressed: () {
                          final selectedText = editableTextState.textEditingValue.selection.textInside(
                            editableTextState.textEditingValue.text,
                          );
                          ContextMenuController.removeAny();
                          _logAction('Translate', selectedText.isEmpty ? 'Selected text' : selectedText);
                        },
                      ),
                    );

                    if (_selectedStyle == EditMenuStyle.iosStyle) {
                      return AdaptiveTextSelectionToolbar(
                        anchors: editableTextState.contextMenuAnchors,
                        children: buttonItems.map((buttonItem) {
                          return TextButton(
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            onPressed: buttonItem.onPressed,
                            child: Text(
                              buttonItem.label ?? '',
                              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                            ),
                          );
                        }).toList(),
                      );
                    } else {
                      return AdaptiveTextSelectionToolbar.buttonItems(
                        anchors: editableTextState.contextMenuAnchors,
                        buttonItems: buttonItems,
                      );
                    }
                  },
                ),
                const SizedBox(height: 12),

                // Feedback Log
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.secondaryContainer.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, size: 18, color: theme.colorScheme.onSecondaryContainer),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Action Log: $_lastActionText',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSecondaryContainer,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Section 2: Contextual Action Bar (CAB / ActionMode) Demo
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            side: BorderSide(color: theme.colorScheme.outlineVariant),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.view_headline, color: theme.colorScheme.primary),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            '2. Contextual Action Bar (CAB / ActionMode)',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Long press or check items below. Notice how Android transforms the App Bar into a Selection CAB state showing count and actions.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              // Simulated Mobile Screen Header with CAB transformation
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Material(
                  color: theme.colorScheme.surface,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: theme.colorScheme.outlineVariant),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Dynamic App Bar / Contextual Action Bar
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        height: 56,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        color: _selectedListIndices.isNotEmpty
                            ? theme.colorScheme.primaryContainer
                            : theme.colorScheme.surfaceContainerHigh,
                        child: Row(
                          children: [
                            if (_selectedListIndices.isNotEmpty) ...[
                              IconButton(
                                icon: const Icon(Icons.close),
                                tooltip: 'Clear selection',
                                onPressed: () {
                                  setState(() {
                                    _selectedListIndices.clear();
                                  });
                                },
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${_selectedListIndices.length} selected',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: theme.colorScheme.onPrimaryContainer,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Spacer(),
                              IconButton(
                                icon: const Icon(Icons.delete_outline),
                                tooltip: 'Delete selected',
                                onPressed: () {
                                  _logAction('CAB Action', 'Deleted ${_selectedListIndices.length} items');
                                  setState(() {
                                    _selectedListIndices.clear();
                                  });
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.mark_email_read_outlined),
                                tooltip: 'Mark as read',
                                onPressed: () {
                                  _logAction('CAB Action', 'Marked ${_selectedListIndices.length} items read');
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.share_outlined),
                                tooltip: 'Share',
                                onPressed: () {
                                  _logAction('CAB Action', 'Shared ${_selectedListIndices.length} items');
                                },
                              ),
                            ] else ...[
                              const Icon(Icons.mail),
                              const SizedBox(width: 12),
                              Text(
                                'Inbox (Standard App Bar)',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const Spacer(),
                              IconButton(
                                icon: const Icon(Icons.select_all),
                                tooltip: 'Select All',
                                onPressed: () {
                                  setState(() {
                                    _selectedListIndices.addAll(
                                      List.generate(_sampleEmails.length, (index) => index),
                                    );
                                  });
                                },
                              ),
                            ],
                          ],
                        ),
                      ),

                      const Divider(height: 1),

                      // List Items wrapped in Material to support ListTile inks and selected background
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(_sampleEmails.length, (index) {
                          final email = _sampleEmails[index];
                          final isSelected = _selectedListIndices.contains(index);

                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (index > 0) const Divider(height: 1, indent: 56),
                              Material(
                                color: isSelected
                                    ? theme.colorScheme.primaryContainer.withOpacity(0.3)
                                    : Colors.transparent,
                                child: ListTile(
                                  selected: isSelected,
                                  leading: Checkbox(
                                    value: isSelected,
                                    onChanged: (bool? checked) {
                                      setState(() {
                                        if (checked == true) {
                                          _selectedListIndices.add(index);
                                        } else {
                                          _selectedListIndices.remove(index);
                                        }
                                      });
                                    },
                                  ),
                                  title: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          email['sender']!,
                                          style: TextStyle(
                                            fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        email['time']!,
                                        style: theme.textTheme.bodySmall?.copyWith(
                                          color: theme.colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                  subtitle: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        email['subject']!,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: theme.colorScheme.onSurface,
                                        ),
                                      ),
                                      Text(
                                        email['snippet']!,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: theme.textTheme.bodySmall?.copyWith(
                                          color: theme.colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                  onLongPress: () {
                                    setState(() {
                                      if (isSelected) {
                                        _selectedListIndices.remove(index);
                                      } else {
                                        _selectedListIndices.add(index);
                                      }
                                    });
                                  },
                                  onTap: () {
                                    if (_selectedListIndices.isNotEmpty) {
                                      setState(() {
                                        if (isSelected) {
                                          _selectedListIndices.remove(index);
                                        } else {
                                          _selectedListIndices.add(index);
                                        }
                                      });
                                    } else {
                                      _logAction('Open Mail', email['subject']!);
                                    }
                                  },
                                ),
                              ),
                            ],
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ],
    );
  }
}
