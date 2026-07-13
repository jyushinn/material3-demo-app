import 'package:flutter/material.dart';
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
    _tabController = TabController(length: 2, vsync: this);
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
            tabs: const [
              Tab(
                icon: Icon(Icons.compare_arrows),
                text: 'iOS vs Android Edit Menus & CAB',
              ),
              Tab(
                icon: Icon(Icons.tune),
                text: 'Menu Customizer Dashboard',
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
              } else {
                if (isWide) {
                  // Wide Screen layout: side-by-side live target & controls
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
                  // Compact Screen layout: stacked target & controls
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
              }
            },
          ),
        ],
      ),
    );
  }
}
