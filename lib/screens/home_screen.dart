import 'package:flutter/material.dart';
import 'buttons_screen.dart';
import 'selection_screen.dart';
import 'inputs_screen.dart';
import 'displays_screen.dart';
import 'navigation_screen.dart';
import 'menu_test_screen.dart';
import 'dialogs_screen.dart';
import 'design_system_screen.dart';
import 'spec_status_screen.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  final bool isDark;
  final Color seedColor;
  final ColorSystemType? systemType;
  final ValueChanged<bool> onDarkChanged;
  final ValueChanged<Color> onSeedColorChanged;
  final ValueChanged<ColorSystemType> onSystemTypeChanged;

  const HomeScreen({
    super.key,
    required this.isDark,
    required this.seedColor,
    required this.systemType,
    required this.onDarkChanged,
    required this.onSeedColorChanged,
    required this.onSystemTypeChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _initScreens();
  }

  @override
  void didUpdateWidget(HomeScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.seedColor != widget.seedColor ||
        oldWidget.onSeedColorChanged != widget.onSeedColorChanged) {
      _initScreens();
    }
  }

  void _initScreens() {
    _screens = [
      const ButtonsScreen(),
      const SelectionScreen(),
      const InputsScreen(),
      const DisplaysScreen(),
      const NavigationScreen(),
      const MenuTestScreen(),
      DialogsScreen(
        seedColor: widget.seedColor,
        onSeedColorChanged: widget.onSeedColorChanged,
      ),
      const DesignSystemScreen(),
      SpecStatusScreen(
        onJumpToTab: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLargeScreen = MediaQuery.of(context).size.width > 800;

    // List of navigation destinations
    const destinations = <NavigationDrawerDestination>[
      NavigationDrawerDestination(
        icon: Icon(Icons.smart_button_outlined),
        selectedIcon: Icon(Icons.smart_button),
        label: Text('Buttons'),
      ),
      NavigationDrawerDestination(
        icon: Icon(Icons.checklist_rtl_outlined),
        selectedIcon: Icon(Icons.checklist_rtl),
        label: Text('Selection Controls'),
      ),
      NavigationDrawerDestination(
        icon: Icon(Icons.input_outlined),
        selectedIcon: Icon(Icons.input),
        label: Text('Inputs & Chips'),
      ),
      NavigationDrawerDestination(
        icon: Icon(Icons.featured_play_list_outlined),
        selectedIcon: Icon(Icons.featured_play_list),
        label: Text('Displays & Feedback'),
      ),
      NavigationDrawerDestination(
        icon: Icon(Icons.explore_outlined),
        selectedIcon: Icon(Icons.explore),
        label: Text('Navigation & Menus'),
      ),
      NavigationDrawerDestination(
        icon: Icon(Icons.menu_open_outlined),
        selectedIcon: Icon(Icons.menu_open),
        label: Text('Android Menu Test Suite'),
      ),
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
      NavigationDrawerDestination(
        icon: Icon(Icons.fact_check_outlined),
        selectedIcon: Icon(Icons.fact_check),
        label: Text('MD3 Spec Status'),
      ),
    ];

    // Build the menu of seed colors
    Widget buildColorSelector() {
      final isDynamic = (widget.systemType ?? ColorSystemType.brand) == ColorSystemType.dynamicSeed;
      return PopupMenuButton<Color>(
        enabled: isDynamic,
        icon: Icon(
          Icons.color_lens_outlined,
          color: isDynamic ? theme.colorScheme.primary : theme.disabledColor,
        ),
        tooltip: isDynamic ? 'Change Seed Color' : 'Change Seed Color (Disabled in Brand Mode)',
        onSelected: widget.onSeedColorChanged,
        itemBuilder: (context) {
          return AppTheme.seedColors.map((item) {
            final name = item['name'] as String;
            final color = item['color'] as Color;
            final isSelected = widget.seedColor == color;
            return PopupMenuItem<Color>(
              value: color,
              child: Row(
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 12.0),
                  Text(
                    name,
                    style: TextStyle(
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  if (isSelected) ...[
                    const Spacer(),
                    Icon(Icons.check, size: 16, color: theme.colorScheme.primary),
                  ]
                ],
              ),
            );
          }).toList();
        },
      );
    }

    // Left Navigation Drawer Widget
    Widget buildDrawer() {
      return NavigationDrawer(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
          // Close drawer on small screen when clicked
          if (!isLargeScreen) {
            Navigator.pop(context);
          }
        },
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 20, 16, 10),
            child: Text(
              'Material 3 Gallery',
              style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          ...destinations,
          const Divider(indent: 28, endIndent: 28),
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 10, 16, 10),
            child: Text(
              'Quick Theme Settings',
              style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
            ),
          ),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 28.0),
            leading: Icon(widget.isDark ? Icons.dark_mode : Icons.light_mode),
            title: const Text('Dark Theme'),
            trailing: Switch(
              value: widget.isDark,
              onChanged: widget.onDarkChanged,
            ),
          ),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 28.0),
            leading: Icon((widget.systemType ?? ColorSystemType.brand) == ColorSystemType.dynamicSeed
                ? Icons.palette_outlined
                : Icons.palette),
            title: const Text('Dynamic Seed Theme'),
            subtitle: Text(
              (widget.systemType ?? ColorSystemType.brand) == ColorSystemType.dynamicSeed
                  ? 'M3 Algorithm Extraction'
                  : 'Figma Static Tokens',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            trailing: Switch(
              value: (widget.systemType ?? ColorSystemType.brand) == ColorSystemType.dynamicSeed,
              onChanged: (bool val) {
                widget.onSystemTypeChanged(
                  val ? ColorSystemType.dynamicSeed : ColorSystemType.brand,
                );
              },
            ),
          ),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Material 3 Components'),
        actions: [
          buildColorSelector(),
          IconButton(
            icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode),
            tooltip: 'Toggle Theme Mode',
            onPressed: () => widget.onDarkChanged(!widget.isDark),
          ),
          const SizedBox(width: 8.0),
        ],
      ),
      drawer: isLargeScreen ? null : buildDrawer(),
      body: Row(
        children: [
          if (isLargeScreen) ...[
            buildDrawer(),
            const VerticalDivider(width: 1, thickness: 1),
          ],
          Expanded(
            child: SafeArea(
              child: IndexedStack(
                index: _selectedIndex,
                children: _screens,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
