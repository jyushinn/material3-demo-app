import 'package:flutter/material.dart';

enum SurfaceColorPreset {
  surfaceContainerLow,
  surface,
  primaryContainer,
  surfaceVariant,
  surfaceContainerHighest,
}

enum MenuAlignmentPreset {
  topLeft,
  topRight,
  bottomLeft,
  bottomRight,
}

class MenuCustomizerConfig {
  final double cornerRadius;
  final double elevation;
  final SurfaceColorPreset surfaceColor;
  final bool hasBorder;
  final bool isDense;
  final bool showLeadingIcons;
  final bool showTrailingShortcuts;
  final bool hasSubmenu;
  final bool hasEmbeddedSwitch;
  final bool hasDisabledItem;
  final MenuAlignmentPreset alignmentPreset;
  final double offsetX;
  final double offsetY;
  final bool limitMaxHeight;

  MenuCustomizerConfig({
    this.cornerRadius = 16.0,
    this.elevation = 3.0,
    this.surfaceColor = SurfaceColorPreset.surfaceContainerLow,
    this.hasBorder = false,
    this.isDense = false,
    this.showLeadingIcons = true,
    this.showTrailingShortcuts = true,
    this.hasSubmenu = true,
    this.hasEmbeddedSwitch = true,
    this.hasDisabledItem = true,
    this.alignmentPreset = MenuAlignmentPreset.bottomLeft,
    this.offsetX = 0.0,
    this.offsetY = 0.0,
    this.limitMaxHeight = false,
  });

  MenuCustomizerConfig copyWith({
    double? cornerRadius,
    double? elevation,
    SurfaceColorPreset? surfaceColor,
    bool? hasBorder,
    bool? isDense,
    bool? showLeadingIcons,
    bool? showTrailingShortcuts,
    bool? hasSubmenu,
    bool? hasEmbeddedSwitch,
    bool? hasDisabledItem,
    MenuAlignmentPreset? alignmentPreset,
    double? offsetX,
    double? offsetY,
    bool? limitMaxHeight,
  }) {
    return MenuCustomizerConfig(
      cornerRadius: cornerRadius ?? this.cornerRadius,
      elevation: elevation ?? this.elevation,
      surfaceColor: surfaceColor ?? this.surfaceColor,
      hasBorder: hasBorder ?? this.hasBorder,
      isDense: isDense ?? this.isDense,
      showLeadingIcons: showLeadingIcons ?? this.showLeadingIcons,
      showTrailingShortcuts: showTrailingShortcuts ?? this.showTrailingShortcuts,
      hasSubmenu: hasSubmenu ?? this.hasSubmenu,
      hasEmbeddedSwitch: hasEmbeddedSwitch ?? this.hasEmbeddedSwitch,
      hasDisabledItem: hasDisabledItem ?? this.hasDisabledItem,
      alignmentPreset: alignmentPreset ?? this.alignmentPreset,
      offsetX: offsetX ?? this.offsetX,
      offsetY: offsetY ?? this.offsetY,
      limitMaxHeight: limitMaxHeight ?? this.limitMaxHeight,
    );
  }
}

class MenuCustomizerControls extends StatelessWidget {
  final MenuCustomizerConfig config;
  final ValueChanged<MenuCustomizerConfig> onConfigChanged;

