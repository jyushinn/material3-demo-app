import 'package:flutter/material.dart';
import 'buttons_screen.dart';
import 'selection_screen.dart';
import 'inputs_screen.dart';
import 'search_screen.dart';
import 'category_screens.dart';
import 'pickers_category_screen.dart';
import 'design_system_screen.dart';
import 'spec_status_screen.dart';
import 'px_vs_dp_screen.dart';
import 'figma_mcp_screen.dart';
import 'layouts_screen.dart';
import 'system_capabilities_screen.dart';
import '../theme/app_theme.dart';
import '../widgets/settings_panel_sheet.dart';
import '../widgets/d_sheets.dart';
import '../data/tab_classifications.dart';
import '../widgets/edit_classifications_sheet.dart';

enum FilterMode {
  none,
  batch,
  type,
}

class HomeScreen extends StatefulWidget {
  final bool isDark;
  final Color seedColor;
  final ColorSystemType? systemType;
  final bool showPerformanceOverlay;
  final double textScaleFactor;
  final double uiDensity;

  final ValueChanged<bool> onDarkChanged;
  final ValueChanged<Color> onSeedColorChanged;
  final ValueChanged<ColorSystemType> onSystemTypeChanged;
  final ValueChanged<bool> onPerformanceOverlayChanged;
  final ValueChanged<double> onTextScaleFactorChanged;
  final ValueChanged<double> onUiDensityChanged;

