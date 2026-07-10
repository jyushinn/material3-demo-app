# Design System Visualization Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Create a new page displaying a visual style guide dashboard of active color palettes, typography scales, elevation shadows, corner shape radius values, and interactive motion transitions.

**Architecture:** A new stateless screen widget showcasing design tokens, integrated into the existing `HomeScreen`'s drawer and tab state.

**Tech Stack:** Flutter, Material 3.

## Global Constraints
- Use custom defined colors and Material 3 guidelines.
- Target files should only be in `lib/`.

---

### Task 1: Create `DesignSystemScreen`

**Files:**
- Create: `lib/screens/design_system_screen.dart`

**Interfaces:**
- Produces: `class DesignSystemScreen extends StatelessWidget`

- [ ] **Step 1: Write initial code structure for `design_system_screen.dart`**
  Write the complete code for `lib/screens/design_system_screen.dart` implementing the Colors, Typography, Shapes/Elevations, and Motion Lab widgets.
  
  ```dart
  import 'package:flutter/material.dart';

  class DesignSystemScreen extends StatelessWidget {
    const DesignSystemScreen({super.key});

    String _colorToHex(Color color) {
      return '#${color.value.toRadixString(16).substring(2).toUpperCase()}';
    }

    @override
    Widget build(BuildContext context) {
      final theme = Theme.of(context);
      final colorScheme = theme.colorScheme;
      final textTheme = theme.textTheme;

      final colorRoles = [
        {'name': 'Primary', 'color': colorScheme.primary, 'onColor': colorScheme.onPrimary},
        {'name': 'Primary Container', 'color': colorScheme.primaryContainer, 'onColor': colorScheme.onPrimaryContainer},
        {'name': 'Secondary', 'color': colorScheme.secondary, 'onColor': colorScheme.onSecondary},
        {'name': 'Secondary Container', 'color': colorScheme.secondaryContainer, 'onColor': colorScheme.onSecondaryContainer},
        {'name': 'Tertiary', 'color': colorScheme.tertiary, 'onColor': colorScheme.onTertiary},
        {'name': 'Tertiary Container', 'color': colorScheme.tertiaryContainer, 'onColor': colorScheme.onTertiaryContainer},
        {'name': 'Surface', 'color': colorScheme.surface, 'onColor': colorScheme.onSurface},
        {'name': 'Surface Variant', 'color': colorScheme.surfaceVariant, 'onColor': colorScheme.onSurfaceVariant},
        {'name': 'Background', 'color': colorScheme.background, 'onColor': colorScheme.onBackground},
        {'name': 'Error', 'color': colorScheme.error, 'onColor': colorScheme.onError},
      ];

      final typographyStyles = [
        {'name': 'Display Large', 'style': textTheme.displayLarge, 'desc': '57px / Regular'},
        {'name': 'Headline Medium', 'style': textTheme.headlineMedium, 'desc': '28px / Regular'},
        {'name': 'Title Large', 'style': textTheme.titleLarge, 'desc': '22px / Medium'},
        {'name': 'Body Large', 'style': textTheme.bodyLarge, 'desc': '16px / Regular'},
        {'name': 'Body Medium', 'style': textTheme.bodyMedium, 'desc': '14px / Regular'},
        {'name': 'Label Small', 'style': textTheme.labelSmall, 'desc': '11px / Medium'},
      ];

      final radiusTokens = [
        {'name': 'XS (xs)', 'value': 4.0},
        {'name': 'SM (sm)', 'value': 8.0},
        {'name': 'MD (md)', 'value': 12.0},
        {'name': 'LG (lg)', 'value': 16.0},
        {'name': 'XL (xl)', 'value': 28.0},
      ];

      final elevationTokens = [
        {'level': 0, 'elevation': 0.0},
        {'level': 1, 'elevation': 1.0},
        {'level': 2, 'elevation': 3.0},
        {'level': 3, 'elevation': 6.0},
        {'level': 4, 'elevation': 8.0},
        {'level': 5, 'elevation': 12.0},
      ];

      return SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Design System Visualizer', style: textTheme.headlineMedium),
            const SizedBox(height: 8.0),
            Text(
              'Interactive specification dashboard for active color schemes, typographic scales, borders, elevations, and motion styles.',
              style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 24.0),

            // 1. Color Palette Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Color Palette Tokens', style: textTheme.titleLarge),
                    const SizedBox(height: 16.0),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 220,
                        mainAxisSpacing: 12.0,
                        crossAxisSpacing: 12.0,
                        childAspectRatio: 2.2,
                      ),
                      itemCount: colorRoles.length,
                      itemBuilder: (context, index) {
                        final role = colorRoles[index];
                        final Color bg = role['color'] as Color;
                        final Color fg = role['onColor'] as Color;
                        return Container(
                          decoration: BoxDecoration(
                            color: bg,
                            borderRadius: BorderRadius.circular(8.0),
                            border: Border.all(color: colorScheme.outline.withOpacity(0.2)),
                          ),
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                role['name'] as String,
                                style: TextStyle(color: fg, fontSize: 12.0, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                _colorToHex(bg),
                                style: TextStyle(color: fg.withOpacity(0.8), fontSize: 11.0, fontFamily: 'monospace'),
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
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Typography Scale Tokens', style: textTheme.titleLarge),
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
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Sample Text (${font['name']})',
                                style: style,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4.0),
                              Text(
                                font['desc'] as String,
                                style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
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
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Border Radius & Elevation Shapes', style: textTheme.titleLarge),
                    const SizedBox(height: 16.0),
                    Text('Border Radius (Corner Shapes)', style: textTheme.titleMedium),
                    const SizedBox(height: 12.0),
                    Wrap(
                      spacing: 12.0,
                      runSpacing: 12.0,
                      children: radiusTokens.map((t) {
                        final val = t['value'] as double;
                        return Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(val),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            '${t['name']}\n${val.toInt()}px',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: colorScheme.onPrimaryContainer, fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24.0),
                    Text('Shadow Elevation Levels', style: textTheme.titleMedium),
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
                            width: 70,
                            height: 70,
                            alignment: Alignment.center,
                            child: Text(
                              'Level $lvl\n${val.toInt()}dp',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: colorScheme.onSurface, fontSize: 11, fontWeight: FontWeight.bold),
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
  ```