  const MenuCustomizerControls({
    super.key,
    required this.config,
    required this.onConfigChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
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
                Icon(Icons.tune, color: theme.colorScheme.primary),
                const SizedBox(width: 10),
                Text(
                  'Android Menu Customizer Dashboard',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Dynamically tweak styles, tokens, structure, and positioning to observe live M3 menu behavior.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const Divider(height: 24),

            // Group 1: Appearance & Styling
            Text('1. Appearance & Styling (外观与圆角高度)', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            // Corner Radius Slider
            Row(
              children: [
                Expanded(
                  child: Text('Corner Radius (Shape): ${config.cornerRadius.toInt()} dp'),
                ),
              ],
            ),
            Slider(
              value: config.cornerRadius,
              min: 0,
              max: 28,
              divisions: 7,
              label: '${config.cornerRadius.toInt()} dp',
              onChanged: (val) {
                onConfigChanged(config.copyWith(cornerRadius: val));
              },
            ),

            // Elevation Slider
            Row(
              children: [
                Expanded(
                  child: Text('Tonal Elevation: Level ${config.elevation.toInt()} (${config.elevation.toInt()} dp)'),
                ),
              ],
            ),
            Slider(
              value: config.elevation,
              min: 0,
              max: 12,
              divisions: 4,
              label: '${config.elevation.toInt()} dp',
              onChanged: (val) {
                onConfigChanged(config.copyWith(elevation: val));
              },
            ),

            // Surface Color Preset
            Row(
              children: [
                Text('Surface Tint:', style: theme.textTheme.bodyMedium),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButton<SurfaceColorPreset>(
                    value: config.surfaceColor,
                    isExpanded: true,
                    items: const [
                      DropdownMenuItem(
                        value: SurfaceColorPreset.surfaceContainerLow,
                        child: Text('Surface Container Low (Figma Spec)'),
                      ),
                      DropdownMenuItem(
                        value: SurfaceColorPreset.surface,
                        child: Text('Surface'),
                      ),
                      DropdownMenuItem(
                        value: SurfaceColorPreset.primaryContainer,
                        child: Text('Primary Container'),
                      ),
                      DropdownMenuItem(
                        value: SurfaceColorPreset.surfaceVariant,
                        child: Text('Surface Variant'),
                      ),
                      DropdownMenuItem(
                        value: SurfaceColorPreset.surfaceContainerHighest,
                        child: Text('Surface Container Highest'),
                      ),
                    ],
                    onChanged: (val) {
                      if (val != null) onConfigChanged(config.copyWith(surfaceColor: val));
                    },
                  ),
                ),
              ],
            ),

            // Border Switch
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Outline Border'),
              subtitle: const Text('Add 1px border around popup surface'),
              value: config.hasBorder,
              onChanged: (val) {
                onConfigChanged(config.copyWith(hasBorder: val));
              },
            ),

            const Divider(height: 24),

            // Group 2: Content & Item Options
            Text('2. Content & Structure (菜单项与结构)', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),

            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Dense Mode (Compact Height)'),
              value: config.isDense,
              onChanged: (val) {
                onConfigChanged(config.copyWith(isDense: val));
              },
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Show Leading Icons'),
              value: config.showLeadingIcons,
              onChanged: (val) {
                onConfigChanged(config.copyWith(showLeadingIcons: val));
              },
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Show Trailing Shortcuts'),
              subtitle: const Text('Render keyboard shortcuts (Ctrl+C, Cmd+S)'),
              value: config.showTrailingShortcuts,
              onChanged: (val) {
                onConfigChanged(config.copyWith(showTrailingShortcuts: val));
              },
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Enable Cascading Submenu'),
              value: config.hasSubmenu,
              onChanged: (val) {
                onConfigChanged(config.copyWith(hasSubmenu: val));
              },
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Embedded Switch Control'),
              subtitle: const Text('Interactive switch inside menu item'),
              value: config.hasEmbeddedSwitch,
              onChanged: (val) {
                onConfigChanged(config.copyWith(hasEmbeddedSwitch: val));
              },
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Include Disabled Item'),
              value: config.hasDisabledItem,
              onChanged: (val) {
                onConfigChanged(config.copyWith(hasDisabledItem: val));
              },
            ),

            const Divider(height: 24),

            // Group 3: Positioning & Offset
            Text('3. Positioning & Anchor (锚点对齐与偏移)', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            Row(
              children: [
                Text('Offset X (${config.offsetX.toInt()} px):'),
                Expanded(
                  child: Slider(
                    value: config.offsetX,
                    min: -60,
                    max: 60,
                    divisions: 12,
                    onChanged: (val) {
                      onConfigChanged(config.copyWith(offsetX: val));
                    },
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Text('Offset Y (${config.offsetY.toInt()} px):'),
                Expanded(
                  child: Slider(
                    value: config.offsetY,
                    min: -60,
                    max: 60,
                    divisions: 12,
                    onChanged: (val) {
                      onConfigChanged(config.copyWith(offsetY: val));
                    },
                  ),
                ),
              ],
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Limit Max Height (Test Scroll)'),
              subtitle: const Text('Restricts menu height to 180px'),
              value: config.limitMaxHeight,
              onChanged: (val) {
                onConfigChanged(config.copyWith(limitMaxHeight: val));
              },
            ),
          ],
        ),
      ),
    );
  }
}
