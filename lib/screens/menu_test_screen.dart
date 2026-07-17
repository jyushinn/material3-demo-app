import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/edit_menu_comparison_card.dart';
import '../widgets/menu_customizer_controls.dart';
import '../widgets/customizable_menu_preview.dart';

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
    _tabController = TabController(length: 3, vsync: this);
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
              } else {
                return const _NativeMenuBarDemo();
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
                SubmenuButton(
                  menuChildren: [
                    MenuItemButton(
                      leadingIcon: const Icon(Icons.note_add_outlined),
                      shortcut: const SingleActivator(LogicalKeyboardKey.keyN, control: true),
                      onPressed: () {},
                      child: const Text('New File'),
                    ),
                    MenuItemButton(
                      leadingIcon: const Icon(Icons.folder_open_outlined),
                      shortcut: const SingleActivator(LogicalKeyboardKey.keyO, control: true),
                      onPressed: () {},
                      child: const Text('Open Project...'),
                    ),
                    const Divider(),
                    MenuItemButton(
                      leadingIcon: const Icon(Icons.save_outlined),
                      shortcut: const SingleActivator(LogicalKeyboardKey.keyS, control: true),
                      onPressed: () {},
                      child: const Text('Save'),
                    ),
                  ],
                  child: const Text('File'),
                ),
                SubmenuButton(
                  menuChildren: [
                    MenuItemButton(
                      leadingIcon: const Icon(Icons.undo),
                      shortcut: const SingleActivator(LogicalKeyboardKey.keyZ, control: true),
                      onPressed: () {},
                      child: const Text('Undo'),
                    ),
                    MenuItemButton(
                      leadingIcon: const Icon(Icons.redo),
                      shortcut: const SingleActivator(LogicalKeyboardKey.keyY, control: true),
                      onPressed: () {},
                      child: const Text('Redo'),
                    ),
                    const Divider(),
                    MenuItemButton(
                      leadingIcon: const Icon(Icons.content_cut),
                      onPressed: () {},
                      child: const Text('Cut'),
                    ),
                    MenuItemButton(
                      leadingIcon: const Icon(Icons.content_copy),
                      onPressed: () {},
                      child: const Text('Copy'),
                    ),
                    MenuItemButton(
                      leadingIcon: const Icon(Icons.content_paste),
                      onPressed: () {},
                      child: const Text('Paste'),
                    ),
                  ],
                  child: const Text('Edit'),
                ),
                SubmenuButton(
                  menuChildren: [
                    MenuItemButton(
                      leadingIcon: const Icon(Icons.zoom_in),
                      onPressed: () {},
                      child: const Text('Zoom In'),
                    ),
                    MenuItemButton(
                      leadingIcon: const Icon(Icons.zoom_out),
                      onPressed: () {},
                      child: const Text('Zoom Out'),
                    ),
                    SubmenuButton(
                      leadingIcon: const Icon(Icons.palette),
                      menuChildren: [
                        MenuItemButton(
                          onPressed: () {},
                          child: const Text('Light Mode'),
                        ),
                        MenuItemButton(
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
