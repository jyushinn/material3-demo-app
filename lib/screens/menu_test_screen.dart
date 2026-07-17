import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/edit_menu_comparison_card.dart';
import '../widgets/menu_customizer_controls.dart';
import '../widgets/customizable_menu_preview.dart';
import '../widgets/expressive_menu_platform_view.dart';
import '../widgets/app_expressive_menu.dart';

class MenuTestScreen extends StatefulWidget {
  const MenuTestScreen({super.key});

  @override
  State<MenuTestScreen> createState() => _MenuTestScreenState();
}

class _MenuTestScreenState extends State<MenuTestScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  MenuCustomizerConfig _menuConfig = MenuCustomizerConfig();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.of(context).size.width > 900;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header title & subtitle
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.menu_open, color: theme.colorScheme.onPrimaryContainer, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Android Menu & Edit Toolbar Test Suite',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Explore iOS Edit Menus vs Android native Toolbar/CAB and interactively test all customizable M3 Menu parameters.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Tab Selector
          TabBar(
            controller: _tabController,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: const [
              Tab(
                icon: Icon(Icons.compare_arrows),
                text: 'iOS vs Android Edit Menus & CAB',
              ),
              Tab(
                icon: Icon(Icons.tune),
                text: 'Menu Customizer Dashboard',
              ),
              Tab(
                icon: Icon(Icons.web_asset),
                text: 'Desktop MenuBar (M3 Specs)',
              ),
              Tab(
                icon: Icon(Icons.widgets_outlined),
                text: 'PlatformView Expressive Menu',
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Tab Contents
          AnimatedBuilder(
            animation: _tabController,
            builder: (context, child) {
              if (_tabController.index == 0) {
                return const EditMenuComparisonCard();
              } else if (_tabController.index == 1) {
                if (isWide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 5,
                        child: CustomizableMenuPreview(config: _menuConfig),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        flex: 6,
                        child: MenuCustomizerControls(
                          config: _menuConfig,
                          onConfigChanged: (newConfig) {
                            setState(() {
                              _menuConfig = newConfig;
                            });
                          },
                        ),
                      ),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      CustomizableMenuPreview(config: _menuConfig),
                      const SizedBox(height: 20),
                      MenuCustomizerControls(
                        config: _menuConfig,
                        onConfigChanged: (newConfig) {
                          setState(() {
                            _menuConfig = newConfig;
                          });
                        },
                      ),
                    ],
                  );
                }
              } else if (_tabController.index == 2) {
                return const _NativeMenuBarDemo();
              } else {
                return const ExpressiveMenuPlatformView();
              }
            },
          ),
        ],
      ),
    );
  }
}

class _NativeMenuBarDemo extends StatelessWidget {
  const _NativeMenuBarDemo();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Native M3 MenuBar (Application Top Bar)',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              'Desktop & web style application menu bar supporting submenus, keyboard shortcuts, leading icons, and checkmarks.',
              style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 16),
            MenuBar(
              children: [
                AppExpressiveSubmenuItem(
                  menuChildren: [
                    AppExpressiveMenuItem(
                      leadingIcon: const Icon(Icons.note_add_outlined),
                      shortcutText: 'Ctrl+N',
                      onPressed: () {},
                      child: const Text('New File'),
                    ),
                    AppExpressiveMenuItem(
                      leadingIcon: const Icon(Icons.folder_open_outlined),
                      shortcutText: 'Ctrl+O',
                      onPressed: () {},
                      child: const Text('Open Project...'),
                    ),
                    const Divider(),
                    AppExpressiveMenuItem(
                      leadingIcon: const Icon(Icons.save_outlined),
                      shortcutText: 'Ctrl+S',
                      onPressed: () {},
                      child: const Text('Save'),
                    ),
                  ],
                  child: const Text('File'),
                ),
                AppExpressiveSubmenuItem(
                  menuChildren: [
                    AppExpressiveMenuItem(
                      leadingIcon: const Icon(Icons.undo),
                      shortcutText: 'Ctrl+Z',
                      onPressed: () {},
                      child: const Text('Undo'),
                    ),
                    AppExpressiveMenuItem(
                      leadingIcon: const Icon(Icons.redo),
                      shortcutText: 'Ctrl+Y',
                      onPressed: () {},
                      child: const Text('Redo'),
                    ),
                    const Divider(),
                    AppExpressiveMenuItem(
                      leadingIcon: const Icon(Icons.content_cut),
                      onPressed: () {},
                      child: const Text('Cut'),
                    ),
                    AppExpressiveMenuItem(
                      leadingIcon: const Icon(Icons.content_copy),
                      onPressed: () {},
                      child: const Text('Copy'),
                    ),
                    AppExpressiveMenuItem(
                      leadingIcon: const Icon(Icons.content_paste),
                      onPressed: () {},
                      child: const Text('Paste'),
                    ),
                  ],
                  child: const Text('Edit'),
                ),
                AppExpressiveSubmenuItem(
                  menuChildren: [
                    AppExpressiveMenuItem(
                      leadingIcon: const Icon(Icons.zoom_in),
                      onPressed: () {},
                      child: const Text('Zoom In'),
                    ),
                    AppExpressiveMenuItem(
                      leadingIcon: const Icon(Icons.zoom_out),
                      onPressed: () {},
                      child: const Text('Zoom Out'),
                    ),
                    AppExpressiveSubmenuItem(
                      leadingIcon: const Icon(Icons.palette),
                      menuChildren: [
                        AppExpressiveMenuItem(
                          onPressed: () {},
                          child: const Text('Light Mode'),
                        ),
                        AppExpressiveMenuItem(
                          onPressed: () {},
                          child: const Text('Dark Mode'),
                        ),
                      ],
                      child: const Text('Theme Color'),
                    ),
                  ],
                  child: const Text('View'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
