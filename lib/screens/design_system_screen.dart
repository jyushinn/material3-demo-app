import 'package:flutter/material.dart';
import 'package:m3e_core/m3e_core.dart';
import '../theme/app_theme.dart';

class DesignSystemScreen extends StatelessWidget {
  final ColorSystemType? systemType;
  final Color? seedColor;

  const DesignSystemScreen({
    super.key,
    this.systemType,
    this.seedColor,
  });

  String _colorToHex(Color color) {
    return '#${color.value.toRadixString(16).substring(2).toUpperCase()}';
  }

  String _colorToArgb(Color color) {
    return '0x${color.value.toRadixString(16).padLeft(8, '0').toUpperCase()}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    final colorRoles = [
      {'name': 'Primary', 'key': 'primary', 'color': colorScheme.primary, 'onColor': colorScheme.onPrimary, 'desc': 'High-emphasis key action fill'},
      {'name': 'On Primary', 'key': 'onPrimary', 'color': colorScheme.onPrimary, 'onColor': colorScheme.primary, 'desc': 'Text/icons on primary fill'},
      {'name': 'Primary Container', 'key': 'primaryContainer', 'color': colorScheme.primaryContainer, 'onColor': colorScheme.onPrimaryContainer, 'desc': 'Standout container background'},
      {'name': 'On Primary Container', 'key': 'onPrimaryContainer', 'color': colorScheme.onPrimaryContainer, 'onColor': colorScheme.primaryContainer, 'desc': 'Text/icons on primary container'},
      {'name': 'Secondary', 'key': 'secondary', 'color': colorScheme.secondary, 'onColor': colorScheme.onSecondary, 'desc': 'Less prominent component fill'},
      {'name': 'On Secondary', 'key': 'onSecondary', 'color': colorScheme.onSecondary, 'onColor': colorScheme.secondary, 'desc': 'Text/icons on secondary fill'},
      {'name': 'Secondary Container', 'key': 'secondaryContainer', 'color': colorScheme.secondaryContainer, 'onColor': colorScheme.onSecondaryContainer, 'desc': 'Tonal button & chip fill'},
      {'name': 'On Secondary Container', 'key': 'onSecondaryContainer', 'color': colorScheme.onSecondaryContainer, 'onColor': colorScheme.secondaryContainer, 'desc': 'Text/icons on secondary container'},
      {'name': 'Tertiary', 'key': 'tertiary', 'color': colorScheme.tertiary, 'onColor': colorScheme.onTertiary, 'desc': 'Contrasting accent fill'},
      {'name': 'On Tertiary', 'key': 'onTertiary', 'color': colorScheme.onTertiary, 'onColor': colorScheme.tertiary, 'desc': 'Text/icons on tertiary fill'},
      {'name': 'Tertiary Container', 'key': 'tertiaryContainer', 'color': colorScheme.tertiaryContainer, 'onColor': colorScheme.onTertiaryContainer, 'desc': 'Complementary container fill'},
      {'name': 'On Tertiary Container', 'key': 'onTertiaryContainer', 'color': colorScheme.onTertiaryContainer, 'onColor': colorScheme.tertiaryContainer, 'desc': 'Text/icons on tertiary container'},
      {'name': 'Error', 'key': 'error', 'color': colorScheme.error, 'onColor': colorScheme.onError, 'desc': 'Error state fill'},
      {'name': 'On Error', 'key': 'onError', 'color': colorScheme.onError, 'onColor': colorScheme.error, 'desc': 'Text/icons on error fill'},
      {'name': 'Error Container', 'key': 'errorContainer', 'color': colorScheme.errorContainer, 'onColor': colorScheme.onErrorContainer, 'desc': 'Error banner container fill'},
      {'name': 'On Error Container', 'key': 'onErrorContainer', 'color': colorScheme.onErrorContainer, 'onColor': colorScheme.errorContainer, 'desc': 'Text/icons on error container'},
      {'name': 'Surface', 'key': 'surface', 'color': colorScheme.surface, 'onColor': colorScheme.onSurface, 'desc': 'Default screen surface background'},
      {'name': 'On Surface', 'key': 'onSurface', 'color': colorScheme.onSurface, 'onColor': colorScheme.surface, 'desc': 'High-emphasis body text'},
      {'name': 'Surface Variant', 'key': 'surfaceVariant', 'color': colorScheme.surfaceVariant, 'onColor': colorScheme.onSurfaceVariant, 'desc': 'Subtle surface container fill'},
      {'name': 'On Surface Variant', 'key': 'onSurfaceVariant', 'color': colorScheme.onSurfaceVariant, 'onColor': colorScheme.surfaceVariant, 'desc': 'Medium-emphasis text & icons'},
      {'name': 'Background', 'key': 'background', 'color': colorScheme.background, 'onColor': colorScheme.onBackground, 'desc': 'Scaffold background'},
      {'name': 'On Background', 'key': 'onBackground', 'color': colorScheme.onBackground, 'onColor': colorScheme.background, 'desc': 'Text on background'},
      {'name': 'Inverse Surface', 'key': 'inverseSurface', 'color': colorScheme.inverseSurface, 'onColor': colorScheme.onInverseSurface, 'desc': 'Snackbars & tooltips background'},
      {'name': 'On Inverse Surface', 'key': 'onInverseSurface', 'color': colorScheme.onInverseSurface, 'onColor': colorScheme.inverseSurface, 'desc': 'Text on inverse surface'},
      {'name': 'Inverse Primary', 'key': 'inversePrimary', 'color': colorScheme.inversePrimary, 'onColor': colorScheme.primary, 'desc': 'Action text on inverse surface'},
      {'name': 'Outline', 'key': 'outline', 'color': colorScheme.outline, 'onColor': colorScheme.surface, 'desc': 'Field borders & important dividers'},
      {'name': 'Outline Variant', 'key': 'outlineVariant', 'color': colorScheme.outlineVariant, 'onColor': colorScheme.surface, 'desc': 'Decorative dividers & card borders'},
      {'name': 'Surface Tint', 'key': 'surfaceTint', 'color': colorScheme.surfaceTint, 'onColor': colorScheme.onPrimary, 'desc': 'Tonal elevation overlay color'},
      {'name': 'Shadow', 'key': 'shadow', 'color': colorScheme.shadow, 'onColor': Colors.white, 'desc': 'Drop shadow color'},
      {'name': 'Scrim', 'key': 'scrim', 'color': colorScheme.scrim, 'onColor': Colors.white, 'desc': 'Modal backdrop overlay color'},
    ];

