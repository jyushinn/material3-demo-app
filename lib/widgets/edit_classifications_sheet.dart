import 'package:flutter/material.dart';
import '../data/tab_classifications.dart';

class EditClassificationsSheet extends StatefulWidget {
  final VoidCallback onSave;

  const EditClassificationsSheet({
    super.key,
    required this.onSave,
  });

  @override
  State<EditClassificationsSheet> createState() => _EditClassificationsSheetState();
}

class _EditClassificationsSheetState extends State<EditClassificationsSheet> {
  final Map<String, TabClassification> _editedClassifications = {};
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    // Clone classifications to avoid mutating source before save is confirmed
    TabClassificationsManager.classifications.forEach((key, val) {
      _editedClassifications[key] = TabClassification(
        label: val.label,
        batch: val.batch,
        type: val.type,
      );
    });
  }

  void _saveData() {
    TabClassificationsManager.save(_editedClassifications);
    widget.onSave();
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Filter items based on search query
    final sortedKeys = _editedClassifications.keys.toList()..sort();
    final filteredKeys = sortedKeys.where((key) {
      return key.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Column(
      children: [
        // 1. Search Bar
        Padding(
          padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 12.0),
          child: TextField(
            onChanged: (val) {
              setState(() {
                _searchQuery = val;
              });
            },
            decoration: InputDecoration(
              hintText: '搜索页面名称...',
              prefixIcon: const Icon(Icons.search),
              contentPadding: const EdgeInsets.symmetric(vertical: 8.0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              filled: true,
              fillColor: colorScheme.surfaceContainerHighest.withOpacity(0.3),
            ),
          ),
        ),

        // 2. Main List
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
            itemCount: filteredKeys.length,
            itemBuilder: (context, index) {
              final key = filteredKeys[index];
              final item = _editedClassifications[key]!;

              return Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                  side: BorderSide(
                    color: colorScheme.outlineVariant.withOpacity(0.4),
                  ),
                ),
                margin: const EdgeInsets.only(bottom: 12.0),
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.label,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12.0),
                      // Batch Selector
                      Row(
                        children: [
                          Text('批次：', style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                          const SizedBox(width: 8.0),
                          Wrap(
                            spacing: 8.0,
                            children: ['第一批', '第二批', '第三批', '其他'].map((batch) {
                              final isSelected = item.batch == batch;
                              return ChoiceChip(
                                label: Text(batch),
                                selected: isSelected,
                                selectedColor: colorScheme.primaryContainer,
                                labelStyle: TextStyle(
                                  color: isSelected ? colorScheme.onPrimaryContainer : colorScheme.onSurface,
                                  fontSize: 12,
                                ),
                                onSelected: (selected) {
                                  if (selected) {
                                    setState(() {
                                      item.batch = batch;
                                    });
                                  }
                                },
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8.0),
                      // Type Selector
                      Row(
                        children: [
                          Text('类型：', style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                          const SizedBox(width: 8.0),
                          Wrap(
                            spacing: 8.0,
                            children: ['控件', '模式', '其他'].map((type) {
                              final isSelected = item.type == type;
                              return ChoiceChip(
                                label: Text(type),
                                selected: isSelected,
                                selectedColor: colorScheme.secondaryContainer,
                                labelStyle: TextStyle(
                                  color: isSelected ? colorScheme.onSecondaryContainer : colorScheme.onSurface,
                                  fontSize: 12,
                                ),
                                onSelected: (selected) {
                                  if (selected) {
                                    setState(() {
                                      item.type = type;
                                    });
                                  }
                                },
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        // 3. Bottom Actions
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                  child: const Text('取消'),
                ),
              ),
              const SizedBox(width: 16.0),
              Expanded(
                child: FilledButton(
                  onPressed: _saveData,
                  child: const Text('保存修改'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