  const HomeScreen({
    super.key,
    required this.isDark,
    required this.seedColor,
    required this.systemType,
    required this.showPerformanceOverlay,
    required this.textScaleFactor,
    required this.uiDensity,
    required this.onDarkChanged,
    required this.onSeedColorChanged,
    required this.onSystemTypeChanged,
    required this.onPerformanceOverlayChanged,
    required this.onTextScaleFactorChanged,
    required this.onUiDensityChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  late List<Widget> _screens;
  FilterMode _filterMode = FilterMode.batch;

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
      // 0. 标题栏
      const AppBarsCategoryScreen(),
      // 1. 按钮
      const ButtonsScreen(),
      // 2. 弹框
      DialogsCategoryScreen(
        seedColor: widget.seedColor,
        onSeedColorChanged: widget.onSeedColorChanged,
      ),
      // 3. 列表
      const ListsCategoryScreen(),
      // 4. 菜单
      const MenusCategoryScreen(),
      // 5. 开关、单选、多选
      const SelectionScreen(),
      // 6. 搜索
      const SearchScreen(),
      // 7. Sheets
      const PanelsCategoryScreen(),
      // 8. 布局
      const LayoutsCategoryScreen(),
      // 9. 小标题
      const SubtitlesCategoryScreen(),
      // 10. 输入框
      const InputsScreen(),
      // 11. 选择器
      const PickersCategoryScreen(),
      // 12. 编辑模式
      const EditModeCategoryScreen(),
      // 13. 空状态
      const EmptyStateCategoryScreen(),
      // 14. 滑动条
      const SlidersCategoryScreen(),
      // 15. 工具栏
      const ToolbarsCategoryScreen(),
      // 16. 页签
      const TabsCategoryScreen(),
      // 17. Snackbars
      const SnackbarsCategoryScreen(),
      // 18. 滚动条
      const ScrollbarsCategoryScreen(),
      // 19. 气泡提示
      const TooltipsCategoryScreen(),
      // 20. 分割线
      const DividersCategoryScreen(),
      // 21. 索引条
      const IndexBarCategoryScreen(),
      // 22. 页面指示器
      const PageIndicatorCategoryScreen(),
      // 23. 角标
      const BadgesCategoryScreen(),
      // 24. 进度条
      const ProgressCategoryScreen(),
      // 25. Figma MCP 工具集
      const FigmaMcpScreen(),
      // 26. px 与 dp 实验室
      const PxVsDpScreen(),
      // 27. 设计系统 (Tokens Audit)
      const DesignSystemScreen(),
      // 28. 安卓原生能力展示 (Android System Capabilities)
      const SystemCapabilitiesScreen(),
      // 29. 组件规范及支持状态
      SpecStatusScreen(
        onJumpToTab: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      // 30. 其他
      const OthersCategoryScreen(),
    ];
  }

  void _openSettingsPanel(BuildContext context) {
    showDSheet(
      context: context,
      title: '通用设置',
      isDraggable: true,
      builder: (onClose) => SettingsPanelSheet(
        isDark: widget.isDark,
        seedColor: widget.seedColor,
        systemType: widget.systemType ?? ColorSystemType.dynamicSeed,
        showPerformanceOverlay: widget.showPerformanceOverlay,
        textScaleFactor: widget.textScaleFactor,
        uiDensity: widget.uiDensity,
        onOpenEditClassifications: _openEditClassificationsPanel,
        onDarkChanged: widget.onDarkChanged,
        onSeedColorChanged: widget.onSeedColorChanged,
        onSystemTypeChanged: widget.onSystemTypeChanged,
        onPerformanceOverlayChanged: widget.onPerformanceOverlayChanged,
        onTextScaleFactorChanged: widget.onTextScaleFactorChanged,
        onUiDensityChanged: widget.onUiDensityChanged,
      ),
    );
  }

  void _openEditClassificationsPanel() {
    showDSheet(
      context: context,
      title: '编辑页面分类',
      isDraggable: true,
      builder: (onClose) => EditClassificationsSheet(
        onSave: () {
          setState(() {
            TabClassificationsManager.load();
          });
        },
      ),
    );
  }

  Widget _buildNavItemTile(
    BuildContext context,
    ThemeData theme,
    Map<String, dynamic> item,
    int index,
    bool isSelected,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: ListTile(
        selected: isSelected,
        selectedTileColor: theme.colorScheme.secondaryContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28.0),
        ),
        leading: Icon(
          item['icon'] as IconData,
          color: isSelected
              ? theme.colorScheme.onSecondaryContainer
              : theme.colorScheme.onSurfaceVariant,
        ),
        title: Text(
          item['label'] as String,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: isSelected
                ? theme.colorScheme.onSecondaryContainer
                : theme.colorScheme.onSurface,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        onTap: () {
          setState(() {
            _selectedIndex = index;
          });
          if (Scaffold.maybeOf(context)?.isDrawerOpen ?? false) {
            Navigator.pop(context);
          }
        },
      ),
    );
  }

  List<Widget> _buildGroupedNavList(
    BuildContext context,
    ThemeData theme,
    List<Map<String, dynamic>> navItems,
  ) {
    final classifications = TabClassificationsManager.classifications;

    if (_filterMode == FilterMode.none) {
      return List.generate(navItems.length, (index) {
        final item = navItems[index];
        final isSelected = _selectedIndex == index;
        return _buildNavItemTile(context, theme, item, index, isSelected);
      });
    }

    final Map<String, List<int>> groups = {};
    if (_filterMode == FilterMode.batch) {
      groups['第一批'] = [];
      groups['第二批'] = [];
      groups['第三批'] = [];
      groups['其他'] = [];
    } else {
      groups['控件'] = [];
      groups['模式'] = [];
      groups['其他'] = [];
    }

    for (int i = 0; i < navItems.length; i++) {
      final label = navItems[i]['label'] as String;
      final classification = classifications[label];
      if (classification != null) {
        final groupName = _filterMode == FilterMode.batch
            ? classification.batch
            : classification.type;
        if (groups.containsKey(groupName)) {
          groups[groupName]!.add(i);
        } else {
          groups.putIfAbsent(groupName, () => []).add(i);
        }
      } else {
        final fallback = '其他';
        groups[fallback]!.add(i);
      }
    }

    final List<Widget> children = [];
    groups.forEach((groupName, indexes) {
      if (indexes.isNotEmpty) {
        children.add(
          Padding(
            padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
            child: Text(
              groupName,
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
        for (final index in indexes) {
          final item = navItems[index];
          final isSelected = _selectedIndex == index;
          children.add(_buildNavItemTile(context, theme, item, index, isSelected));
        }
      }
    });

    return children;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.of(context).size.width >= 800;

    // NavItems exact 1-to-1 mapping with _screens array (30 items total, indexes 0 to 29)
    final navItems = [
      {'icon': Icons.horizontal_split, 'label': '标题栏 (App Bars)'},
      {'icon': Icons.smart_button, 'label': '按钮 (Buttons)'},
      {'icon': Icons.picture_in_picture, 'label': '弹框 (Dialogs)'},
      {'icon': Icons.format_list_bulleted, 'label': '列表 (Lists)'},
      {'icon': Icons.menu, 'label': '菜单 (Menus)'},
      {'icon': Icons.toggle_on, 'label': '开关、单选、多选'},
      {'icon': Icons.search, 'label': '搜索 (Search)'},
      {'icon': Icons.video_label, 'label': '面板（Sheets）'},
      {'icon': Icons.dashboard, 'label': '布局 (Layouts)'},
      {'icon': Icons.subtitles, 'label': '小标题 (Subtitles)'},
      {'icon': Icons.input, 'label': '输入框 (Inputs)'},
      {'icon': Icons.tune, 'label': '选择器 (Pickers)'},
      {'icon': Icons.edit, 'label': '编辑模式 (Edit Mode)'},
      {'icon': Icons.inbox, 'label': '空状态 (Empty State)'},
      {'icon': Icons.linear_scale, 'label': '滑动条 (Sliders)'},
      {'icon': Icons.build, 'label': '工具栏 (Toolbars)'},
      {'icon': Icons.tab, 'label': '页签 (Tabs)'},
      {'icon': Icons.space_bar, 'label': 'Snackbars'},
      {'icon': Icons.swap_vert, 'label': '滚动条 (Scrollbars)'},
      {'icon': Icons.info, 'label': '气泡提示 (Tooltips)'},
      {'icon': Icons.remove, 'label': '分割线 (Dividers)'},
      {'icon': Icons.sort_by_alpha, 'label': '索引条 (Index Bar)'},
      {'icon': Icons.more_horiz, 'label': '页面指示器 (Page Indicator)'},
      {'icon': Icons.mark_chat_unread, 'label': '角标 (Badges)'},
      {'icon': Icons.hourglass_top, 'label': '进度条 (Progress)'},
      {'icon': Icons.design_services, 'label': 'Figma MCP 工具集'},
      {'icon': Icons.aspect_ratio, 'label': 'px vs dp 实验室'},
      {'icon': Icons.palette, 'label': '设计系统 (Tokens Audit)'},
      {'icon': Icons.android, 'label': '安卓原生能力'},
      {'icon': Icons.fact_check, 'label': '规范与支持状态'},
      {'icon': Icons.more_horiz, 'label': '其他（Others）'},
    ];

    // Left Sidebar / Navigation Drawer Widget
    Widget buildSidebar(BuildContext context) {
      return Material(
        color: theme.colorScheme.surfaceContainerLow,
        child: SizedBox(
          width: 300.0,
          child: SafeArea(
            child: Column(
              children: [
                // 1. Sidebar header using Top App Bar capabilities
                AppBar(
                  primary: false,
                  backgroundColor: theme.colorScheme.surfaceContainerLow,
                  elevation: 1,
                  shadowColor: theme.colorScheme.shadow.withOpacity(0.2),
                  toolbarHeight: 64,
                  leading: Padding(
                    padding: const EdgeInsets.only(left: 12.0),
                    child: Icon(Icons.layers, color: theme.colorScheme.primary),
                  ),
                  leadingWidth: 36,
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'OS UI Kit Playground',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onSurface,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'Flutter 3.44.5 (Material 3 Expressive)',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                  actions: [
                    PopupMenuButton<FilterMode>(
                      icon: const Icon(Icons.filter_list),
                      tooltip: '页面分类筛选',
                      initialValue: _filterMode,
                      onSelected: (FilterMode mode) {
                        setState(() {
                          _filterMode = mode;
                        });
                      },
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: FilterMode.none,
                          child: Text('默认不分类'),
                        ),
                        const PopupMenuItem(
                          value: FilterMode.batch,
                          child: Text('按批次分类'),
                        ),
                        const PopupMenuItem(
                          value: FilterMode.type,
                          child: Text('按控件/模式分类'),
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.settings_outlined),
                      tooltip: '全局设置',
                      onPressed: () => _openSettingsPanel(context),
                    ),
                    const SizedBox(width: 4.0),
                  ],
                ),
                const Divider(height: 1, thickness: 1),

                // 2. Middle Scrollable Navigation Destinations List (Wrapped in ClipRect for z-index fix)
                Expanded(
                  child: ClipRect(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                      children: _buildGroupedNavList(context, theme, navItems),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      drawer: isWide ? null : Drawer(child: Builder(builder: (ctx) => buildSidebar(ctx))),
      body: Row(
        children: [
          if (isWide) ...[
            Builder(builder: (ctx) => buildSidebar(ctx)),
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
                title: Text(navItems[_selectedIndex]['label'] as String),
                actions: [
                  IconButton(
                    icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode),
                    tooltip: 'Toggle Theme Mode',
                    onPressed: () => widget.onDarkChanged(!widget.isDark),
                  ),
                  IconButton(
                    icon: const Icon(Icons.settings),
                    tooltip: '全局设置',
                    onPressed: () => _openSettingsPanel(context),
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
