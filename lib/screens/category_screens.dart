import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:m3e_core/m3e_core.dart';
import '../widgets/m3e_demo_widgets.dart';
import 'app_bar_demos.dart';
import 'dialogs_screen.dart';
import 'menu_test_screen.dart';
import '../widgets/d_sheets.dart';
import '../widgets/color_picker_content.dart';
import '../widgets/alarm_form_content.dart';
import 'pickers_category_screen.dart';
import 'package:animations/animations.dart';

// Helper for card wrapping
Widget _buildCard(BuildContext context, {required String title, required Widget child}) {
  return Card(
    elevation: 0,
    shape: RoundedRectangleBorder(
      side: BorderSide(
        color: Theme.of(context).colorScheme.outlineVariant,
      ),
      borderRadius: const BorderRadius.all(Radius.circular(12)),
    ),
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const Divider(height: 24.0),
          child,
        ],
      ),
    ),
  );
}

// 1. 标题栏 (App Bars)
class AppBarsCategoryScreen extends StatelessWidget {
  const AppBarsCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                AppBarsCategoryScreenNewOS(),
                AppBarsCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AppBarActionData {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const AppBarActionData({
    required this.icon,
    required this.label,
    required this.onPressed,
  });
}

enum DAppBarType { primary, secondary, edit, custom }

class DAppBar extends StatelessWidget implements PreferredSizeWidget {
  final DAppBarType type;
  final String title;
  final String? subtitle;
  final bool showLeading;
  final int? trailingCount;
  final List<AppBarActionData>? customActions;
  final double? simulatedWidth;
  final bool forRealPage;

  const DAppBar({
    super.key,
    required this.type,
    required this.title,
    this.subtitle,
    this.showLeading = true,
    this.trailingCount,
    this.customActions,
    this.simulatedWidth,
    this.forRealPage = false,
  });

  @override
  Size get preferredSize => Size.fromHeight(subtitle != null ? 64.0 : 56.0);

  // Helper method to retrieve standard actions data based on type and count
  List<AppBarActionData> _getActions(BuildContext context) {
    if (type == DAppBarType.custom) {
      return customActions ?? [];
    }

    final int count = trailingCount ?? 2;
    List<AppBarActionData> actions = [];
    if (type == DAppBarType.edit) {
      if (count >= 1) {
        actions.add(AppBarActionData(
          icon: Icons.check,
          label: '完成',
          onPressed: () {
            if (forRealPage) {
              Navigator.pop(context);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('点击了编辑标题栏的完成勾按钮')),
              );
            }
          },
        ));
      }
      // Unlimited actions generator
      final list = [
        Icons.delete_outline,
        Icons.share_outlined,
        Icons.info_outline,
        Icons.settings_outlined,
        Icons.help_outline,
      ];
      for (int i = 2; i <= count; i++) {
        final iconData = list[(i - 2) % list.length];
        actions.insert(0, AppBarActionData(
          icon: iconData,
          label: '操作 $i',
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('点击了编辑标题栏操作按钮 $i')),
            );
          },
        ));
      }
    } else {
      final list = [
        Icons.search,
        Icons.favorite_border,
        Icons.more_vert,
        Icons.notifications_none,
        Icons.share,
        Icons.settings_outlined,
        Icons.info_outline,
        Icons.help_outline,
      ];
      for (int i = 0; i < count; i++) {
        final iconData = list[i % list.length];
        final label = type == DAppBarType.primary ? '一级' : '次级';
        actions.add(AppBarActionData(
          icon: iconData,
          label: '操作 ${i + 1}',
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('点击了${label}操作按钮 ${i + 1}')),
            );
          },
        ));
      }
    }
    return actions;
  }

  // Builder method that renders standard icons or wraps them in PopupMenuButton when squeezed
  List<Widget> _buildActions(BuildContext context) {
    final allActions = _getActions(context);
    
    // Determine available width
    final double widthConstraint = forRealPage 
        ? MediaQuery.of(context).size.width 
        : (simulatedWidth ?? 360.0);
    
    final double leadingWidth = showLeading ? 48.0 : 0.0;
    const double minTitleWidth = 80.0;
    const double buttonWidth = 48.0;
    const double moreButtonWidth = 48.0;

    final double availableForActions = widthConstraint - leadingWidth - minTitleWidth;
    final int totalCount = allActions.length;

    int visibleCount = totalCount;
    int overflowCount = 0;

    if (totalCount * buttonWidth > availableForActions) {
      final double availableWithMore = availableForActions - moreButtonWidth;
      visibleCount = (availableWithMore / buttonWidth).floor();
      if (visibleCount < 0) visibleCount = 0;
      overflowCount = totalCount - visibleCount;
    }

    List<Widget> widgets = [];

    // Visible trailing actions (first visibleCount items)
    for (int i = 0; i < visibleCount; i++) {
      final action = allActions[i];
      widgets.add(
        IconButton(
          icon: Icon(action.icon),
          tooltip: action.label,
          onPressed: action.onPressed,
        ),
      );
    }

    // Right-side overflow actions go into a dropdown PopupMenuButton
    if (overflowCount > 0) {
      widgets.add(
        PopupMenuButton<int>(
          icon: const Icon(Icons.more_vert),
          tooltip: '更多操作',
          itemBuilder: (context) {
            // Hidden menu options should not have icons, only text
            return List.generate(overflowCount, (index) {
              // The items to show are from visibleCount to totalCount
              final action = allActions[visibleCount + index];
              return PopupMenuItem<int>(
                value: index,
                onTap: action.onPressed,
                child: Text(action.label),
              );
            });
          },
        ),
      );
    }

    return widgets;
  }

  // Helper to build simulated leading widget
  Widget? _buildLeading(BuildContext context) {
    if (!showLeading) return null;
    
    if (type == DAppBarType.primary) {
      return IconButton(
        icon: const Icon(Icons.menu),
        tooltip: '菜单',
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('点击了一级标题栏头部菜单按钮')),
          );
        },
      );
    } else if (type == DAppBarType.secondary) {
      return IconButton(
        icon: const Icon(Icons.arrow_back),
        tooltip: '返回',
        onPressed: () {
          if (forRealPage) {
            Navigator.pop(context);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('点击了次级标题栏头部返回按钮')),
            );
          }
        },
      );
    } else if (type == DAppBarType.edit) {
      return IconButton(
        icon: const Icon(Icons.close),
        tooltip: '取消',
        onPressed: () {
          if (forRealPage) {
            Navigator.pop(context);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('点击了编辑标题栏头部取消按钮')),
            );
          }
        },
      );
    } else if (type == DAppBarType.custom) {
      // Default custom leading is back button
      return IconButton(
        icon: const Icon(Icons.arrow_back),
        tooltip: '返回',
        onPressed: () => Navigator.maybePop(context),
      );
    }
    return null;
  }

  // Helper to build title widget with M3 native compliant typography and truncation
  Widget _buildTitle(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    // Text styling size and weights conforming to M3 specs
    final double titleFontSize = type == DAppBarType.primary ? 22.0 : 18.0;
    const FontWeight titleFontWeight = FontWeight.w500; // Medium weight is native standard

    if (subtitle != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: titleFontSize,
              fontWeight: titleFontWeight,
              color: colorScheme.onSurface,
            ),
          ),
          Text(
            subtitle!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.0, // native subtitle size
              fontWeight: FontWeight.w400, // native subtitle weight
              color: colorScheme.onSurfaceVariant, // native subtitle variant color
            ),
          ),
        ],
      );
    } else {
      return Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: titleFontSize,
          fontWeight: titleFontWeight,
          color: colorScheme.onSurface,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return AppBar(
      primary: forRealPage,
      backgroundColor: colorScheme.surface,
      leading: _buildLeading(context),
      title: _buildTitle(context),
      centerTitle: false,
      actions: _buildActions(context),
    );
  }
}

class FullWidthMultiListPage extends StatelessWidget {
  final DAppBar appBar;

