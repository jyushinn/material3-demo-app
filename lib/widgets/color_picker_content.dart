import 'package:flutter/material.dart';

class ColorPickerContent extends StatelessWidget {
  final Color currentSeed;
  final ValueChanged<Color> onColorSelected;
  final VoidCallback onClose;

  static const List<Map<String, dynamic>> _colors = [
    {'name': 'Purple', 'color': Colors.deepPurple, 'key': 'color_purple'},
    {'name': 'Blue', 'color': Colors.blue, 'key': 'color_blue'},
    {'name': 'Green', 'color': Colors.green, 'key': 'color_green'},
    {'name': 'Yellow', 'color': Colors.amber, 'key': 'color_yellow'},
    {'name': 'Red', 'color': Colors.red, 'key': 'color_red'},
    {'name': 'Orange', 'color': Colors.orange, 'key': 'color_orange'},
    {'name': 'Teal', 'color': Colors.teal, 'key': 'color_teal'},
    {'name': 'Pink', 'color': Colors.pink, 'key': 'color_pink'},
  ];

  const ColorPickerContent({
    super.key,
    required this.currentSeed,
    required this.onColorSelected,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: Colors.transparent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppBar(
            elevation: 0,
            scrolledUnderElevation: 0,
            backgroundColor: Colors.transparent,
            centerTitle: true,
            leading: IconButton(
              icon: const Icon(Icons.close),
              onPressed: onClose,
              tooltip: 'Close',
            ),
            title: Text(
              'Select Theme Color',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
          const Divider(height: 1),
          Flexible(
            child: GridView.builder(
              shrinkWrap: true,
              padding: const EdgeInsets.all(16.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 12.0,
                crossAxisSpacing: 12.0,
              ),
              itemCount: _colors.length,
              itemBuilder: (context, index) {
                final item = _colors[index];
                final color = item['color'] as Color;
                final isSelected = color.value == currentSeed.value;

                return InkWell(
                  key: Key(item['key'] as String),
                  onTap: () => onColorSelected(color),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: isSelected
                          ? Border.all(color: theme.colorScheme.onSurface, width: 4.0)
                          : Border.all(color: Colors.transparent),
                    ),
                    child: isSelected
                        ? Icon(
                            Icons.check,
                            color: color.computeLuminance() > 0.5
                                ? Colors.black
                                : Colors.white,
                          )
                        : null,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