    final typographyStyles = [
      {'name': 'Display Large', 'key': 'displayLarge', 'style': textTheme.displayLarge, 'size': '57px', 'weight': 'Regular (400)', 'desc': 'Hero headers'},
      {'name': 'Display Medium', 'key': 'displayMedium', 'style': textTheme.displayMedium, 'size': '45px', 'weight': 'Regular (400)', 'desc': 'Featured headlines'},
      {'name': 'Display Small', 'key': 'displaySmall', 'style': textTheme.displaySmall, 'size': '36px', 'weight': 'Regular (400)', 'desc': 'Section headers'},
      {'name': 'Headline Large', 'key': 'headlineLarge', 'style': textTheme.headlineLarge, 'size': '32px', 'weight': 'Regular (400)', 'desc': 'Screen titles'},
      {'name': 'Headline Medium', 'key': 'headlineMedium', 'style': textTheme.headlineMedium, 'size': '28px', 'weight': 'Regular (400)', 'desc': 'Card headlines'},
      {'name': 'Headline Small', 'key': 'headlineSmall', 'style': textTheme.headlineSmall, 'size': '24px', 'weight': 'Regular (400)', 'desc': 'Sub-headlines'},
      {'name': 'Title Large', 'key': 'titleLarge', 'style': textTheme.titleLarge, 'size': '22px', 'weight': 'Medium (500)', 'desc': 'App bar & dialog titles'},
      {'name': 'Title Medium', 'key': 'titleMedium', 'style': textTheme.titleMedium, 'size': '16px', 'weight': 'Medium (500)', 'desc': 'List item titles'},
      {'name': 'Title Small', 'key': 'titleSmall', 'size': '14px', 'weight': 'Medium (500)', 'desc': 'Component sub-titles'},
      {'name': 'Body Large', 'key': 'bodyLarge', 'style': textTheme.bodyLarge, 'size': '16px', 'weight': 'Regular (400)', 'desc': 'Primary body text'},
      {'name': 'Body Medium', 'key': 'bodyMedium', 'style': textTheme.bodyMedium, 'size': '14px', 'weight': 'Regular (400)', 'desc': 'Secondary body text'},
      {'name': 'Body Small', 'key': 'bodySmall', 'style': textTheme.bodySmall, 'size': '12px', 'weight': 'Regular (400)', 'desc': 'Captions & tooltips'},
      {'name': 'Label Large', 'key': 'labelLarge', 'style': textTheme.labelLarge, 'size': '14px', 'weight': 'Medium (500)', 'desc': 'Button text & tabs'},
      {'name': 'Label Medium', 'key': 'labelMedium', 'style': textTheme.labelMedium, 'size': '12px', 'weight': 'Medium (500)', 'desc': 'Chips & badges'},
      {'name': 'Label Small', 'key': 'labelSmall', 'style': textTheme.labelSmall, 'size': '11px', 'weight': 'Medium (500)', 'desc': 'Small captions & micro-copy'},
    ];