  const FullWidthMultiListPage({
    super.key,
    required this.appBar,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: appBar,
      body: Stack(
        children: [
          // Pinned Full-width Multi-list ScrollView
          ListView.builder(
            itemCount: 20,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: colorScheme.secondaryContainer,
                      child: Text('${index + 1}', style: TextStyle(color: colorScheme.onSecondaryContainer)),
                    ),
                    title: Text('通栏列表项 ${index + 1}'),
                    subtitle: Text('这是第 ${index + 1} 个全宽多功能列表的辅助说明文字。'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 12),
                    onTap: () {},
                  ),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                ],
              );
            },
          ),
          // Center Exit Button
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
              decoration: BoxDecoration(
                color: colorScheme.surface.withAlpha(230),
                borderRadius: BorderRadius.circular(28.0),
                border: Border.all(color: colorScheme.outlineVariant),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: FilledButton.icon(
                icon: const Icon(Icons.exit_to_app),
                label: const Text('退出全屏页', style: TextStyle(fontWeight: FontWeight.bold)),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AppBarsCategoryScreenNewOS extends StatefulWidget {
  const AppBarsCategoryScreenNewOS({super.key});

  @override
  State<AppBarsCategoryScreenNewOS> createState() => _AppBarsCategoryScreenNewOSState();
}

class _AppBarsCategoryScreenNewOSState extends State<AppBarsCategoryScreenNewOS> {
  bool _showLeading = true;
  int _trailingCount = 2;
  bool _isDoubleLine = false;
  bool _useLongTitle = false;
  double _sandboxWidth = 360.0;

  // Helper to build a preview container simulating a device screen
  Widget _buildDeviceSandbox(BuildContext context, String barType) {
    final colorScheme = Theme.of(context).colorScheme;
    final String barLabel = barType == 'primary' 
        ? '一级标题栏 (Primary App Bar)' 
        : (barType == 'secondary' ? '次级标题栏 (Secondary App Bar)' : '编辑标题栏 (Edit App Bar)');

    final DAppBarType appBarType = barType == 'primary'
        ? DAppBarType.primary
        : (barType == 'secondary' ? DAppBarType.secondary : DAppBarType.edit);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              barLabel,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12.0),
            Center(
              child: Container(
                width: _sandboxWidth,
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(12.0),
                  border: Border.all(color: colorScheme.outlineVariant),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Encapsulated Custom App Bar (DAppBar)
                      DAppBar(
                        type: appBarType,
                        title: _useLongTitle
                            ? (barType == 'primary' ? '超级长的一级标题栏文本内容以测试省略和裁剪效果' : (barType == 'secondary' ? '超级长的次级标题栏文本内容以测试省略和裁剪效果' : '超级长的编辑标题栏文本内容以测试省略和裁剪效果'))
                            : (barType == 'primary' ? '一级标题栏' : (barType == 'secondary' ? '次级标题栏' : '编辑标题栏')),
                        subtitle: _isDoubleLine
                            ? (_useLongTitle ? '超级长的副标题辅助文本内容以测试双行情况下的空间分配和省略裁切效果' : '副标题辅助文本内容')
                            : null,
                        showLeading: _showLeading,
                        trailingCount: _trailingCount,
                        simulatedWidth: _sandboxWidth,
                      ),
                      // Simulated Full-width List Content
                      Material(
                        color: colorScheme.surfaceContainerLowest,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListTile(
                              dense: true,
                              title: const Text('通栏列表项 A (点击进入全屏页)'),
                              subtitle: const Text('点击此项测试全屏展示及退出交互'),
                              trailing: const Icon(Icons.arrow_forward_ios, size: 12),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => FullWidthMultiListPage(
                                      appBar: DAppBar(
                                        type: appBarType,
                                        title: _useLongTitle
                                            ? (barType == 'primary' ? '超级长的一级标题栏全屏页文本内容以测试省略' : (barType == 'secondary' ? '超级长的次级标题栏全屏页文本内容以测试省略' : '超级长的编辑标题栏全屏页文本内容以测试省略'))
                                            : (barType == 'primary' ? '一级标题栏全屏页' : (barType == 'secondary' ? '次级标题栏全屏页' : '编辑标题栏全屏页')),
                                        subtitle: _isDoubleLine
                                            ? (_useLongTitle ? '超级长的副标题辅助文本内容以测试双行情况下的空间分配和省略裁切效果' : '副标题辅助文本内容')
                                            : null,
                                        showLeading: _showLeading,
                                        trailingCount: _trailingCount,
                                        forRealPage: true,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                            const Divider(height: 1, indent: 16),
                            ListTile(
                              dense: true,
                              title: const Text('通栏列表项 B (点击进入全屏页)'),
                              subtitle: const Text('支持完整的 App Bar 配置继承'),
                              trailing: const Icon(Icons.arrow_forward_ios, size: 12),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => FullWidthMultiListPage(
                                      appBar: DAppBar(
                                        type: appBarType,
                                        title: _useLongTitle
                                            ? (barType == 'primary' ? '超级长的一级标题栏全屏页文本内容以测试省略' : (barType == 'secondary' ? '超级长的次级标题栏全屏页文本内容以测试省略' : '超级长的编辑标题栏全屏页文本内容以测试省略'))
                                            : (barType == 'primary' ? '一级标题栏全屏页' : (barType == 'secondary' ? '次级标题栏全屏页' : '编辑标题栏全屏页')),
                                        subtitle: _isDoubleLine
                                            ? (_useLongTitle ? '超级长的副标题辅助文本内容以测试双行情况下的空间分配和省略裁切效果' : '副标题辅助文本内容')
                                            : null,
                                        showLeading: _showLeading,
                                        trailingCount: _trailingCount,
                                        forRealPage: true,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('New OS 标题栏 (DAppBar)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            '去掉了大号尺寸双层的设计，只保留居左的单层标题栏。一级标题栏字号较大，次级默认带返回键，编辑默认带X与完成勾。',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24.0),

          // 1. Tiled Sandbox Previews
          _buildDeviceSandbox(context, 'primary'),
          const SizedBox(height: 12.0),
          _buildDeviceSandbox(context, 'secondary'),
          const SizedBox(height: 12.0),
          _buildDeviceSandbox(context, 'edit'),
          const SizedBox(height: 24.0),

          // 2. Interactive Controls Card
          _buildCard(
            context,
            title: '配置属性控制面板 (Controls Panel)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 2.1 Simulated available width slider
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Expanded(
                            child: Text('模拟标题栏可用宽度 (Simulated Width)'),
                          ),
                          Text('${_sandboxWidth.toInt()} dp', style: const TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Slider(
                        value: _sandboxWidth,
                        min: 180.0,
                        max: 400.0,
                        onChanged: (val) {
                          setState(() {
                            _sandboxWidth = val;
                          });
                        },
                      ),
                    ],
                  ),
                ),
                const Divider(),

                // 2.2 Super Long Title Toggle
                SwitchListTile(
                  title: const Text('超长标题文本切换 (Super Long Title)'),
                  value: _useLongTitle,
                  onChanged: (val) {
                    setState(() {
                      _useLongTitle = val;
                    });
                  },
                ),
                const Divider(),

                // 2.3 Leading Toggle
                SwitchListTile(
                  title: const Text('显示头部图标 (Show Leading Icon)'),
                  value: _showLeading,
                  onChanged: (val) {
                    setState(() {
                      _showLeading = val;
                    });
                  },
                ),
                const Divider(),

                // 2.4 Line switch toggle
                SwitchListTile(
                  title: const Text('单行/双行标题切换 (Single/Double Line)'),
                  value: _isDoubleLine,
                  onChanged: (val) {
                    setState(() {
                      _isDoubleLine = val;
                    });
                  },
                ),
                const Divider(),
                
                // 2.5 Trailing Icon count controller (No upper limit)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('尾部图标数量 (Action Icons Count)'),
                            Text(
                              '尾部图标数量不设上限，支持无限增减',
                              style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          IconButton.filledTonal(
                            icon: const Icon(Icons.remove),
                            onPressed: _trailingCount > 0 
                                ? () => setState(() => _trailingCount--) 
                                : null,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12.0),
                            child: Text(
                              '$_trailingCount',
                              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ),
                          IconButton.filledTonal(
                            icon: const Icon(Icons.add),
                            onPressed: () => setState(() => _trailingCount++),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AppBarsCategoryScreenMaterial extends StatelessWidget {
  const AppBarsCategoryScreenMaterial({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('标题栏 (App Bars)', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Material 3 Top App Bars display information and actions at the top of a screen.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Top App Bars (四种规格)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tap on any bar below to enter a full-screen scroll collapse demo:\n'
                  '点击下方任意标题栏，可进入专属的上下滑动测试页：',
                  style: TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 16.0),
                GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SearchAppBarDemo())),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12.0),
                    decoration: BoxDecoration(border: Border.all(color: Theme.of(context).colorScheme.outlineVariant)),
                    child: AppBar(
                      primary: false,
                      leading: const Icon(Icons.arrow_back),
                      title: const Text('Center-aligned (Tap to test scroll)'),
                      centerTitle: true,
                      actions: [IconButton(icon: const Icon(Icons.account_circle), onPressed: () {})],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SmallAppBarDemo())),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12.0),
                    decoration: BoxDecoration(border: Border.all(color: Theme.of(context).colorScheme.outlineVariant)),
                    child: AppBar(
                      primary: false,
                      leading: const Icon(Icons.menu),
                      title: const Text('Small App Bar (Tap to test scroll)'),
                      actions: [
                        IconButton(icon: const Icon(Icons.favorite), onPressed: () {}),
                        IconButton(icon: const Icon(Icons.search), onPressed: () {}),
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const MediumAppBarDemo())),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12.0),
                    decoration: BoxDecoration(border: Border.all(color: Theme.of(context).colorScheme.outlineVariant)),
                    child: SizedBox(
                      height: 80,
                      child: AppBar(
                        primary: false,
                        toolbarHeight: 80,
                        leading: const Icon(Icons.close),
                        title: const Text('Medium App Bar (Tap to test scroll)', style: TextStyle(fontSize: 18)),
                        actions: [IconButton(icon: const Icon(Icons.more_vert), onPressed: () {})],
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LargeAppBarDemo())),
                  child: Container(
                    decoration: BoxDecoration(border: Border.all(color: Theme.of(context).colorScheme.outlineVariant)),
                    child: SizedBox(
                      height: 100,
                      child: AppBar(
                        primary: false,
                        toolbarHeight: 100,
                        leading: const Icon(Icons.menu),
                        title: const Text('Large App Bar (Tap to test scroll)', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 3. 弹框 (Dialogs)
class DialogsCategoryScreen extends StatelessWidget {
  final Color seedColor;
  final ValueChanged<Color> onSeedColorChanged;

  const DialogsCategoryScreen({
    super.key,
    required this.seedColor,
    required this.onSeedColorChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DialogsScreen(seedColor: seedColor, onSeedColorChanged: onSeedColorChanged);
  }
}

// 4. 列表 (Lists)
class ListsCategoryScreen extends StatelessWidget {
  const ListsCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                ListsCategoryScreenNewOS(),
                ListsCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ListsCategoryScreenNewOS extends StatefulWidget {
  const ListsCategoryScreenNewOS({super.key});

  @override
  State<ListsCategoryScreenNewOS> createState() => _ListsCategoryScreenNewOSState();
}

class _ListsCategoryScreenNewOSState extends State<ListsCategoryScreenNewOS> {
  int _selectedRadioGrouped = 1;
  final Set<int> _checkedGrouped = {0};
  late List<String> _reorderableItems;
  ListTileControlAffinity _controlAffinity = ListTileControlAffinity.leading;

  @override
  void initState() {
    super.initState();
    _reorderableItems = List.generate(5, (index) => 'List Item ${String.fromCharCode(65 + index)}');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('列表 (Lists)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Lists are continuous, vertical indexes of text or images.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Lists & Subheaders (列表与打组设计)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Grouped Segmented List', style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 8.0,
                  children: [
                    ChoiceChip(
                      label: const Text('Leading (头部)'),
                      selected: _controlAffinity == ListTileControlAffinity.leading,
                      onSelected: (selected) {
                        if (selected) setState(() => _controlAffinity = ListTileControlAffinity.leading);
                      },
                    ),
                    ChoiceChip(
                      label: const Text('Trailing (尾部)'),
                      selected: _controlAffinity == ListTileControlAffinity.trailing,
                      onSelected: (selected) {
                        if (selected) setState(() => _controlAffinity = ListTileControlAffinity.trailing);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16.0),
                Material(
                  color: theme.colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(16.0),
                  clipBehavior: Clip.antiAlias,
                  child: CheckboxListTile(
                    value: _checkedGrouped.contains(0),
                    controlAffinity: _controlAffinity,
                    onChanged: (val) {
                      setState(() {
                        if (val == true) {
                          _checkedGrouped.add(0);
                        } else {
                          _checkedGrouped.remove(0);
                        }
                      });
                    },
                    title: const Text('Multi-choice Item (Checkbox)'),
                    subtitle: const Text('Checkboxes default to leading edge.'),
                  ),
                ),
                const SizedBox(height: 8.0),
                Material(
                  color: theme.colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(16.0),
                  clipBehavior: Clip.antiAlias,
                  child: RadioListTile<int>(
                    value: 1,
                    groupValue: _selectedRadioGrouped,
                    controlAffinity: _controlAffinity,
                    onChanged: (val) {
                      if (val != null) setState(() => _selectedRadioGrouped = val);
                    },
                    title: const Text('Single-choice Item (Radio)'),
                    subtitle: const Text('Radio buttons default to leading edge.'),
                  ),
                ),
                const SizedBox(height: 24.0),
                Text('Reorderable List Demo (拖拽列表演示)', style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8.0),
                SizedBox(
                  height: _reorderableItems.length * 56.0,
                  child: ReorderableListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    buildDefaultDragHandles: false,
                    itemCount: _reorderableItems.length,
                    onReorder: (oldIndex, newIndex) {
                      setState(() {
                        if (oldIndex < newIndex) newIndex -= 1;
                        final item = _reorderableItems.removeAt(oldIndex);
                        _reorderableItems.insert(newIndex, item);
                      });
                    },
                    itemBuilder: (context, index) {
                      final item = _reorderableItems[index];
                      return ListTile(
                        key: ValueKey(item),
                        leading: CircleAvatar(
                          backgroundColor: theme.colorScheme.primaryContainer,
                          child: Text('${index + 1}', style: TextStyle(color: theme.colorScheme.onPrimaryContainer, fontSize: 12, fontWeight: FontWeight.bold)),
                        ),
                        title: Text(item),
                        subtitle: const Text('Hold and drag from the trailing handle to reorder.'),
                        trailing: ReorderableDragStartListener(
                          index: index,
                          child: const Icon(Icons.drag_handle),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ListsCategoryScreenMaterial extends StatefulWidget {
  const ListsCategoryScreenMaterial({super.key});

  @override
  State<ListsCategoryScreenMaterial> createState() => _ListsCategoryScreenMaterialState();
}

class _ListsCategoryScreenMaterialState extends State<ListsCategoryScreenMaterial> {
  int _selectedRadioGrouped = 1;
  final Set<int> _checkedGrouped = {0};
  late List<String> _reorderableItems;
  ListTileControlAffinity _controlAffinity = ListTileControlAffinity.leading;

  @override
  void initState() {
    super.initState();
    _reorderableItems = List.generate(5, (index) => 'List Item ${String.fromCharCode(65 + index)}');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('列表 (Lists)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Lists are continuous, vertical indexes of text or images.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Lists & Subheaders (列表与打组设计)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Grouped Segmented List', style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 8.0,
                  children: [
                    ChoiceChip(
                      label: const Text('Leading (头部)'),
                      selected: _controlAffinity == ListTileControlAffinity.leading,
                      onSelected: (selected) {
                        if (selected) setState(() => _controlAffinity = ListTileControlAffinity.leading);
                      },
                    ),
                    ChoiceChip(
                      label: const Text('Trailing (尾部)'),
                      selected: _controlAffinity == ListTileControlAffinity.trailing,
                      onSelected: (selected) {
                        if (selected) setState(() => _controlAffinity = ListTileControlAffinity.trailing);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16.0),
                Material(
                  color: theme.colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(16.0),
                  clipBehavior: Clip.antiAlias,
                  child: CheckboxListTile(
                    value: _checkedGrouped.contains(0),
                    controlAffinity: _controlAffinity,
                    onChanged: (val) {
                      setState(() {
                        if (val == true) {
                          _checkedGrouped.add(0);
                        } else {
                          _checkedGrouped.remove(0);
                        }
                      });
                    },
                    title: const Text('Multi-choice Item (Checkbox)'),
                    subtitle: const Text('Checkboxes default to leading edge.'),
                  ),
                ),
                const SizedBox(height: 8.0),
                Material(
                  color: theme.colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(16.0),
                  clipBehavior: Clip.antiAlias,
                  child: RadioListTile<int>(
                    value: 1,
                    groupValue: _selectedRadioGrouped,
                    controlAffinity: _controlAffinity,
                    onChanged: (val) {
                      if (val != null) setState(() => _selectedRadioGrouped = val);
                    },
                    title: const Text('Single-choice Item (Radio)'),
                    subtitle: const Text('Radio buttons default to leading edge.'),
                  ),
                ),
                const SizedBox(height: 24.0),
                Text('Reorderable List Demo (拖拽列表演示)', style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8.0),
                SizedBox(
                  height: _reorderableItems.length * 56.0,
                  child: ReorderableListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    buildDefaultDragHandles: false,
                    itemCount: _reorderableItems.length,
                    onReorder: (oldIndex, newIndex) {
                      setState(() {
                        if (oldIndex < newIndex) newIndex -= 1;
                        final item = _reorderableItems.removeAt(oldIndex);
                        _reorderableItems.insert(newIndex, item);
                      });
                    },
                    itemBuilder: (context, index) {
                      final item = _reorderableItems[index];
                      return ListTile(
                        key: ValueKey(item),
                        leading: CircleAvatar(
                          backgroundColor: theme.colorScheme.primaryContainer,
                          child: Text('${index + 1}', style: TextStyle(color: theme.colorScheme.onPrimaryContainer, fontSize: 12, fontWeight: FontWeight.bold)),
                        ),
                        title: Text(item),
                        subtitle: const Text('Hold and drag from the trailing handle to reorder.'),
                        trailing: ReorderableDragStartListener(
                          index: index,
                          child: const Icon(Icons.drag_handle),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // M3 Expressive Dynamic Radii Card List
          _buildCard(
            context,
            title: 'M3 Expressive Dynamic Radii Card List',
            child: M3ECardListDemo(),
          ),

          const SizedBox(height: 16.0),

          // M3 Expressive Expandable Accordion
          _buildCard(
            context,
            title: 'M3 Expressive Expandable Accordion',
            child: M3EExpandableDemo(),
          ),

          const SizedBox(height: 16.0),

          // M3 Expressive Swipe-to-Dismiss Cards
          _buildCard(
            context,
            title: 'M3 Expressive Swipe-to-Dismiss Cards',
            child: M3EDismissibleDemo(),
          ),
        ],
      ),
    );
  }
}

// 5. 菜单 (Menus)
class MenusCategoryScreen extends StatelessWidget {
  const MenusCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                MenusCategoryScreenNewOS(),
                MenusCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MenusCategoryScreenNewOS extends StatelessWidget {
  const MenusCategoryScreenNewOS({super.key});

  @override
  Widget build(BuildContext context) {
    return const MenuTestScreen();
  }
}

class MenusCategoryScreenMaterial extends StatelessWidget {
  const MenusCategoryScreenMaterial({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Original menu test screen content
          const MenuTestScreen(),

          // M3 Expressive Dropdown Menu
          Padding(
            padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 16.0),
            child: Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                side: BorderSide(color: theme.colorScheme.outlineVariant),
                borderRadius: const BorderRadius.all(Radius.circular(12)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'M3 Expressive Dropdown Menu',
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const Divider(height: 24.0),
                    M3EDropdownDemo(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 8. 面板与抽屉 (Panels, Bottom Sheets & Popovers)
class PanelsCategoryScreen extends StatelessWidget {
  const PanelsCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                PanelsCategoryScreenNewOS(),
                PanelsCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PanelsCategoryScreenNewOS extends StatefulWidget {
  const PanelsCategoryScreenNewOS({super.key});

  @override
  State<PanelsCategoryScreenNewOS> createState() => _PanelsCategoryScreenNewOSState();
}

class _PanelsCategoryScreenNewOSState extends State<PanelsCategoryScreenNewOS> {
  final GlobalKey _colorPickerButtonKey = GlobalKey();
  final LayerLink _colorPickerLink = LayerLink();

  final GlobalKey _alarmPopoverButtonKey = GlobalKey();
  final LayerLink _alarmPopoverLink = LayerLink();

  bool _isDocked = true;
  String _selectedPreset = 'M3 Expressive Spring';
  Curve _selectedCurve = AppMotionTokens.scaleCurve;
  Duration _selectedDuration = AppMotionTokens.entranceDuration;

  // Advanced custom tuning parameters
  bool _useCustomCurve = false;
  double _customX1 = 0.2;
  double _customY1 = 0.0;
  double _customX2 = 0.0;
  double _customY2 = 1.0;
  int _customDurationMs = 400;

  Curve get _currentCurve => _useCustomCurve ? Cubic(_customX1, _customY1, _customX2, _customY2) : _selectedCurve;
  Duration get _currentDuration => _useCustomCurve ? Duration(milliseconds: _customDurationMs) : _selectedDuration;

  Widget _buildSliderRow({
    required String label,
    required double value,
    required double min,
    required double max,
    required ValueChanged<double> onChanged,
    int? divisions,
    String valueSuffix = '',
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontSize: 12)),
              Text(
                '${value.toStringAsFixed(valueSuffix == 'ms' ? 0 : 2)}$valueSuffix',
                style: const TextStyle(fontSize: 12, fontFamily: 'monospace', fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 2,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
            ),
            child: Slider(
              value: value,
              min: min,
              max: max,
              divisions: divisions,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }

  static const List<Map<String, dynamic>> _presets = [
    {
      'name': 'M3 Emphasized',
      'curve': Cubic(0.2, 0.0, 0.0, 1.0),
      'duration': Duration(milliseconds: 400),
    },
    {
      'name': 'M3 Decelerate',
      'curve': Cubic(0.0, 0.0, 0.2, 1.0),
      'duration': Duration(milliseconds: 300),
    },
    {
      'name': 'M3 Expressive Spring',
      'curve': Curves.easeOutBack,
      'duration': Duration(milliseconds: 400),
    },
    {
      'name': 'M3 Expressive Elastic',
      'curve': Curves.elasticOut,
      'duration': Duration(milliseconds: 650),
    },
    {
      'name': 'Fluid / Linear',
      'curve': Curves.linear,
      'duration': Duration(milliseconds: 300),
    },
  ];

  void _showColorPickerPopover(BuildContext context) {
    showDSheet(
      context: context,
      desktopLayout: DesktopLayout.anchoredPopover,
      anchorKey: _colorPickerButtonKey,
      layerLink: _colorPickerLink,
      popoverHeight: 240.0,
      detents: const [0.5],
      isDraggable: false,
      isDocked: _isDocked,
      entranceDuration: _currentDuration,
      scaleCurve: _currentCurve,
      slideCurve: _currentCurve,
      builder: (onClose) => ColorPickerContent(
        currentSeed: Theme.of(context).colorScheme.primary,
        onColorSelected: (_) {},
        onClose: onClose,
      ),
    );
  }

  void _showAlarmFormPopover(BuildContext context) {
    showDSheet(
      context: context,
      desktopLayout: DesktopLayout.anchoredPopover,
      anchorKey: _alarmPopoverButtonKey,
      layerLink: _alarmPopoverLink,
      popoverHeight: 460.0,
      detents: const [0.85],
      isDraggable: true,
      isDocked: _isDocked,
      entranceDuration: _currentDuration,
      scaleCurve: _currentCurve,
      slideCurve: _currentCurve,
      builder: (onClose) => AlarmFormContent(
        onCancel: onClose,
        onSave: (data) {
          onClose();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('闹钟已保存: ${data['time']} (${data['label']})'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
      ),
    );
  }

  void _showAdaptiveAlarmModal(BuildContext context) {
    showDSheet(
      context: context,
      desktopLayout: DesktopLayout.centeredDialog,
      detents: const [0.85, 1.0],
      isDraggable: true,
      isDocked: _isDocked,
      entranceDuration: _currentDuration,
      scaleCurve: _currentCurve,
      slideCurve: _currentCurve,
      builder: (onClose) => AlarmFormContent(
        onCancel: onClose,
        onSave: (data) {
          onClose();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('闹钟已保存: ${data['time']} (${data['label']})'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
      ),
    );
  }

  void _showAdaptiveIOSSheet(BuildContext context) {
    showDSheet(
      context: context,
      title: 'DSheets 自适应面板',
      desktopLayout: DesktopLayout.centeredDialog,
      detents: const [0.5, 0.88],
      isDraggable: true,
      isDocked: _isDocked,
      entranceDuration: _currentDuration,
      scaleCurve: _currentCurve,
      slideCurve: _currentCurve,
      builder: (onClose) => const Center(
        child: Text('支持大屏居中/小屏贴底的 DSheets 自适应面板 (封装底层)'),
      ),
    );
  }

  void _showSnappingListSheet(BuildContext context) {
    showDSheet(
      context: context,
      title: '三档可拖拽列表',
      desktopLayout: DesktopLayout.centeredDialog,
      detents: const [0.4, 0.7, 0.95],
      isDraggable: true,
      isDocked: _isDocked,
      entranceDuration: _currentDuration,
      scaleCurve: _currentCurve,
      slideCurve: _currentCurve,
      builder: (onClose) => Material(
        color: Colors.transparent,
        child: ListView.builder(
          itemCount: 20,
          itemBuilder: (ctx, idx) => ListTile(
            leading: CircleAvatar(child: Text('${idx + 1}')),
            title: Text('DSheets Option #${idx + 1}'),
            subtitle: const Text('支持 40%, 70%, 95% 三档可拖拽吸停高度'),
            onTap: onClose,
          ),
        ),
      ),
    );
  }

  void _showFixedFullscreenListSheet(BuildContext context) {
    showDSheet(
      context: context,
      desktopLayout: DesktopLayout.centeredDialog,
      detents: const [1.0],
      isDraggable: false,
      isDocked: _isDocked,
      entranceDuration: _currentDuration,
      scaleCurve: _currentCurve,
      slideCurve: _currentCurve,
      builder: (onClose) => Scaffold(
        appBar: AppBar(
          title: const Text('固定全屏面板 (Fixed Fullscreen)'),
          leading: IconButton(icon: const Icon(Icons.close), onPressed: onClose),
        ),
        body: ListView.builder(
          itemCount: 30,
          itemBuilder: (ctx, idx) => ListTile(
            title: Text('Fixed Item #${idx + 1}'),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('面板（Sheets）', style: theme.textTheme.headlineMedium),
            const SizedBox(height: 8.0),
            Text(
              'Sheets and panels slide up from the bottom or adapt into floating surfaces, modal overlays, and popover windows.',
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 24.0),

            // 1. 自适应面板动效与贴底配置
            _buildCard(
              context,
              title: '1. 自适应面板动效与贴底调试 (Adaptive Motion Config)',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Docked Bottom Sheet Mode (贴底模式 / isDocked)'),
                    subtitle: const Text('关闭时手机端展示为边距悬浮卡片，开启时无缝贴底。'),
                    value: _isDocked,
                    onChanged: (bool value) {
                      setState(() {
                        _isDocked = value;
                      });
                    },
                  ),
                  const Divider(height: 24.0),
                  const Text(
                    'Entrance Transition Preset (动效曲线与时间预设):',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8.0),
                  Wrap(
                    spacing: 8.0,
                    runSpacing: 8.0,
                    children: _presets.map((preset) {
                      final bool isSelected = !_useCustomCurve && _selectedPreset == preset['name'];
                      return ChoiceChip(
                        label: Text(preset['name'] as String),
                        selected: isSelected,
                        onSelected: (bool selected) {
                          if (selected) {
                            setState(() {
                              _useCustomCurve = false;
                              _selectedPreset = preset['name'] as String;
                              _selectedCurve = preset['curve'] as Curve;
                              _selectedDuration = preset['duration'] as Duration;
                            });
                          }
                        },
                      );
                    }).toList(),
                  ),
                  const Divider(height: 24.0),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('启用高级自定义动效参数 (Advanced Custom Tuning)'),
                    subtitle: const Text('开启后可手动配置 Cubic Bezier 贝塞尔曲线控制点和动画时长。'),
                    value: _useCustomCurve,
                    onChanged: (bool value) {
                      setState(() {
                        _useCustomCurve = value;
                      });
                    },
                  ),
                  if (_useCustomCurve) ...[
                    const SizedBox(height: 12.0),
                    Text(
                      'Cubic Bezier: Cubic(${_customX1.toStringAsFixed(2)}, ${_customY1.toStringAsFixed(2)}, ${_customX2.toStringAsFixed(2)}, ${_customY2.toStringAsFixed(2)})',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    _buildSliderRow(
                      label: '控制点 X1 (0.0 - 1.0)',
                      value: _customX1,
                      min: 0.0,
                      max: 1.0,
                      onChanged: (val) => setState(() => _customX1 = val),
                    ),
                    _buildSliderRow(
                      label: '控制点 Y1 (-1.5 - 2.5)',
                      value: _customY1,
                      min: -1.5,
                      max: 2.5,
                      onChanged: (val) => setState(() => _customY1 = val),
                    ),
                    _buildSliderRow(
                      label: '控制点 X2 (0.0 - 1.0)',
                      value: _customX2,
                      min: 0.0,
                      max: 1.0,
                      onChanged: (val) => setState(() => _customX2 = val),
                    ),
                    _buildSliderRow(
                      label: '控制点 Y2 (-1.5 - 2.5)',
                      value: _customY2,
                      min: -1.5,
                      max: 2.5,
                      onChanged: (val) => setState(() => _customY2 = val),
                    ),
                    _buildSliderRow(
                      label: '动画时长 (100ms - 2000ms)',
                      value: _customDurationMs.toDouble(),
                      min: 100.0,
                      max: 2000.0,
                      divisions: 19,
                      onChanged: (val) => setState(() => _customDurationMs = val.toInt()),
                      valueSuffix: 'ms',
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16.0),

            // 2. 底部抽屉 (Modal Bottom Sheets)
            _buildCard(
              context,
              title: '2. 底部抽屉与贴底面板 (Bottom Sheets)',
              child: Wrap(
                spacing: 12.0,
                runSpacing: 12.0,
                children: [
                  FilledButton.icon(
                    onPressed: () {
                      showModalBottomSheet<void>(
                        context: context,
                        builder: (context) => SizedBox(
                          height: 220,
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text('Modal Bottom Sheet Content', style: TextStyle(fontWeight: FontWeight.bold)),
                                const SizedBox(height: 16.0),
                                ElevatedButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('关闭 (Close)'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.vertical_align_top),
                    label: const Text('Show Modal Bottom Sheet'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16.0),

            // 3. DSheets 自适应多端面板 (DSheets)
            _buildCard(
              context,
              title: '3. DSheets 自适应多端面板 (DSheets)',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '小屏端上滑为底部 Panel，大屏端自适应为居中卡片。标题栏默认左叉右勾，文字居左。',
                    style: TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 12.0),
                  Wrap(
                    spacing: 12.0,
                    runSpacing: 12.0,
                    children: [
                      FilledButton.icon(
                        onPressed: () => _showAdaptiveIOSSheet(context),
                        icon: const Icon(Icons.devices),
                        label: const Text('DSheets Adaptive Sheet'),
                      ),
                      FilledButton.tonalIcon(
                        onPressed: () => _showSnappingListSheet(context),
                        icon: const Icon(Icons.swap_vert),
                        label: const Text('Draggable Snapping List'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _showFixedFullscreenListSheet(context),
                        icon: const Icon(Icons.fullscreen),
                        label: const Text('Fixed Fullscreen Panel'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16.0),

            // 4. 依附式气泡浮层 (Anchored Popovers & PopupWindow)
            _buildCard(
              context,
              title: '4. 依附式气泡浮层 (Anchored Popovers & PopupWindow)',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '大屏上呈现在触发按钮正下方的随手气泡浮层（PopupWindow），支持多选滚轮与丰富表单，小屏自适应切换贴底面板：',
                    style: TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 12.0),
                  Wrap(
                    spacing: 12.0,
                    runSpacing: 12.0,
                    children: [
                      CompositedTransformTarget(
                        link: _alarmPopoverLink,
                        child: FilledButton.icon(
                          key: _alarmPopoverButtonKey,
                          onPressed: () => _showAlarmFormPopover(context),
                          icon: const Icon(Icons.alarm_add),
                          label: const Text('新建闹钟窗口 (Popup Alarm Form)'),
                        ),
                      ),
                      CompositedTransformTarget(
                        link: _colorPickerLink,
                        child: OutlinedButton.icon(
                          key: _colorPickerButtonKey,
                          onPressed: () => _showColorPickerPopover(context),
                          icon: const Icon(Icons.palette_outlined),
                          label: const Text('Pick Color (Popover)'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: OpenContainer(
        transitionDuration: const Duration(milliseconds: 500),
        openColor: Colors.transparent,
        openElevation: 0.0,
        closedElevation: 6.0,
        closedShape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16.0)),
        ),
        closedColor: theme.colorScheme.primaryContainer,
        openBuilder: (context, closedContainer) {
          return _SharedContainerAdaptiveSheetPage(
            onClose: closedContainer,
          );
        },
        closedBuilder: (context, openContainer) {
          return SizedBox(
            height: 56,
            width: 56,
            child: InkWell(
              onTap: openContainer,
              child: Icon(
                Icons.open_in_new,
                color: theme.colorScheme.onPrimaryContainer,
              ),
            ),
          );
        },
      ),
    );
  }
}

class PanelsCategoryScreenMaterial extends StatefulWidget {
  const PanelsCategoryScreenMaterial({super.key});

  @override
  State<PanelsCategoryScreenMaterial> createState() => _PanelsCategoryScreenMaterialState();
}

class _PanelsCategoryScreenMaterialState extends State<PanelsCategoryScreenMaterial> {
  final GlobalKey _colorPickerButtonKey = GlobalKey();
  final LayerLink _colorPickerLink = LayerLink();

  final GlobalKey _alarmPopoverButtonKey = GlobalKey();
  final LayerLink _alarmPopoverLink = LayerLink();

  bool _isDocked = true;
  String _selectedPreset = 'M3 Expressive Spring';
  Curve _selectedCurve = AppMotionTokens.scaleCurve;
  Duration _selectedDuration = AppMotionTokens.entranceDuration;

  // Advanced custom tuning parameters
  bool _useCustomCurve = false;
  double _customX1 = 0.2;
  double _customY1 = 0.0;
  double _customX2 = 0.0;
  double _customY2 = 1.0;
  int _customDurationMs = 400;

  Curve get _currentCurve => _useCustomCurve ? Cubic(_customX1, _customY1, _customX2, _customY2) : _selectedCurve;
  Duration get _currentDuration => _useCustomCurve ? Duration(milliseconds: _customDurationMs) : _selectedDuration;

  Widget _buildSliderRow({
    required String label,
    required double value,
    required double min,
    required double max,
    required ValueChanged<double> onChanged,
    int? divisions,
    String valueSuffix = '',
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontSize: 12)),
              Text(
                '${value.toStringAsFixed(valueSuffix == 'ms' ? 0 : 2)}$valueSuffix',
                style: const TextStyle(fontSize: 12, fontFamily: 'monospace', fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 2,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
            ),
            child: Slider(
              value: value,
              min: min,
              max: max,
              divisions: divisions,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }

  static const List<Map<String, dynamic>> _presets = [
    {
      'name': 'M3 Emphasized',
      'curve': Cubic(0.2, 0.0, 0.0, 1.0),
      'duration': Duration(milliseconds: 400),
    },
    {
      'name': 'M3 Decelerate',
      'curve': Cubic(0.0, 0.0, 0.2, 1.0),
      'duration': Duration(milliseconds: 300),
    },
    {
      'name': 'M3 Expressive Spring',
      'curve': Curves.easeOutBack,
      'duration': Duration(milliseconds: 400),
    },
    {
      'name': 'M3 Expressive Elastic',
      'curve': Curves.elasticOut,
      'duration': Duration(milliseconds: 650),
    },
    {
      'name': 'Fluid / Linear',
      'curve': Curves.linear,
      'duration': Duration(milliseconds: 300),
    },
  ];

  void _showColorPickerPopover(BuildContext context) {
    showDSheet(
      context: context,
      desktopLayout: DesktopLayout.anchoredPopover,
      anchorKey: _colorPickerButtonKey,
      layerLink: _colorPickerLink,
      popoverHeight: 240.0,
      detents: const [0.5],
      isDraggable: false,
      isDocked: _isDocked,
      entranceDuration: _currentDuration,
      scaleCurve: _currentCurve,
      slideCurve: _currentCurve,
      builder: (onClose) => ColorPickerContent(
        currentSeed: Theme.of(context).colorScheme.primary,
        onColorSelected: (_) {},
        onClose: onClose,
      ),
    );
  }

  void _showAlarmFormPopover(BuildContext context) {
    showDSheet(
      context: context,
      desktopLayout: DesktopLayout.anchoredPopover,
      anchorKey: _alarmPopoverButtonKey,
      layerLink: _alarmPopoverLink,
      popoverHeight: 460.0,
      detents: const [0.85],
      isDraggable: true,
      isDocked: _isDocked,
      entranceDuration: _currentDuration,
      scaleCurve: _currentCurve,
      slideCurve: _currentCurve,
      builder: (onClose) => AlarmFormContent(
        onCancel: onClose,
        onSave: (data) {
          onClose();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('闹钟已保存: ${data['time']} (${data['label']})'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
      ),
    );
  }

  void _showAdaptiveAlarmModal(BuildContext context) {
    showDSheet(
      context: context,
      desktopLayout: DesktopLayout.centeredDialog,
      detents: const [0.85, 1.0],
      isDraggable: true,
      isDocked: _isDocked,
      entranceDuration: _currentDuration,
      scaleCurve: _currentCurve,
      slideCurve: _currentCurve,
      builder: (onClose) => AlarmFormContent(
        onCancel: onClose,
        onSave: (data) {
          onClose();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('闹钟已保存: ${data['time']} (${data['label']})'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
      ),
    );
  }

  void _showAdaptiveIOSSheet(BuildContext context) {
    showDSheet(
      context: context,
      title: 'DSheets 自适应面板',
      desktopLayout: DesktopLayout.centeredDialog,
      detents: const [0.5, 0.88],
      isDraggable: true,
      isDocked: _isDocked,
      entranceDuration: _currentDuration,
      scaleCurve: _currentCurve,
      slideCurve: _currentCurve,
      builder: (onClose) => const Center(
        child: Text('支持大屏居中/小屏贴底的 DSheets 自适应面板 (封装底层)'),
      ),
    );
  }

  void _showSnappingListSheet(BuildContext context) {
    showDSheet(
      context: context,
      title: '三档可拖拽列表',
      desktopLayout: DesktopLayout.centeredDialog,
      detents: const [0.4, 0.7, 0.95],
      isDraggable: true,
      isDocked: _isDocked,
      entranceDuration: _currentDuration,
      scaleCurve: _currentCurve,
      slideCurve: _currentCurve,
      builder: (onClose) => Material(
        color: Colors.transparent,
        child: ListView.builder(
          itemCount: 20,
          itemBuilder: (ctx, idx) => ListTile(
            leading: CircleAvatar(child: Text('${idx + 1}')),
            title: Text('DSheets Option #${idx + 1}'),
            subtitle: const Text('支持 40%, 70%, 95% 三档可拖拽吸停高度'),
            onTap: onClose,
          ),
        ),
      ),
    );
  }

  void _showFixedFullscreenListSheet(BuildContext context) {
    showDSheet(
      context: context,
      desktopLayout: DesktopLayout.centeredDialog,
      detents: const [1.0],
      isDraggable: false,
      isDocked: _isDocked,
      entranceDuration: _currentDuration,
      scaleCurve: _currentCurve,
      slideCurve: _currentCurve,
      builder: (onClose) => Scaffold(
        appBar: AppBar(
          title: const Text('固定全屏面板 (Fixed Fullscreen)'),
          leading: IconButton(icon: const Icon(Icons.close), onPressed: onClose),
        ),
        body: ListView.builder(
          itemCount: 30,
          itemBuilder: (ctx, idx) => ListTile(
            title: Text('Fixed Item #${idx + 1}'),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('面板（Sheets）', style: theme.textTheme.headlineMedium),
            const SizedBox(height: 8.0),
            Text(
              'Sheets and panels slide up from the bottom or adapt into floating surfaces, modal overlays, and popover windows.',
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 24.0),

            // 1. 自适应面板动效与贴底配置
            _buildCard(
              context,
              title: '1. 自适应面板动效与贴底调试 (Adaptive Motion Config)',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Docked Bottom Sheet Mode (贴底模式 / isDocked)'),
                    subtitle: const Text('关闭时手机端展示为边距悬浮卡片，开启时无缝贴底。'),
                    value: _isDocked,
                    onChanged: (bool value) {
                      setState(() {
                        _isDocked = value;
                      });
                    },
                  ),
                  const Divider(height: 24.0),
                  const Text(
                    'Entrance Transition Preset (动效曲线与时间预设):',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8.0),
                  Wrap(
                    spacing: 8.0,
                    runSpacing: 8.0,
                    children: _presets.map((preset) {
                      final bool isSelected = !_useCustomCurve && _selectedPreset == preset['name'];
                      return ChoiceChip(
                        label: Text(preset['name'] as String),
                        selected: isSelected,
                        onSelected: (bool selected) {
                          if (selected) {
                            setState(() {
                              _useCustomCurve = false;
                              _selectedPreset = preset['name'] as String;
                              _selectedCurve = preset['curve'] as Curve;
                              _selectedDuration = preset['duration'] as Duration;
                            });
                          }
                        },
                      );
                    }).toList(),
                  ),
                  const Divider(height: 24.0),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('启用高级自定义动效参数 (Advanced Custom Tuning)'),
                    subtitle: const Text('开启后可手动配置 Cubic Bezier 贝塞尔曲线控制点和动画时长。'),
                    value: _useCustomCurve,
                    onChanged: (bool value) {
                      setState(() {
                        _useCustomCurve = value;
                      });
                    },
                  ),
                  if (_useCustomCurve) ...[
                    const SizedBox(height: 12.0),
                    Text(
                      'Cubic Bezier: Cubic(${_customX1.toStringAsFixed(2)}, ${_customY1.toStringAsFixed(2)}, ${_customX2.toStringAsFixed(2)}, ${_customY2.toStringAsFixed(2)})',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    _buildSliderRow(
                      label: '控制点 X1 (0.0 - 1.0)',
                      value: _customX1,
                      min: 0.0,
                      max: 1.0,
                      onChanged: (val) => setState(() => _customX1 = val),
                    ),
                    _buildSliderRow(
                      label: '控制点 Y1 (-1.5 - 2.5)',
                      value: _customY1,
                      min: -1.5,
                      max: 2.5,
                      onChanged: (val) => setState(() => _customY1 = val),
                    ),
                    _buildSliderRow(
                      label: '控制点 X2 (0.0 - 1.0)',
                      value: _customX2,
                      min: 0.0,
                      max: 1.0,
                      onChanged: (val) => setState(() => _customX2 = val),
                    ),
                    _buildSliderRow(
                      label: '控制点 Y2 (-1.5 - 2.5)',
                      value: _customY2,
                      min: -1.5,
                      max: 2.5,
                      onChanged: (val) => setState(() => _customY2 = val),
                    ),
                    _buildSliderRow(
                      label: '动画时长 (100ms - 2000ms)',
                      value: _customDurationMs.toDouble(),
                      min: 100.0,
                      max: 2000.0,
                      divisions: 19,
                      onChanged: (val) => setState(() => _customDurationMs = val.toInt()),
                      valueSuffix: 'ms',
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16.0),

            // 2. 底部抽屉 (Modal Bottom Sheets)
            _buildCard(
              context,
              title: '2. 底部抽屉与贴底面板 (Bottom Sheets)',
              child: Wrap(
                spacing: 12.0,
                runSpacing: 12.0,
                children: [
                  FilledButton.icon(
                    onPressed: () {
                      showModalBottomSheet<void>(
                        context: context,
                        builder: (context) => SizedBox(
                          height: 220,
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text('Modal Bottom Sheet Content', style: TextStyle(fontWeight: FontWeight.bold)),
                                const SizedBox(height: 16.0),
                                ElevatedButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('关闭 (Close)'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.vertical_align_top),
                    label: const Text('Show Modal Bottom Sheet'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16.0),

            // 3. DSheets 自适应多端面板 (DSheets)
            _buildCard(
              context,
              title: '3. DSheets 自适应多端面板 (DSheets)',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '小屏端上滑为底部 Panel，大屏端自适应为居中卡片。标题栏默认左叉右勾，文字居左。',
                    style: TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 12.0),
                  Wrap(
                    spacing: 12.0,
                    runSpacing: 12.0,
                    children: [
                      FilledButton.icon(
                        onPressed: () => _showAdaptiveIOSSheet(context),
                        icon: const Icon(Icons.devices),
                        label: const Text('DSheets Adaptive Sheet'),
                      ),
                      FilledButton.tonalIcon(
                        onPressed: () => _showSnappingListSheet(context),
                        icon: const Icon(Icons.swap_vert),
                        label: const Text('Draggable Snapping List'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _showFixedFullscreenListSheet(context),
                        icon: const Icon(Icons.fullscreen),
                        label: const Text('Fixed Fullscreen Panel'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16.0),

            // 4. 依附式气泡浮层 (Anchored Popovers & PopupWindow)
            _buildCard(
              context,
              title: '4. 依附式气泡浮层 (Anchored Popovers & PopupWindow)',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '大屏上呈现在触发按钮正下方的随手气泡浮层（PopupWindow），支持多选滚轮与丰富表单，小屏自适应切换贴底面板：',
                    style: TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 12.0),
                  Wrap(
                    spacing: 12.0,
                    runSpacing: 12.0,
                    children: [
                      CompositedTransformTarget(
                        link: _alarmPopoverLink,
                        child: FilledButton.icon(
                          key: _alarmPopoverButtonKey,
                          onPressed: () => _showAlarmFormPopover(context),
                          icon: const Icon(Icons.alarm_add),
                          label: const Text('新建闹钟窗口 (Popup Alarm Form)'),
                        ),
                      ),
                      CompositedTransformTarget(
                        link: _colorPickerLink,
                        child: OutlinedButton.icon(
                          key: _colorPickerButtonKey,
                          onPressed: () => _showColorPickerPopover(context),
                          icon: const Icon(Icons.palette_outlined),
                          label: const Text('Pick Color (Popover)'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: OpenContainer(
        transitionDuration: const Duration(milliseconds: 500),
        openColor: Colors.transparent,
        openElevation: 0.0,
        closedElevation: 6.0,
        closedShape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16.0)),
        ),
        closedColor: theme.colorScheme.primaryContainer,
        openBuilder: (context, closedContainer) {
          return _SharedContainerAdaptiveSheetPage(
            onClose: closedContainer,
          );
        },
        closedBuilder: (context, openContainer) {
          return SizedBox(
            height: 56,
            width: 56,
            child: InkWell(
              onTap: openContainer,
              child: Icon(
                Icons.open_in_new,
                color: theme.colorScheme.onPrimaryContainer,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SharedContainerAdaptiveSheetPage extends StatelessWidget {
  final VoidCallback onClose;

  const _SharedContainerAdaptiveSheetPage({required this.onClose});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    final bool isWide = size.width > 600;

    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.4),
      body: GestureDetector(
        onTap: onClose,
        behavior: HitTestBehavior.opaque,
        child: SafeArea(
          child: isWide
              ? Center(
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 450,
                      height: 500,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 24,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(28),
                        child: _buildSheetContent(context),
                      ),
                    ),
                  ),
                )
              : Align(
                  alignment: Alignment.bottomCenter,
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: double.infinity,
                      height: size.height * 0.6,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 16,
                            offset: const Offset(0, -4),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                        child: _buildSheetContent(context),
                      ),
                    ),
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildSheetContent(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Container(
          width: 40,
          height: 5,
          margin: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.outlineVariant,
            borderRadius: BorderRadius.circular(2.5),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: onClose,
                tooltip: '关闭',
              ),
              const SizedBox(width: 8.0),
              Expanded(
                child: Text(
                  '共享容器自适应面板 (DSheets)',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onSurface,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.check),
                onPressed: onClose,
                color: theme.colorScheme.primary,
                tooltip: '确定',
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              const Center(
                child: Text(
                  '这是一个通过 OpenContainer (共享容器变换) 展开的 DSheets。\n\n它支持在大屏设备上自动居中呈现卡片，而在小屏/手机端则作为底部抽屉无缝贴底。',
                  textAlign: TextAlign.center,
                  style: TextStyle(height: 1.5),
                ),
              ),
              const SizedBox(height: 24),
              ListTile(
                leading: const Icon(Icons.star_outline),
                title: const Text('卡片共享元素过渡'),
                subtitle: const Text('由 M3 容器变换动效原生驱动'),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.tablet_android),
                title: const Text('自适应多端布局'),
                subtitle: const Text('在不同屏幕尺寸下保持最佳视觉宽度'),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.close),
                title: const Text('点击背景或左上角关闭'),
                subtitle: const Text('即可回缩为底部的 FAB'),
                onTap: onClose,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// 9. 小标题 (Subtitles / Section Headers)
class SubtitlesCategoryScreen extends StatelessWidget {
  const SubtitlesCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                SubtitlesCategoryScreenNewOS(),
                SubtitlesCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SubtitlesCategoryScreenNewOS extends StatelessWidget {
  const SubtitlesCategoryScreenNewOS({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('小标题 (Subtitles & Headers)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Typography subheaders organize content hierarchies into scannable sections.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'M3 Typescale Subtitles & Headings',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Display Small', style: theme.textTheme.displaySmall),
                const SizedBox(height: 12.0),
                Text('Headline Large', style: theme.textTheme.headlineLarge),
                const SizedBox(height: 12.0),
                Text('Headline Medium', style: theme.textTheme.headlineMedium),
                const SizedBox(height: 12.0),
                Text('Headline Small', style: theme.textTheme.headlineSmall),
                const SizedBox(height: 12.0),
                Text('Title Large', style: theme.textTheme.titleLarge),
                const SizedBox(height: 12.0),
                Text('Title Medium', style: theme.textTheme.titleMedium),
                const SizedBox(height: 12.0),
                Text('Title Small', style: theme.textTheme.titleSmall),
                const SizedBox(height: 12.0),
                Text('Label Large (Emphasized Subheader)', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold, color: theme.colorScheme.primary)),
              ],
            ),
          ),
          const SizedBox(height: 16.0),
          _buildCard(
            context,
            title: 'Section Headers with Icons & Dividers',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.category, color: theme.colorScheme.primary),
                    const SizedBox(width: 12.0),
                    Text('Section Header 1: Essential Components', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
                const Divider(height: 24.0),
                const Text('Content block under section 1...'),
                const SizedBox(height: 24.0),
                Row(
                  children: [
                    Icon(Icons.settings, color: theme.colorScheme.secondary),
                    const SizedBox(width: 12.0),
                    Text('Section Header 2: System Preferences', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
                const Divider(height: 24.0),
                const Text('Content block under section 2...'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SubtitlesCategoryScreenMaterial extends StatelessWidget {
  const SubtitlesCategoryScreenMaterial({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('小标题 (Subtitles & Headers)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Typography subheaders organize content hierarchies into scannable sections.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'M3 Typescale Subtitles & Headings',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Display Small', style: theme.textTheme.displaySmall),
                const SizedBox(height: 12.0),
                Text('Headline Large', style: theme.textTheme.headlineLarge),
                const SizedBox(height: 12.0),
                Text('Headline Medium', style: theme.textTheme.headlineMedium),
                const SizedBox(height: 12.0),
                Text('Headline Small', style: theme.textTheme.headlineSmall),
                const SizedBox(height: 12.0),
                Text('Title Large', style: theme.textTheme.titleLarge),
                const SizedBox(height: 12.0),
                Text('Title Medium', style: theme.textTheme.titleMedium),
                const SizedBox(height: 12.0),
                Text('Title Small', style: theme.textTheme.titleSmall),
                const SizedBox(height: 12.0),
                Text('Label Large (Emphasized Subheader)', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold, color: theme.colorScheme.primary)),
              ],
            ),
          ),
          const SizedBox(height: 16.0),
          _buildCard(
            context,
            title: 'Section Headers with Icons & Dividers',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.category, color: theme.colorScheme.primary),
                    const SizedBox(width: 12.0),
                    Text('Section Header 1: Essential Components', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
                const Divider(height: 24.0),
                const Text('Content block under section 1...'),
                const SizedBox(height: 24.0),
                Row(
                  children: [
                    Icon(Icons.settings, color: theme.colorScheme.secondary),
                    const SizedBox(width: 12.0),
                    Text('Section Header 2: System Preferences', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
                const Divider(height: 24.0),
                const Text('Content block under section 2...'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 11. 选择器 (Picker)
class TimePickersCategoryScreen extends StatelessWidget {
  const TimePickersCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PickersCategoryScreen();
  }
}

// 12. 编辑模式 (Edit Mode)
class EditModeCategoryScreen extends StatelessWidget {
  const EditModeCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                EditModeCategoryScreenNewOS(),
                EditModeCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class EditModeCategoryScreenNewOS extends StatefulWidget {
  const EditModeCategoryScreenNewOS({super.key});

  @override
  State<EditModeCategoryScreenNewOS> createState() => _EditModeCategoryScreenNewOSState();
}

class _EditModeCategoryScreenNewOSState extends State<EditModeCategoryScreenNewOS> {
  bool _isEditing = false;
  final Set<int> _selectedIndices = {};

  final List<String> _items = [
    'Document_2026_Report.pdf',
    'Figma_Component_Design_V2.fig',
    'Material3_Theme_Palette.json',
    'Flutter_App_Release.apk',
    'Project_Specification_Draft.docx',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('编辑模式 (Edit Mode)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Batch selection and contextual action bar (CAB) toolbar mode.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Contextual Batch Action Bar (CAB 批量编辑模式)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(_isEditing ? 'Selected (${_selectedIndices.length})' : 'File Manager'),
                    const Spacer(),
                    IconButton(
                      icon: Icon(_isEditing ? Icons.close : Icons.edit),
                      onPressed: () {
                        setState(() {
                          _isEditing = !_isEditing;
                          if (!_isEditing) _selectedIndices.clear();
                        });
                      },
                      tooltip: _isEditing ? 'Exit Edit Mode' : 'Enter Edit Mode',
                    ),
                    if (_isEditing) ...[
                      IconButton(
                        icon: const Icon(Icons.select_all),
                        onPressed: () {
                          setState(() {
                            if (_selectedIndices.length == _items.length) {
                              _selectedIndices.clear();
                            } else {
                              _selectedIndices.addAll(List.generate(_items.length, (i) => i));
                            }
                          });
                        },
                        tooltip: 'Select All',
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: _selectedIndices.isEmpty
                            ? null
                            : () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Deleted ${_selectedIndices.length} items.')),
                                );
                              },
                        tooltip: 'Delete Selected',
                      ),
                    ],
                  ],
                ),
                const Divider(height: 24.0),
                ...List.generate(_items.length, (index) {
                  final item = _items[index];
                  final isSelected = _selectedIndices.contains(index);
                  return ListTile(
                    leading: _isEditing
                        ? Checkbox(
                            value: isSelected,
                            onChanged: (val) {
                              setState(() {
                                if (val == true) {
                                  _selectedIndices.add(index);
                                } else {
                                  _selectedIndices.remove(index);
                                }
                              });
                            },
                          )
                        : const Icon(Icons.insert_drive_file),
                    title: Text(item),
                    subtitle: const Text('Tap to select in edit mode'),
                    onTap: _isEditing
                        ? () {
                            setState(() {
                              if (isSelected) {
                                _selectedIndices.remove(index);
                              } else {
                                _selectedIndices.add(index);
                              }
                            });
                          }
                        : null,
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class EditModeCategoryScreenMaterial extends StatefulWidget {
  const EditModeCategoryScreenMaterial({super.key});

  @override
  State<EditModeCategoryScreenMaterial> createState() => _EditModeCategoryScreenMaterialState();
}

class _EditModeCategoryScreenMaterialState extends State<EditModeCategoryScreenMaterial> {
  bool _isEditing = false;
  final Set<int> _selectedIndices = {};

  final List<String> _items = [
    'Document_2026_Report.pdf',
    'Figma_Component_Design_V2.fig',
    'Material3_Theme_Palette.json',
    'Flutter_App_Release.apk',
    'Project_Specification_Draft.docx',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('编辑模式 (Edit Mode)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Batch selection and contextual action bar (CAB) toolbar mode.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Contextual Batch Action Bar (CAB 批量编辑模式)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(_isEditing ? 'Selected (${_selectedIndices.length})' : 'File Manager'),
                    const Spacer(),
                    IconButton(
                      icon: Icon(_isEditing ? Icons.close : Icons.edit),
                      onPressed: () {
                        setState(() {
                          _isEditing = !_isEditing;
                          if (!_isEditing) _selectedIndices.clear();
                        });
                      },
                      tooltip: _isEditing ? 'Exit Edit Mode' : 'Enter Edit Mode',
                    ),
                    if (_isEditing) ...[
                      IconButton(
                        icon: const Icon(Icons.select_all),
                        onPressed: () {
                          setState(() {
                            if (_selectedIndices.length == _items.length) {
                              _selectedIndices.clear();
                            } else {
                              _selectedIndices.addAll(List.generate(_items.length, (i) => i));
                            }
                          });
                        },
                        tooltip: 'Select All',
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: _selectedIndices.isEmpty
                            ? null
                            : () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Deleted ${_selectedIndices.length} items.')),
                                );
                              },
                        tooltip: 'Delete Selected',
                      ),
                    ],
                  ],
                ),
                const Divider(height: 24.0),
                ...List.generate(_items.length, (index) {
                  final item = _items[index];
                  final isSelected = _selectedIndices.contains(index);
                  return ListTile(
                    leading: _isEditing
                        ? Checkbox(
                            value: isSelected,
                            onChanged: (val) {
                              setState(() {
                                if (val == true) {
                                  _selectedIndices.add(index);
                                } else {
                                  _selectedIndices.remove(index);
                                }
                              });
                            },
                          )
                        : const Icon(Icons.insert_drive_file),
                    title: Text(item),
                    subtitle: const Text('Tap to select in edit mode'),
                    onTap: _isEditing
                        ? () {
                            setState(() {
                              if (isSelected) {
                                _selectedIndices.remove(index);
                              } else {
                                _selectedIndices.add(index);
                              }
                            });
                          }
                        : null,
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 13. 空状态 (Empty State)
class EmptyStateCategoryScreen extends StatelessWidget {
  const EmptyStateCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                EmptyStateCategoryScreenNewOS(),
                EmptyStateCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class EmptyStateCategoryScreenNewOS extends StatelessWidget {
  const EmptyStateCategoryScreenNewOS({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('空状态 (Empty State)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Empty states inform users when content is missing and guide them on next steps.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'M3 Standard Empty State Layout',
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 24.0),
              width: double.infinity,
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer.withValues(alpha: 0.5),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.inbox_outlined, size: 40, color: theme.colorScheme.primary),
                  ),
                  const SizedBox(height: 20.0),
                  Text('No Messages Yet (暂无内容)', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8.0),
                  Text(
                    'Your inbox is completely empty. When you receive new messages or updates, they will appear here.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 24.0),
                  FilledButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Refresh requested!')),
                      );
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Refresh Inbox'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class EmptyStateCategoryScreenMaterial extends StatelessWidget {
  const EmptyStateCategoryScreenMaterial({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('空状态 (Empty State)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Empty states inform users when content is missing and guide them on next steps.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'M3 Standard Empty State Layout',
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 24.0),
              width: double.infinity,
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer.withValues(alpha: 0.5),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.inbox_outlined, size: 40, color: theme.colorScheme.primary),
                  ),
                  const SizedBox(height: 20.0),
                  Text('No Messages Yet (暂无内容)', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8.0),
                  Text(
                    'Your inbox is completely empty. When you receive new messages or updates, they will appear here.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 24.0),
                  FilledButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Refresh requested!')),
                      );
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Refresh Inbox'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 14. 滑动条 (Sliders)
class SlidersCategoryScreen extends StatelessWidget {
  const SlidersCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                SlidersCategoryScreenNewOS(),
                SlidersCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SlidersCategoryScreenNewOS extends StatefulWidget {
  const SlidersCategoryScreenNewOS({super.key});

  @override
  State<SlidersCategoryScreenNewOS> createState() => _SlidersCategoryScreenNewOSState();
}

class _SlidersCategoryScreenNewOSState extends State<SlidersCategoryScreenNewOS> {
  double _sliderVal1 = 30.0;
  double _sliderVal2 = 2.0;
  RangeValues _rangeSliderVal = const RangeValues(20.0, 80.0);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('滑动条 (Sliders)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Sliders allow users to make selections from a range of values.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Sliders (Continuous, Discrete, RangeSlider)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Continuous Slider: ${_sliderVal1.round()}'),
                Slider(
                  value: _sliderVal1,
                  min: 0.0,
                  max: 100.0,
                  onChanged: (val) => setState(() => _sliderVal1 = val),
                ),
                const SizedBox(height: 16.0),
                Text('Discrete Slider (5 Divisions): ${_sliderVal2.round()}'),
                Slider(
                  value: _sliderVal2,
                  min: 0.0,
                  max: 5.0,
                  divisions: 5,
                  label: _sliderVal2.round().toString(),
                  onChanged: (val) => setState(() => _sliderVal2 = val),
                ),
                const SizedBox(height: 16.0),
                Text('Range Slider: ${_rangeSliderVal.start.round()} - ${_rangeSliderVal.end.round()}'),
                RangeSlider(
                  values: _rangeSliderVal,
                  min: 0.0,
                  max: 100.0,
                  divisions: 10,
                  labels: RangeLabels(_rangeSliderVal.start.round().toString(), _rangeSliderVal.end.round().toString()),
                  onChanged: (values) => setState(() => _rangeSliderVal = values),
                ),
                const SizedBox(height: 16.0),
                Text('Disabled Slider:', style: TextStyle(color: theme.disabledColor)),
                const Slider(value: 40.0, min: 0.0, max: 100.0, onChanged: null),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SlidersCategoryScreenMaterial extends StatefulWidget {
  const SlidersCategoryScreenMaterial({super.key});

  @override
  State<SlidersCategoryScreenMaterial> createState() => _SlidersCategoryScreenMaterialState();
}

class _SlidersCategoryScreenMaterialState extends State<SlidersCategoryScreenMaterial> {
  double _sliderVal1 = 30.0;
  double _sliderVal2 = 2.0;
  RangeValues _rangeSliderVal = const RangeValues(20.0, 80.0);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('滑动条 (Sliders)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Sliders allow users to make selections from a range of values.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Sliders (Continuous, Discrete, RangeSlider)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Continuous Slider: ${_sliderVal1.round()}'),
                Slider(
                  value: _sliderVal1,
                  min: 0.0,
                  max: 100.0,
                  onChanged: (val) => setState(() => _sliderVal1 = val),
                ),
                const SizedBox(height: 16.0),
                Text('Discrete Slider (5 Divisions): ${_sliderVal2.round()}'),
                Slider(
                  value: _sliderVal2,
                  min: 0.0,
                  max: 5.0,
                  divisions: 5,
                  label: _sliderVal2.round().toString(),
                  onChanged: (val) => setState(() => _sliderVal2 = val),
                ),
                const SizedBox(height: 16.0),
                Text('Range Slider: ${_rangeSliderVal.start.round()} - ${_rangeSliderVal.end.round()}'),
                RangeSlider(
                  values: _rangeSliderVal,
                  min: 0.0,
                  max: 100.0,
                  divisions: 10,
                  labels: RangeLabels(_rangeSliderVal.start.round().toString(), _rangeSliderVal.end.round().toString()),
                  onChanged: (values) => setState(() => _rangeSliderVal = values),
                ),
                const SizedBox(height: 16.0),
                Text('Disabled Slider:', style: TextStyle(color: theme.disabledColor)),
                const Slider(value: 40.0, min: 0.0, max: 100.0, onChanged: null),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 15. 工具栏 (Toolbars)
class ToolbarsCategoryScreen extends StatelessWidget {
  const ToolbarsCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                ToolbarsCategoryScreenNewOS(),
                ToolbarsCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ToolbarsCategoryScreenNewOS extends StatelessWidget {
  const ToolbarsCategoryScreenNewOS({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('工具栏 (Toolbars)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Bottom App Bars and Toolbars host action icons, menus, and docked FABs.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'BottomAppBar (With Docked FAB Notch)',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16.0),
              child: BottomAppBar(
                shape: const CircularNotchedRectangle(),
                child: Row(
                  children: [
                    IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
                    IconButton(icon: const Icon(Icons.search), onPressed: () {}),
                    IconButton(icon: const Icon(Icons.favorite), onPressed: () {}),
                    const Spacer(),
                    FloatingActionButton.small(
                      elevation: 0,
                      onPressed: () {},
                      child: const Icon(Icons.add),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ToolbarsCategoryScreenMaterial extends StatelessWidget {
  const ToolbarsCategoryScreenMaterial({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('工具栏 (Toolbars)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Bottom App Bars and Toolbars host action icons, menus, and docked FABs.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'BottomAppBar (With Docked FAB Notch)',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16.0),
              child: BottomAppBar(
                shape: const CircularNotchedRectangle(),
                child: Row(
                  children: [
                    IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
                    IconButton(icon: const Icon(Icons.search), onPressed: () {}),
                    IconButton(icon: const Icon(Icons.favorite), onPressed: () {}),
                    const Spacer(),
                    FloatingActionButton.small(
                      elevation: 0,
                      onPressed: () {},
                      child: const Icon(Icons.add),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16.0),

          // M3 Expressive Floating Toolbar
          _buildCard(
            context,
            title: 'M3 Expressive Floating Toolbar',
            child: M3EFloatingToolbarDemo(),
          ),
        ],
      ),
    );
  }
}

// 16. 页签 (Tabs)
class TabsCategoryScreen extends StatelessWidget {
  const TabsCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                TabsCategoryScreenNewOS(),
                TabsCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TabsCategoryScreenNewOS extends StatefulWidget {
  const TabsCategoryScreenNewOS({super.key});

  @override
  State<TabsCategoryScreenNewOS> createState() => _TabsCategoryScreenNewOSState();
}

class _TabsCategoryScreenNewOSState extends State<TabsCategoryScreenNewOS> with TickerProviderStateMixin {
  late TabController _tabController;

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

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('页签 (Tabs)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Tabs organize content across different screens and data views.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'M3 TabBar & TabBarView',
            child: Column(
              children: [
                TabBar(
                  controller: _tabController,
                  tabs: const [
                    Tab(icon: Icon(Icons.cloud_outlined), text: 'Cloud'),
                    Tab(icon: Icon(Icons.beach_access_sharp), text: 'Beach'),
                    Tab(icon: Icon(Icons.brightness_5_sharp), text: 'Sunny'),
                  ],
                ),
                SizedBox(
                  height: 120,
                  child: TabBarView(
                    controller: _tabController,
                    children: const [
                      Center(child: Text('Cloud tab content')),
                      Center(child: Text('Beach tab content')),
                      Center(child: Text('Sunny tab content')),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TabsCategoryScreenMaterial extends StatefulWidget {
  const TabsCategoryScreenMaterial({super.key});

  @override
  State<TabsCategoryScreenMaterial> createState() => _TabsCategoryScreenMaterialState();
}

class _TabsCategoryScreenMaterialState extends State<TabsCategoryScreenMaterial> with TickerProviderStateMixin {
  late TabController _tabController;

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

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('页签 (Tabs)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Tabs organize content across different screens and data views.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'M3 TabBar & TabBarView',
            child: Column(
              children: [
                TabBar(
                  controller: _tabController,
                  tabs: const [
                    Tab(icon: Icon(Icons.cloud_outlined), text: 'Cloud'),
                    Tab(icon: Icon(Icons.beach_access_sharp), text: 'Beach'),
                    Tab(icon: Icon(Icons.brightness_5_sharp), text: 'Sunny'),
                  ],
                ),
                SizedBox(
                  height: 120,
                  child: TabBarView(
                    controller: _tabController,
                    children: const [
                      Center(child: Text('Cloud tab content')),
                      Center(child: Text('Beach tab content')),
                      Center(child: Text('Sunny tab content')),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 17. Snackbars (Snackbars & Banners)
class SnackbarsCategoryScreen extends StatelessWidget {
  const SnackbarsCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                SnackbarsCategoryScreenNewOS(),
                SnackbarsCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SnackbarsCategoryScreenNewOS extends StatelessWidget {
  const SnackbarsCategoryScreenNewOS({super.key});

  Future<void> _showNativeToast() async {
    try {
      await const MethodChannel('com.example.m3_demo_app/system_settings').invokeMethod('showToast', {
        'message': '这是安卓原生 Toast（在 Android 12+ 会包含应用图标和应用名）',
        'isLong': true,
      });
    } catch (e) {
      debugPrint('Native Toast error: $e');
    }
  }

  Future<void> _showNativeSnackbar() async {
    try {
      await const MethodChannel('com.example.m3_demo_app/system_settings').invokeMethod('showNativeSnackbar', {
        'message': '这是安卓原生 Snackbar 消息',
      });
    } catch (e) {
      debugPrint('Native Snackbar error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Snackbars', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Snackbars provide brief feedback messages at the bottom of the screen.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Flutter Standard Snackbars',
            child: Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              children: [
                FilledButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('This is a Material 3 Snackbar!'),
                        behavior: SnackBarBehavior.floating,
                        action: SnackBarAction(label: 'UNDO', onPressed: () {}),
                      ),
                    );
                  },
                  child: const Text('Show Floating Snackbar'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),
          _buildCard(
            context,
            title: 'Android Native Interactions',
            child: Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              children: [
                FilledButton.icon(
                  onPressed: _showNativeToast,
                  icon: const Icon(Icons.speaker_notes),
                  label: const Text('原生 Toast (带图标头部)'),
                  style: FilledButton.styleFrom(
                    backgroundColor: theme.colorScheme.secondary,
                    foregroundColor: theme.colorScheme.onSecondary,
                  ),
                ),
                FilledButton.icon(
                  onPressed: _showNativeSnackbar,
                  icon: const Icon(Icons.view_headline),
                  label: const Text('原生 Snackbar'),
                  style: FilledButton.styleFrom(
                    backgroundColor: theme.colorScheme.tertiary,
                    foregroundColor: theme.colorScheme.onTertiary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SnackbarsCategoryScreenMaterial extends StatelessWidget {
  const SnackbarsCategoryScreenMaterial({super.key});

  Future<void> _showNativeToast() async {
    try {
      await const MethodChannel('com.example.m3_demo_app/system_settings').invokeMethod('showToast', {
        'message': '这是安卓原生 Toast（在 Android 12+ 会包含应用图标和应用名）',
        'isLong': true,
      });
    } catch (e) {
      debugPrint('Native Toast error: $e');
    }
  }

  Future<void> _showNativeSnackbar() async {
    try {
      await const MethodChannel('com.example.m3_demo_app/system_settings').invokeMethod('showNativeSnackbar', {
        'message': '这是安卓原生 Snackbar 消息',
      });
    } catch (e) {
      debugPrint('Native Snackbar error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Snackbars', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Snackbars provide brief feedback messages at the bottom of the screen.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Flutter Standard Snackbars',
            child: Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              children: [
                FilledButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('This is a Material 3 Snackbar!'),
                        behavior: SnackBarBehavior.floating,
                        action: SnackBarAction(label: 'UNDO', onPressed: () {}),
                      ),
                    );
                  },
                  child: const Text('Show Floating Snackbar'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),
          _buildCard(
            context,
            title: 'Android Native Interactions',
            child: Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              children: [
                FilledButton.icon(
                  onPressed: _showNativeToast,
                  icon: const Icon(Icons.speaker_notes),
                  label: const Text('原生 Toast (带图标头部)'),
                  style: FilledButton.styleFrom(
                    backgroundColor: theme.colorScheme.secondary,
                    foregroundColor: theme.colorScheme.onSecondary,
                  ),
                ),
                FilledButton.icon(
                  onPressed: _showNativeSnackbar,
                  icon: const Icon(Icons.view_headline),
                  label: const Text('原生 Snackbar'),
                  style: FilledButton.styleFrom(
                    backgroundColor: theme.colorScheme.tertiary,
                    foregroundColor: theme.colorScheme.onTertiary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 18. 滚动条 (Scrollbars)
class ScrollbarsCategoryScreen extends StatelessWidget {
  const ScrollbarsCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                ScrollbarsCategoryScreenNewOS(),
                ScrollbarsCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScrollbarsCategoryScreenNewOS extends StatefulWidget {
  const ScrollbarsCategoryScreenNewOS({super.key});

  @override
  State<ScrollbarsCategoryScreenNewOS> createState() => _ScrollbarsCategoryScreenNewOSState();
}

class _ScrollbarsCategoryScreenNewOSState extends State<ScrollbarsCategoryScreenNewOS> {
  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('滚动条 (Scrollbars)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Scrollbars indicate scroll progress and allow touch/drag scrolling.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Explicit Styled Scrollbar',
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: theme.colorScheme.outlineVariant),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Scrollbar(
                controller: _controller,
                thumbVisibility: true,
                thickness: 8.0,
                radius: const Radius.circular(4.0),
                child: ListView.builder(
                  controller: _controller,
                  itemCount: 20,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text('Scrollable Content Item #${index + 1}'),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ScrollbarsCategoryScreenMaterial extends StatefulWidget {
  const ScrollbarsCategoryScreenMaterial({super.key});

  @override
  State<ScrollbarsCategoryScreenMaterial> createState() => _ScrollbarsCategoryScreenMaterialState();
}

class _ScrollbarsCategoryScreenMaterialState extends State<ScrollbarsCategoryScreenMaterial> {
  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('滚动条 (Scrollbars)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Scrollbars indicate scroll progress and allow touch/drag scrolling.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Explicit Styled Scrollbar',
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: theme.colorScheme.outlineVariant),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Scrollbar(
                controller: _controller,
                thumbVisibility: true,
                thickness: 8.0,
                radius: const Radius.circular(4.0),
                child: ListView.builder(
                  controller: _controller,
                  itemCount: 20,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text('Scrollable Content Item #${index + 1}'),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 19. 进度指示 (Progress Indicators)
class ProgressCategoryScreen extends StatelessWidget {
  const ProgressCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                ProgressCategoryScreenNewOS(),
                ProgressCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProgressCategoryScreenNewOS extends StatelessWidget {
  const ProgressCategoryScreenNewOS({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('进度指示 (Progress Indicators)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Progress indicators express an unspecified wait time or display the length of a process.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Circular & Linear Progress Indicators',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Circular Progress (Indeterminate & Determinate):'),
                const SizedBox(height: 16.0),
                Row(
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(width: 24.0),
                    const CircularProgressIndicator(value: 0.7, strokeWidth: 6.0),
                    const SizedBox(width: 12.0),
                    Text('70%', style: theme.textTheme.labelLarge),
                  ],
                ),
                const SizedBox(height: 24.0),
                const Text('Linear Progress (Indeterminate & Determinate):'),
                const SizedBox(height: 16.0),
                const LinearProgressIndicator(),
                const SizedBox(height: 16.0),
                LinearProgressIndicator(
                  value: 0.4,
                  minHeight: 8.0,
                  borderRadius: BorderRadius.circular(4.0),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProgressCategoryScreenMaterial extends StatelessWidget {
  const ProgressCategoryScreenMaterial({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('进度指示 (Progress Indicators)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Progress indicators express an unspecified wait time or display the length of a process.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Circular & Linear Progress Indicators',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Circular Progress (Indeterminate & Determinate):'),
                const SizedBox(height: 16.0),
                Row(
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(width: 24.0),
                    const CircularProgressIndicator(value: 0.7, strokeWidth: 6.0),
                    const SizedBox(width: 12.0),
                    Text('70%', style: theme.textTheme.labelLarge),
                  ],
                ),
                const SizedBox(height: 24.0),
                const Text('Linear Progress (Indeterminate & Determinate):'),
                const SizedBox(height: 16.0),
                const LinearProgressIndicator(),
                const SizedBox(height: 16.0),
                LinearProgressIndicator(
                  value: 0.4,
                  minHeight: 8.0,
                  borderRadius: BorderRadius.circular(4.0),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 20. 分割线 (Dividers)
class DividersCategoryScreen extends StatelessWidget {
  const DividersCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                DividersCategoryScreenNewOS(),
                DividersCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DividersCategoryScreenNewOS extends StatelessWidget {
  const DividersCategoryScreenNewOS({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('分割线 (Dividers)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Dividers separate content into clear groups.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Horizontal & Vertical Dividers',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Full-width Horizontal Divider:'),
                const Divider(height: 24.0),
                const Text('Inset Horizontal Divider (Indent 32dp):'),
                const Divider(height: 24.0, indent: 32.0, endIndent: 32.0),
                const Text('Thick Styled Divider:'),
                Divider(height: 24.0, thickness: 3.0, color: theme.colorScheme.primary),
                const SizedBox(height: 16.0),
                const Text('Vertical Divider in Row:'),
                const SizedBox(height: 8.0),
                SizedBox(
                  height: 40,
                  child: Row(
                    children: [
                      const Text('Left Item'),
                      const VerticalDivider(width: 32.0, thickness: 1.5),
                      const Text('Middle Item'),
                      const VerticalDivider(width: 32.0, thickness: 1.5),
                      const Text('Right Item'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DividersCategoryScreenMaterial extends StatelessWidget {
  const DividersCategoryScreenMaterial({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('分割线 (Dividers)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Dividers separate content into clear groups.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Horizontal & Vertical Dividers',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Full-width Horizontal Divider:'),
                const Divider(height: 24.0),
                const Text('Inset Horizontal Divider (Indent 32dp):'),
                const Divider(height: 24.0, indent: 32.0, endIndent: 32.0),
                const Text('Thick Styled Divider:'),
                Divider(height: 24.0, thickness: 3.0, color: theme.colorScheme.primary),
                const SizedBox(height: 16.0),
                const Text('Vertical Divider in Row:'),
                const SizedBox(height: 8.0),
                SizedBox(
                  height: 40,
                  child: Row(
                    children: [
                      const Text('Left Item'),
                      const VerticalDivider(width: 32.0, thickness: 1.5),
                      const Text('Middle Item'),
                      const VerticalDivider(width: 32.0, thickness: 1.5),
                      const Text('Right Item'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 21. 角标 (Badges)
class BadgesCategoryScreen extends StatelessWidget {
  const BadgesCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                BadgesCategoryScreenNewOS(),
                BadgesCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BadgesCategoryScreenNewOS extends StatelessWidget {
  const BadgesCategoryScreenNewOS({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('角标 (Badges)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Badges display dynamic notifications, counts, or status dots.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Small, Count, and Overflow Badges',
            child: Wrap(
              spacing: 24.0,
              runSpacing: 16.0,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Small Badge: '),
                    Badge(
                      child: IconButton(
                        icon: const Icon(Icons.notifications),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Count Badge (15): '),
                    Badge(
                      label: const Text('15'),
                      child: IconButton(
                        icon: const Icon(Icons.mail),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Overflow Badge (99+): '),
                    Badge(
                      label: const Text('99+'),
                      child: IconButton(
                        icon: const Icon(Icons.chat_bubble),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BadgesCategoryScreenMaterial extends StatelessWidget {
  const BadgesCategoryScreenMaterial({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('角标 (Badges)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Badges display dynamic notifications, counts, or status dots.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Small, Count, and Overflow Badges',
            child: Wrap(
              spacing: 24.0,
              runSpacing: 16.0,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Small Badge: '),
                    Badge(
                      child: IconButton(
                        icon: const Icon(Icons.notifications),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Count Badge (15): '),
                    Badge(
                      label: const Text('15'),
                      child: IconButton(
                        icon: const Icon(Icons.mail),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Overflow Badge (99+): '),
                    Badge(
                      label: const Text('99+'),
                      child: IconButton(
                        icon: const Icon(Icons.chat_bubble),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 22. 索引条 (Index Bar)
class IndexBarCategoryScreen extends StatelessWidget {
  const IndexBarCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                IndexBarCategoryScreenNewOS(),
                IndexBarCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class IndexBarCategoryScreenNewOS extends StatefulWidget {
  const IndexBarCategoryScreenNewOS({super.key});

  @override
  State<IndexBarCategoryScreenNewOS> createState() => _IndexBarCategoryScreenNewOSState();
}

class _IndexBarCategoryScreenNewOSState extends State<IndexBarCategoryScreenNewOS> {
  final List<String> _alphabets = List.generate(26, (index) => String.fromCharCode(65 + index));
  final ScrollController _contactsScrollController = ScrollController();
  String _selectedLetter = 'A';
  final Map<String, int> _alphabetIndices = {
    'A': 0, 'B': 2, 'C': 4, 'D': 6, 'E': 8, 'F': 10, 'G': 12, 'H': 14,
    'I': 16, 'J': 18, 'K': 20, 'L': 22, 'M': 24, 'N': 26, 'O': 28, 'P': 30,
    'Q': 32, 'R': 34, 'S': 36, 'T': 38, 'U': 40, 'V': 42, 'W': 44, 'X': 46,
    'Y': 48, 'Z': 50
  };

  void _scrollToLetter(String letter) {
    setState(() => _selectedLetter = letter);
    final targetIndex = _alphabetIndices[letter] ?? 0;
    final double offset = targetIndex * 56.0;
    if (_contactsScrollController.hasClients) {
      _contactsScrollController.animateTo(
        offset.clamp(0.0, _contactsScrollController.position.maxScrollExtent),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _contactsScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('索引条 (Index Bar)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Alphabetical index side strip bar for quick list jumping.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Index Bar (A-Z Fast Jump)',
            child: Container(
              height: 250,
              decoration: BoxDecoration(
                border: Border.all(color: theme.colorScheme.outlineVariant),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: ListView.builder(
                      controller: _contactsScrollController,
                      itemCount: 52,
                      itemBuilder: (context, index) {
                        final letter = String.fromCharCode(65 + (index ~/ 2));
                        final isFirstOfLetter = index % 2 == 0;
                        return Container(
                          height: 56.0,
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: theme.colorScheme.secondaryContainer,
                                child: Text(letter),
                              ),
                              const SizedBox(width: 12.0),
                              Text(isFirstOfLetter ? 'Contact Person ${letter}1' : 'Contact Person ${letter}2', style: const TextStyle(fontWeight: FontWeight.w500)),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Container(
                    width: 28,
                    color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
                    child: SingleChildScrollView(
                      child: Column(
                        children: _alphabets.map((letter) {
                          final isSelected = _selectedLetter == letter;
                          return GestureDetector(
                            onTap: () => _scrollToLetter(letter),
                            child: Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                color: isSelected ? theme.colorScheme.primary : Colors.transparent,
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                letter,
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: isSelected ? theme.colorScheme.onPrimary : theme.colorScheme.onSurface,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class IndexBarCategoryScreenMaterial extends StatefulWidget {
  const IndexBarCategoryScreenMaterial({super.key});

  @override
  State<IndexBarCategoryScreenMaterial> createState() => _IndexBarCategoryScreenMaterialState();
}

class _IndexBarCategoryScreenMaterialState extends State<IndexBarCategoryScreenMaterial> {
  final List<String> _alphabets = List.generate(26, (index) => String.fromCharCode(65 + index));
  final ScrollController _contactsScrollController = ScrollController();
  String _selectedLetter = 'A';
  final Map<String, int> _alphabetIndices = {
    'A': 0, 'B': 2, 'C': 4, 'D': 6, 'E': 8, 'F': 10, 'G': 12, 'H': 14,
    'I': 16, 'J': 18, 'K': 20, 'L': 22, 'M': 24, 'N': 26, 'O': 28, 'P': 30,
    'Q': 32, 'R': 34, 'S': 36, 'T': 38, 'U': 40, 'V': 42, 'W': 44, 'X': 46,
    'Y': 48, 'Z': 50
  };

  void _scrollToLetter(String letter) {
    setState(() => _selectedLetter = letter);
    final targetIndex = _alphabetIndices[letter] ?? 0;
    final double offset = targetIndex * 56.0;
    if (_contactsScrollController.hasClients) {
      _contactsScrollController.animateTo(
        offset.clamp(0.0, _contactsScrollController.position.maxScrollExtent),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _contactsScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('索引条 (Index Bar)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Alphabetical index side strip bar for quick list jumping.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Index Bar (A-Z Fast Jump)',
            child: Container(
              height: 250,
              decoration: BoxDecoration(
                border: Border.all(color: theme.colorScheme.outlineVariant),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: ListView.builder(
                      controller: _contactsScrollController,
                      itemCount: 52,
                      itemBuilder: (context, index) {
                        final letter = String.fromCharCode(65 + (index ~/ 2));
                        final isFirstOfLetter = index % 2 == 0;
                        return Container(
                          height: 56.0,
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: theme.colorScheme.secondaryContainer,
                                child: Text(letter),
                              ),
                              const SizedBox(width: 12.0),
                              Text(isFirstOfLetter ? 'Contact Person ${letter}1' : 'Contact Person ${letter}2', style: const TextStyle(fontWeight: FontWeight.w500)),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Container(
                    width: 28,
                    color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
                    child: SingleChildScrollView(
                      child: Column(
                        children: _alphabets.map((letter) {
                          final isSelected = _selectedLetter == letter;
                          return GestureDetector(
                            onTap: () => _scrollToLetter(letter),
                            child: Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                color: isSelected ? theme.colorScheme.primary : Colors.transparent,
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                letter,
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: isSelected ? theme.colorScheme.onPrimary : theme.colorScheme.onSurface,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 23. 页面指示器 (Page Indicators)
class PageIndicatorCategoryScreen extends StatelessWidget {
  const PageIndicatorCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                PageIndicatorCategoryScreenNewOS(),
                PageIndicatorCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PageIndicatorCategoryScreenNewOS extends StatefulWidget {
  const PageIndicatorCategoryScreenNewOS({super.key});

  @override
  State<PageIndicatorCategoryScreenNewOS> createState() => _PageIndicatorCategoryScreenNewOSState();
}

class _PageIndicatorCategoryScreenNewOSState extends State<PageIndicatorCategoryScreenNewOS> {
  final PageController _pageController = PageController();
  int _currentPageIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('页面指示器 (Page Indicators)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Page indicators communicate active page index in swipeable views.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'PageView Carousel Dots Indicator',
            child: Column(
              children: [
                SizedBox(
                  height: 120,
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (index) => setState(() => _currentPageIndex = index),
                    children: [
                      Container(
                        color: theme.colorScheme.primaryContainer,
                        alignment: Alignment.center,
                        child: Text('Slide Page 1', style: TextStyle(color: theme.colorScheme.onPrimaryContainer)),
                      ),
                      Container(
                        color: theme.colorScheme.secondaryContainer,
                        alignment: Alignment.center,
                        child: Text('Slide Page 2', style: TextStyle(color: theme.colorScheme.onSecondaryContainer)),
                      ),
                      Container(
                        color: theme.colorScheme.tertiaryContainer,
                        alignment: Alignment.center,
                        child: Text('Slide Page 3', style: TextStyle(color: theme.colorScheme.onTertiaryContainer)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (index) {
                    final isSelected = _currentPageIndex == index;
                    return GestureDetector(
                      onTap: () {
                        _pageController.animateToPage(index, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4.0),
                        height: 8.0,
                        width: isSelected ? 24.0 : 8.0,
                        decoration: BoxDecoration(
                          color: isSelected ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PageIndicatorCategoryScreenMaterial extends StatefulWidget {
  const PageIndicatorCategoryScreenMaterial({super.key});

  @override
  State<PageIndicatorCategoryScreenMaterial> createState() => _PageIndicatorCategoryScreenMaterialState();
}

class _PageIndicatorCategoryScreenMaterialState extends State<PageIndicatorCategoryScreenMaterial> {
  final PageController _pageController = PageController();
  int _currentPageIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('页面指示器 (Page Indicators)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Page indicators communicate active page index in swipeable views.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'PageView Carousel Dots Indicator',
            child: Column(
              children: [
                SizedBox(
                  height: 120,
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (index) => setState(() => _currentPageIndex = index),
                    children: [
                      Container(
                        color: theme.colorScheme.primaryContainer,
                        alignment: Alignment.center,
                        child: Text('Slide Page 1', style: TextStyle(color: theme.colorScheme.onPrimaryContainer)),
                      ),
                      Container(
                        color: theme.colorScheme.secondaryContainer,
                        alignment: Alignment.center,
                        child: Text('Slide Page 2', style: TextStyle(color: theme.colorScheme.onSecondaryContainer)),
                      ),
                      Container(
                        color: theme.colorScheme.tertiaryContainer,
                        alignment: Alignment.center,
                        child: Text('Slide Page 3', style: TextStyle(color: theme.colorScheme.onTertiaryContainer)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (index) {
                    final isSelected = _currentPageIndex == index;
                    return GestureDetector(
                      onTap: () {
                        _pageController.animateToPage(index, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4.0),
                        height: 8.0,
                        width: isSelected ? 24.0 : 8.0,
                        decoration: BoxDecoration(
                          color: isSelected ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 24. 气泡 (Tooltips & Popovers)
class TooltipsCategoryScreen extends StatelessWidget {
  const TooltipsCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                TooltipsCategoryScreenNewOS(),
                TooltipsCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TooltipsCategoryScreenNewOS extends StatelessWidget {
  const TooltipsCategoryScreenNewOS({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('气泡提示 (Tooltips)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Tooltips display informative text when users hover over, focus on, or long-press an element.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Plain & Rich Tooltips',
            child: Wrap(
              spacing: 24.0,
              runSpacing: 16.0,
              children: [
                Tooltip(
                  message: 'Plain Tooltip Message',
                  child: FilledButton.tonal(onPressed: () {}, child: const Text('Plain Tooltip')),
                ),
                Tooltip(
                  richMessage: WidgetSpan(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Rich Tooltip Title', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                          SizedBox(height: 4),
                          Text('Detailed rich tooltip body message.', style: TextStyle(fontSize: 12, color: Colors.white70)),
                        ],
                      ),
                    ),
                  ),
                  child: FilledButton(onPressed: () {}, child: const Text('Rich Tooltip')),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TooltipsCategoryScreenMaterial extends StatelessWidget {
  const TooltipsCategoryScreenMaterial({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('气泡提示 (Tooltips)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Tooltips display informative text when users hover over, focus on, or long-press an element.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          _buildCard(
            context,
            title: 'Plain & Rich Tooltips',
            child: Wrap(
              spacing: 24.0,
              runSpacing: 16.0,
              children: [
                Tooltip(
                  message: 'Plain Tooltip Message',
                  child: FilledButton.tonal(onPressed: () {}, child: const Text('Plain Tooltip')),
                ),
                Tooltip(
                  richMessage: WidgetSpan(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Rich Tooltip Title', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                          SizedBox(height: 4),
                          Text('Detailed rich tooltip body message.', style: TextStyle(fontSize: 12, color: Colors.white70)),
                        ],
                      ),
                    ),
                  ),
                  child: FilledButton(onPressed: () {}, child: const Text('Rich Tooltip')),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 30. 其他 (Others)
class OthersCategoryScreen extends StatelessWidget {
  const OthersCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: const TabBar(
              tabs: [
                Tab(text: 'New OS'),
                Tab(text: 'Material 原生'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                OthersCategoryScreenNewOS(),
                OthersCategoryScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OthersCategoryScreenNewOS extends StatefulWidget {
  const OthersCategoryScreenNewOS({super.key});

  @override
  State<OthersCategoryScreenNewOS> createState() => _OthersCategoryScreenNewOSState();
}

class _OthersCategoryScreenNewOSState extends State<OthersCategoryScreenNewOS> {
  bool _showBanner = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('其他组件 (Others)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Other Material 3 components and miscellaneous layouts.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          if (_showBanner)
            MaterialBanner(
              content: const Text('This is a Material 3 Banner requiring user action to dismiss.'),
              leading: const CircleAvatar(child: Icon(Icons.info_outline)),
              actions: [
                TextButton(
                  onPressed: () => setState(() => _showBanner = false),
                  child: const Text('DISMISS'),
                ),
              ],
            ),
          if (_showBanner) const SizedBox(height: 16.0),
          _buildCard(
            context,
            title: 'Material Banner',
            child: Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              children: [
                FilledButton(
                  onPressed: () => setState(() => _showBanner = !_showBanner),
                  child: Text(_showBanner ? 'Hide Banner' : 'Show Banner'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OthersCategoryScreenMaterial extends StatefulWidget {
  const OthersCategoryScreenMaterial({super.key});

  @override
  State<OthersCategoryScreenMaterial> createState() => _OthersCategoryScreenMaterialState();
}

class _OthersCategoryScreenMaterialState extends State<OthersCategoryScreenMaterial> {
  bool _showBanner = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('其他组件 (Others)', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8.0),
          Text(
            'Other Material 3 components and miscellaneous layouts.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24.0),
          if (_showBanner)
            MaterialBanner(
              content: const Text('This is a Material 3 Banner requiring user action to dismiss.'),
              leading: const CircleAvatar(child: Icon(Icons.info_outline)),
              actions: [
                TextButton(
                  onPressed: () => setState(() => _showBanner = false),
                  child: const Text('DISMISS'),
                ),
              ],
            ),
          if (_showBanner) const SizedBox(height: 16.0),
          _buildCard(
            context,
            title: 'Material Banner',
            child: Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              children: [
                FilledButton(
                  onPressed: () => setState(() => _showBanner = !_showBanner),
                  child: Text(_showBanner ? 'Hide Banner' : 'Show Banner'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