- [ ] **Step 2: Save the file and confirm formatting**
  Verify code structure doesn't trigger compile errors.

---

### Task 2: Register tab in `HomeScreen`

**Files:**
- Modify: `lib/screens/home_screen.dart`

**Interfaces:**
- Consumes: `class DesignSystemScreen` from `design_system_screen.dart`

- [ ] **Step 1: Add import to `home_screen.dart`**
  Modify: `lib/screens/home_screen.dart:1-10`
  Target:
  ```dart
  import 'dialogs_screen.dart';
  import '../theme/app_theme.dart';
  ```
  Replacement:
  ```dart
  import 'dialogs_screen.dart';
  import 'design_system_screen.dart';
  import '../theme/app_theme.dart';
  ```

- [ ] **Step 2: Add Design System destination to destinations drawer list**
  Modify: `lib/screens/home_screen.dart:73-85`
  Target:
  ```dart
        NavigationDrawerDestination(
          icon: Icon(Icons.picture_in_picture_outlined),
          selectedIcon: Icon(Icons.picture_in_picture),
          label: Text('Dialogs & Sheets'),
        ),
      ];
  ```
  Replacement:
  ```dart
        NavigationDrawerDestination(
          icon: Icon(Icons.picture_in_picture_outlined),
          selectedIcon: Icon(Icons.picture_in_picture),
          label: Text('Dialogs & Sheets'),
        ),
        NavigationDrawerDestination(
          icon: Icon(Icons.dashboard_customize_outlined),
          selectedIcon: Icon(Icons.dashboard_customize),
          label: Text('Design System'),
        ),
      ];
  ```

- [ ] **Step 3: Register `DesignSystemScreen` in `_screens` list**
  Modify: `lib/screens/home_screen.dart:31-38`
  Target:
  ```dart
    final List<Widget> _screens = const [
      ButtonsScreen(),
      SelectionScreen(),
      InputsScreen(),
      DisplaysScreen(),
      NavigationScreen(),
      DialogsScreen(),
    ];
  ```
  Replacement:
  ```dart
    final List<Widget> _screens = const [
      ButtonsScreen(),
      SelectionScreen(),
      InputsScreen(),
      DisplaysScreen(),
      NavigationScreen(),
      DialogsScreen(),
      DesignSystemScreen(),
    ];
  ```

- [ ] **Step 4: Save the file and confirm hot reload/restart success**
  Verify the new menu item appears in the drawer and displays the Visualizer properly.