    final radiusTokens = [
      {'name': 'XS (xs)', 'key': 'corner-extra-small', 'value': 4.0},
      {'name': 'SM (sm)', 'key': 'corner-small', 'value': 8.0},
      {'name': 'MD (md)', 'key': 'corner-medium', 'value': 12.0},
      {'name': 'LG (lg)', 'key': 'corner-large', 'value': 16.0},
      {'name': 'XL (xl)', 'key': 'corner-extra-large', 'value': 28.0},
    ];

    final elevationTokens = [
      {'level': 0, 'key': 'level-0', 'elevation': 0.0},
      {'level': 1, 'key': 'level-1', 'elevation': 1.0},
      {'level': 2, 'key': 'level-2', 'elevation': 3.0},
      {'level': 3, 'key': 'level-3', 'elevation': 6.0},
      {'level': 4, 'key': 'level-4', 'elevation': 8.0},
      {'level': 5, 'key': 'level-5', 'elevation': 12.0},
    ];

    final totalTokensCount = colorRoles.length + typographyStyles.length + radiusTokens.length + elevationTokens.length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Design System Visualizer & Token Audit', style: textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Interactive specification dashboard for active color schemes, typographic scales, borders, elevations, and motion styles compiled from AppTheme.',
            style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 20.0),

          // 0. Tokens Overview Summary Dashboard Card
          Card(
            clipBehavior: Clip.antiAlias,
            color: colorScheme.primaryContainer.withValues(alpha: 0.35),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.0),
              side: BorderSide(color: colorScheme.primary.withValues(alpha: 0.3)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 12.0,
                    runSpacing: 8.0,
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.token, color: colorScheme.primary, size: 28),
                          const SizedBox(width: 12.0),
                          Text(
                            'Design Tokens Overview',
                            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Wrap(
                        spacing: 8.0,
                        runSpacing: 4.0,
                        children: [
                          Chip(
                            avatar: Icon(
                              (systemType ?? ColorSystemType.brand) == ColorSystemType.dynamicSeed
                                  ? Icons.palette_outlined
                                  : Icons.palette,
                              size: 16,
                              color: colorScheme.onPrimaryContainer,
                            ),
                            label: Text(
                              (systemType ?? ColorSystemType.brand) == ColorSystemType.dynamicSeed
                                  ? 'Dynamic Seed Theme'
                                  : 'Brand Static Tokens',
                              style: TextStyle(color: colorScheme.onPrimaryContainer, fontSize: 12, fontWeight: FontWeight.bold),
                            ),
                            backgroundColor: colorScheme.primaryContainer,
                            side: BorderSide.none,
                          ),
                          Chip(
                            avatar: Icon(
                              theme.brightness == Brightness.dark ? Icons.dark_mode : Icons.light_mode,
                              size: 16,
                              color: colorScheme.onPrimaryContainer,
                            ),
                            label: Text(
                              theme.brightness == Brightness.dark ? 'Dark Mode' : 'Light Mode',
                              style: TextStyle(color: colorScheme.onPrimaryContainer, fontSize: 12, fontWeight: FontWeight.bold),
                            ),
                            backgroundColor: colorScheme.primaryContainer,
                            side: BorderSide.none,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16.0),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                        decoration: BoxDecoration(
                          color: colorScheme.primary,
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        child: Column(
                          children: [
                            Text(
                              '$totalTokensCount',
                              style: TextStyle(color: colorScheme.onPrimary, fontSize: 28, fontWeight: FontWeight.bold, height: 1.0),
                            ),
                            const SizedBox(height: 4.0),
                            Text(
                              'TOTAL TOKENS',
                              style: TextStyle(color: colorScheme.onPrimary.withValues(alpha: 0.9), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16.0),
                      Expanded(
                        child: Wrap(
                          spacing: 8.0,
                          runSpacing: 8.0,
                          children: [
                            _buildStatBadge(context, icon: Icons.palette_outlined, label: 'Color Tokens', count: colorRoles.length, color: colorScheme.primary),
                            _buildStatBadge(context, icon: Icons.text_format, label: 'Typography Tokens', count: typographyStyles.length, color: colorScheme.secondary),
                            _buildStatBadge(context, icon: Icons.rounded_corner, label: 'Radius Tokens', count: radiusTokens.length, color: colorScheme.tertiary),
                            _buildStatBadge(context, icon: Icons.layers_outlined, label: 'Elevation Tokens', count: elevationTokens.length, color: colorScheme.outline),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16.0),

          // 1. Color Palette Card
          Card(
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text('Color Palette Tokens', style: textTheme.titleLarge),
                      const SizedBox(width: 8.0),
                      Chip(
                        label: Text('${colorRoles.length} Tokens', style: const TextStyle(fontSize: 11)),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16.0),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 260,
                      mainAxisSpacing: 12.0,
                      crossAxisSpacing: 12.0,
                      childAspectRatio: 1.85,
                    ),
                    itemCount: colorRoles.length,
                    itemBuilder: (context, index) {
                      final role = colorRoles[index];
                      final Color bg = role['color'] as Color;
                      final Color fg = role['onColor'] as Color;
                      return Container(
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius: BorderRadius.circular(10.0),
                          border: Border.all(color: colorScheme.outline.withValues(alpha: 0.2)),
                        ),
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    role['name'] as String,
                                    style: TextStyle(color: fg, fontSize: 12.0, fontWeight: FontWeight.bold),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                  decoration: BoxDecoration(
                                    color: fg.withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    role['key'] as String,
                                    style: TextStyle(color: fg, fontSize: 9.0, fontFamily: 'monospace'),
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Hex: ${_colorToHex(bg)}',
                                  style: TextStyle(color: fg.withValues(alpha: 0.9), fontSize: 11.0, fontFamily: 'monospace', fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  'ARGB: ${_colorToArgb(bg)}',
                                  style: TextStyle(color: fg.withValues(alpha: 0.75), fontSize: 10.0, fontFamily: 'monospace'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16.0),

          // 2. Typography Card
          Card(
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text('Typography Scale Tokens', style: textTheme.titleLarge),
                      const SizedBox(width: 8.0),
                      Chip(
                        label: Text('${typographyStyles.length} Tokens', style: const TextStyle(fontSize: 11)),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16.0),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: typographyStyles.length,
                    separatorBuilder: (context, index) => const Divider(),
                    itemBuilder: (context, index) {
                      final font = typographyStyles[index];
                      final style = font['style'] as TextStyle?;
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 160,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    font['name'] as String,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                  ),
                                  Text(
                                    font['key'] as String,
                                    style: TextStyle(fontSize: 11, color: colorScheme.primary, fontFamily: 'monospace'),
                                  ),
                                  const SizedBox(height: 2.0),
                                  Text(
                                    '${font['size']} • ${font['weight']}',
                                    style: TextStyle(fontSize: 11, color: colorScheme.onSurfaceVariant),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12.0),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Sample Text (${font['name']})',
                                    style: style,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 2.0),
                                  Text(
                                    font['desc'] as String,
                                    style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant.withValues(alpha: 0.8)),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16.0),

          // 3. Shapes & Elevations Card
          Card(
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Border Radius & Elevation Shapes', style: textTheme.titleLarge),
                  const SizedBox(height: 16.0),
                  Row(
                    children: [
                      Text('Border Radius Tokens', style: textTheme.titleMedium),
                      const SizedBox(width: 8.0),
                      Chip(
                        label: Text('${radiusTokens.length} Tokens', style: const TextStyle(fontSize: 11)),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12.0),
                  Wrap(
                    spacing: 12.0,
                    runSpacing: 12.0,
                    children: radiusTokens.map((t) {
                      final val = t['value'] as double;
                      return Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          color: colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(val),
                          border: Border.all(color: colorScheme.primary.withValues(alpha: 0.2)),
                        ),
                        alignment: Alignment.center,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              t['name'] as String,
                              textAlign: TextAlign.center,
                              style: TextStyle(color: colorScheme.onPrimaryContainer, fontSize: 11, fontWeight: FontWeight.bold),
                            ),
                            Text(
                              '${val.toInt()}px',
                              style: TextStyle(color: colorScheme.primary, fontSize: 12, fontWeight: FontWeight.w800, fontFamily: 'monospace'),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24.0),
                  Row(
                    children: [
                      Text('Shadow Elevation Level Tokens', style: textTheme.titleMedium),
                      const SizedBox(width: 8.0),
                      Chip(
                        label: Text('${elevationTokens.length} Tokens', style: const TextStyle(fontSize: 11)),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12.0),
                  Wrap(
                    spacing: 16.0,
                    runSpacing: 16.0,
                    children: elevationTokens.map((e) {
                      final lvl = e['level'] as int;
                      final val = e['elevation'] as double;
                      return Material(
                        elevation: val,
                        borderRadius: BorderRadius.circular(8.0),
                        shadowColor: theme.shadowColor,
                        color: colorScheme.surface,
                        child: Container(
                          width: 80,
                          height: 80,
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Level $lvl',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: colorScheme.onSurface, fontSize: 11, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                '${val.toInt()}dp',
                                style: TextStyle(color: colorScheme.primary, fontSize: 12, fontWeight: FontWeight.w800, fontFamily: 'monospace'),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16.0),

          // 4. Motion Lab Card
          const MotionLabCard(),
          const SizedBox(height: 16.0),

          // 5. M3 Expressive (M3E) Card
          Card(
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('🎨 Material 3 Expressive (M3E) Showcase', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8.0),
                  Text(
                    'Physics-based animations, shape morphing, and expressive spring behaviors.',
                    style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 20.0),
                  Text('Expressive Shape Containers', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12.0),
                  Wrap(
                    spacing: 16.0,
                    runSpacing: 16.0,
                    children: [
                      Column(
                        children: [
                          M3EContainer.flower(
                            width: 80,
                            height: 80,
                            color: colorScheme.primary,
                            child: const SizedBox.shrink(),
                          ),
                          const SizedBox(height: 4.0),
                          Text('Flower', style: theme.textTheme.bodySmall),
                        ],
                      ),
                      Column(
                        children: [
                          M3EContainer.gem(
                            width: 80,
                            height: 80,
                            color: colorScheme.secondary,
                            child: const SizedBox.shrink(),
                          ),
                          const SizedBox(height: 4.0),
                          Text('Gem', style: theme.textTheme.bodySmall),
                        ],
                      ),
                      Column(
                        children: [
                          M3EContainer.softBurst(
                            width: 80,
                            height: 80,
                            color: colorScheme.tertiary,
                            child: const SizedBox.shrink(),
                          ),
                          const SizedBox(height: 4.0),
                          Text('Soft Burst', style: theme.textTheme.bodySmall),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24.0),
                  Text('Expressive Tactile Buttons', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12.0),
                  Wrap(
                    spacing: 16.0,
                    runSpacing: 16.0,
                    children: [
                      M3EFilledButton(
                        onPressed: () {},
                        child: const Text('Spring Filled Button'),
                      ),
                      M3EOutlinedButton(
                        onPressed: () {},
                        child: const Text('Spring Outlined'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12.0),
                  const M3EToggleButtonsDemo(),
                  const SizedBox(height: 24.0),
                  Text('Expressive Dynamic Radii Card List', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12.0),
                  const M3ECardListDemo(),
                  const SizedBox(height: 24.0),
                  Text('Expressive Floating Toolbar', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12.0),
                  const M3EFloatingToolbarDemo(),
                  const SizedBox(height: 24.0),
                  Text('Expressive Tactile Slider', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12.0),
                  const M3ESliderDemo(),
                  const SizedBox(height: 24.0),
                  Text('Expressive Expandable Accordion', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12.0),
                  const M3EExpandableDemo(),
                  const SizedBox(height: 24.0),
                  Text('Expressive Dropdown Menu', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12.0),
                  const M3EDropdownDemo(),
                  const SizedBox(height: 24.0),
                  Text('Expressive Swipe-to-Dismiss Cards', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12.0),
                  const M3EDismissibleDemo(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatBadge(
    BuildContext context, {
    required IconData icon,
    required String label,
    required int count,
    required Color color,
  }) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6.0),
          Text(
            '$label: ',
            style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant, fontWeight: FontWeight.w500),
          ),
          Text(
            '$count',
            style: TextStyle(fontSize: 12, color: color, fontWeight: FontWeight.bold, fontFamily: 'monospace'),
          ),
        ],
      ),
    );
  }
}

class MotionLabCard extends StatefulWidget {
  const MotionLabCard({super.key});

  @override
  State<MotionLabCard> createState() => _MotionLabCardState();
}

class _MotionLabCardState extends State<MotionLabCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  Curve _selectedCurve = Curves.easeInOut;
  Duration _selectedDuration = const Duration(milliseconds: 300);
  bool _isExpanded = false;

  final List<Map<String, dynamic>> _curves = [
    {'name': 'Linear', 'curve': Curves.linear},
    {'name': 'Ease In Out', 'curve': Curves.easeInOut},
    {'name': 'M3 Emphasized', 'curve': const Cubic(0.2, 0.0, 0.0, 1.0)},
  ];

  final List<Map<String, dynamic>> _durations = [
    {'name': 'Short (150ms)', 'duration': const Duration(milliseconds: 150)},
    {'name': 'Medium (300ms)', 'duration': const Duration(milliseconds: 300)},
    {'name': 'Long (500ms)', 'duration': const Duration(milliseconds: 500)},
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: _selectedDuration,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _runAnimation() {
    _controller.duration = _selectedDuration;
    if (_isExpanded) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('⚡ Motion Lab', style: theme.textTheme.titleLarge),
            const SizedBox(height: 16.0),
            Text('Select Duration:', style: theme.textTheme.titleSmall),
            const SizedBox(height: 8.0),
            Wrap(
              spacing: 8.0,
              children: _durations.map((d) {
                final dur = d['duration'] as Duration;
                final isSelected = _selectedDuration == dur;
                return ChoiceChip(
                  label: Text(d['name'] as String),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _selectedDuration = dur;
                      });
                    }
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16.0),
            Text('Select Easing Curve:', style: theme.textTheme.titleSmall),
            const SizedBox(height: 8.0),
            Wrap(
              spacing: 8.0,
              children: _curves.map((c) {
                final curve = c['curve'] as Curve;
                final isSelected = _selectedCurve == curve;
                return ChoiceChip(
                  label: Text(c['name'] as String),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _selectedCurve = curve;
                      });
                    }
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 24.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  onPressed: _runAnimation,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Play Transition'),
                ),
                Text(
                  _isExpanded ? 'State: B' : 'State: A',
                  style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16.0),
            Container(
              height: 100,
              width: double.infinity,
              decoration: BoxDecoration(
                color: colorScheme.surfaceVariant.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12.0),
              ),
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  final t = _selectedCurve.transform(_controller.value);
                  final double offset = t * 150.0;
                  final Color color = Color.lerp(colorScheme.primary, colorScheme.tertiary, t)!;
                  final double size = 40.0 + (t * 20.0);
                  final double radius = 8.0 + (t * 22.0);

                  return Transform.translate(
                    offset: Offset(offset, 0),
                    child: Container(
                      width: size,
                      height: size,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(radius),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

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
