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
import 'px_vs_dp_screen.dart';
import 'figma_mcp_screen.dart';
import 'search_screen.dart';
import '../theme/app_theme.dart';
import '../widgets/app_expressive_menu.dart';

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
        oldWidget.systemType != widget.systemType ||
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
      DesignSystemScreen(
        systemType: widget.systemType,
        seedColor: widget.seedColor,
      ),
      SpecStatusScreen(
        onJumpToTab: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      const PxVsDpScreen(),
      const FigmaMcpScreen(),
      const SearchScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;
    final bool isWide = width > 640;

    const navItems = [
      (icon: Icons.smart_button_outlined, selectedIcon: Icons.smart_button, label: 'Buttons'),
      (icon: Icons.checklist_rtl_outlined, selectedIcon: Icons.checklist_rtl, label: 'Selection Controls'),
      (icon: Icons.input_outlined, selectedIcon: Icons.input, label: 'Inputs & Chips'),
      (icon: Icons.featured_play_list_outlined, selectedIcon: Icons.featured_play_list, label: 'Displays & Feedback'),
      (icon: Icons.explore_outlined, selectedIcon: Icons.explore, label: 'Navigation & Menus'),
      (icon: Icons.menu_open_outlined, selectedIcon: Icons.menu_open, label: 'Android Menu Test'),
      (icon: Icons.picture_in_picture_outlined, selectedIcon: Icons.picture_in_picture, label: 'Dialogs & Sheets'),
      (icon: Icons.dashboard_customize_outlined, selectedIcon: Icons.dashboard_customize, label: 'Design System'),
      (icon: Icons.fact_check_outlined, selectedIcon: Icons.fact_check, label: 'MD3 Spec Status'),
      (icon: Icons.aspect_ratio_outlined, selectedIcon: Icons.aspect_ratio, label: 'PX vs DP Demo'),
      (icon: Icons.hub_outlined, selectedIcon: Icons.hub, label: 'Design to Code'),
      (icon: Icons.search_outlined, selectedIcon: Icons.search, label: 'Search & M3 Search'),
    ];

    final drawerDestinations = navItems.map((item) {
      return NavigationDrawerDestination(
        icon: Icon(item.icon),
        selectedIcon: Icon(item.selectedIcon),
        label: SizedBox(width: 180, child: Text(item.label, overflow: TextOverflow.ellipsis)),
      );
    }).toList();

    // Build the menu of seed colors
    Widget buildColorSelector() {
      final isDynamic = (widget.systemType ?? ColorSystemType.brand) == ColorSystemType.dynamicSeed;
      return AppExpressivePopupMenuButton<Color>(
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

    // Left Navigation Drawer Widget (For Mobile Modal)
    Widget buildDrawer(BuildContext context) {
      return NavigationDrawer(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
          // Close drawer on small screen when clicked if open
          if (Scaffold.maybeOf(context)?.isDrawerOpen ?? false) {
            Navigator.pop(context);
          }
        },
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 20, 16, 10),
            child: Text(
              'OS UI Kit Playground',
              style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          ...drawerDestinations,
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
            leading: const Icon(Icons.color_lens_outlined),
            title: const Text('Seed Color Palette'),
            trailing: buildColorSelector(),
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
      drawer: isWide ? null : Builder(builder: (ctx) => buildDrawer(ctx)),
      body: Row(
        children: [
          if (isWide) ...[
            Builder(builder: (ctx) => buildDrawer(ctx)),
            const VerticalDivider(width: 1, thickness: 1),
          ],
          Expanded(
            child: Scaffold(
              appBar: AppBar(
                automaticallyImplyLeading: false,
                leading: isWide
                    ? null
                    : Builder(
                        builder: (ctx) => IconButton(
                          icon: const Icon(Icons.menu),
                          tooltip: 'Open Navigation Drawer',
                          onPressed: () => Scaffold.of(ctx).openDrawer(),
                        ),
                      ),
                title: Text(navItems[_selectedIndex].label),
                actions: [
                  IconButton(
                    icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode),
                    tooltip: 'Toggle Theme Mode',
                    onPressed: () => widget.onDarkChanged(!widget.isDark),
                  ),
                  const SizedBox(width: 8.0),
                ],
              ),
              body: SafeArea(
                top: false,
                child: IndexedStack(
                  index: _selectedIndex,
                  children: _screens,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
