import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../utils/url_launcher.dart';

class SpecItem {
  final String name;
  final String category;
  final String flutterSupport;
  final String m3eSupport;
  final String demoTab;
  final String details;
  final String apiLink;
  final int? targetTabIndex;

  const SpecItem({
    required this.name,
    required this.category,
    required this.flutterSupport,
    required this.m3eSupport,
    required this.demoTab,
    required this.details,
    required this.apiLink,
    this.targetTabIndex,
  });
}

class SpecStatusScreen extends StatelessWidget {
  final ValueChanged<int> onJumpToTab;

  const SpecStatusScreen({
    super.key,
    required this.onJumpToTab,
  });

  static const List<SpecItem> _specs = [
    // Actions
    SpecItem(
      name: 'Common Button\n普通按钮',
      category: 'Actions / 操作类',
      flutterSupport: 'Yes (ElevatedButton, FilledButton, FilledButton.tonal, OutlinedButton, TextButton)\n是 (支持提升、填充、色调、描边和文本按钮)',
      m3eSupport: 'Yes (M3EFilledButton, M3EOutlinedButton, M3EElevatedButton, M3ETextButton)\n是 (支持物理弹性与边缘形变)',
      demoTab: 'Buttons / Design System\n按钮页 / 设计系统页',
      details: 'Standard buttons and M3E tactile buttons with spring-squish and morphing.\n标准按钮及支持物理回弹和形变的 M3E 按钮。',
      apiLink: 'https://api.flutter.dev/flutter/material/ElevatedButton-class.html',
      targetTabIndex: 0,
    ),
    SpecItem(
      name: 'FAB (Floating Action Button)\n浮动操作按钮',
      category: 'Actions / 操作类',
      flutterSupport: 'Yes (FloatingActionButton, .small, .large, .extended)\n是 (支持标准型、小型、大型及延伸型)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Buttons\n按钮页',
      details: 'Supported sizes: small, regular, large, and extended.\n官方原生支持小型、普通、大型和带有标签的延伸型。',
      apiLink: 'https://api.flutter.dev/flutter/material/FloatingActionButton-class.html',
      targetTabIndex: 0,
    ),
    SpecItem(
      name: 'Segmented button\n分段按钮',
      category: 'Actions / 操作类',
      flutterSupport: 'Yes (SegmentedButton)\n是 (支持多选/单选分段按钮)',
      m3eSupport: 'Yes (Alternative: M3EToggleButtonGroup)\n是 (提供带挤压特效的开关按钮组)',
      demoTab: 'Buttons / Design System\n按钮页 / 设计系统页',
      details: 'Standard multi/single segmented button and M3E toggle buttons with neighbor squish.\n标准分段按钮，以及支持选中拉伸、邻近挤压 (Neighbor Squish) 的 M3E 按钮组。',
      apiLink: 'https://api.flutter.dev/flutter/material/SegmentedButton-class.html',
      targetTabIndex: 0,
    ),
    SpecItem(
      name: 'Icon Button\n图标按钮',
      category: 'Actions / 操作类',
      flutterSupport: 'Yes (IconButton, .filled, .filledTonal, .outlined)\n是 (支持标准、填充、色调及描边图标)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Buttons\n按钮页',
      details: 'Supported: standard, filled, tonal, and outlined icon buttons.\n完全涵盖 M3 规范的 4 种类型图标按钮。',
      apiLink: 'https://api.flutter.dev/flutter/material/IconButton-class.html',
      targetTabIndex: 0,
    ),

    // Communication
    SpecItem(
      name: 'Badge\n徽标说明',
      category: 'Communication / 信息交流类',
      flutterSupport: 'Yes (Badge)\n是 (支持数字及无内容小徽标)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Displays & Feedback\n信息展示页',
      details: 'Supports small dot and large label counts.\n提供未读消息点及带具体计数文字的大徽标。',
      apiLink: 'https://api.flutter.dev/flutter/material/Badge-class.html',
      targetTabIndex: 3,
    ),
    SpecItem(
      name: 'Progress indicators\n进度指示器',
      category: 'Communication / 信息交流类',
      flutterSupport: 'Yes (CircularProgressIndicator, LinearProgressIndicator)\n... 是 (提供环形和条形进度条)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Displays & Feedback\n信息展示页',
      details: 'Indeterminate and determinate indicators.\n支持无确定进度的循环动画，和跟随数值增长的确定进度动画。',
      apiLink: 'https://api.flutter.dev/flutter/material/CircularProgressIndicator-class.html',
      targetTabIndex: 3,
    ),
    SpecItem(
      name: 'Snackbar\n条幅通知',
      category: 'Communication / 信息交流类',
      flutterSupport: 'Yes (SnackBar / ScaffoldMessenger)\n是 (支持底部气泡消息浮层)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Displays & Feedback\n信息展示页',
      details: 'Floating banner messaging with action triggers.\n在页面底部或悬浮展示轻量提示，可添加一键撤销 (Undo) 等按钮。',
      apiLink: 'https://api.flutter.dev/flutter/material/SnackBar-class.html',
      targetTabIndex: 3,
    ),

    // Containment
    SpecItem(
      name: 'Bottom sheets\n底部卡片栏',
      category: 'Containment / 容器类',
      flutterSupport: 'Yes (showModalBottomSheet)\n是 (支持滑出底部模态栏)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Dialogs & Sheets\n对话框页',
      details: 'Modal bottom sheets sliding up to reveal context.\n阻断用户操作并滑出附带功能的底部遮罩板。',
      apiLink: 'https://api.flutter.dev/flutter/material/showModalBottomSheet.html',
      targetTabIndex: 5,
    ),
    SpecItem(
      name: 'Cards\n卡片组件',
      category: 'Containment / 容器类',
      flutterSupport: 'Yes (Card)\n是 (支持圆角及阴影卡片)',
      m3eSupport: 'Yes (M3ECardList, M3ECard)\n是 (支持动态圆角过渡卡片流)',
      demoTab: 'Displays / Design System\n信息展示页 / 设计系统页',
      details: 'Standard cards and M3E card lists with dynamic corner radii.\n标准卡片（提升/填充/描边），以及首尾有大圆角而中间衔接处扁平的 M3E 卡片流。',
      apiLink: 'https://api.flutter.dev/flutter/material/Card-class.html',
      targetTabIndex: 3,
    ),
    SpecItem(
      name: 'Dialogs\n对话框',
      category: 'Containment / 容器类',
      flutterSupport: 'Yes (AlertDialog, SimpleDialog, Dialog.fullscreen)\n是 (支持标准警告、简单选择和全屏)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Dialogs & Sheets\n对话框页',
      details: 'Basic alerts, user selector simple dialogs, and full-screen layouts.\n常规提示阻断窗、多账户选择列表，以及适合移动端编辑的全屏对话框。',
      apiLink: 'https://api.flutter.dev/flutter/material/AlertDialog-class.html',
      targetTabIndex: 5,
    ),
    SpecItem(
      name: 'Divider\n分割线',
      category: 'Containment / 容器类',
      flutterSupport: 'Yes (Divider, VerticalDivider)\n是 (支持水平和垂直分割线)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Multiple Screens\n多个页面',
      details: 'Horizontal and vertical visual separation lines.\n用于在紧凑的卡片或表单项之间建立视觉分隔。',
      apiLink: 'https://api.flutter.dev/flutter/material/Divider-class.html',
      targetTabIndex: null,
    ),
    SpecItem(
      name: 'Tooltip\n工具提示',
      category: 'Containment / 容器类',
      flutterSupport: 'Not Affected by useMaterial3 (Rich style is Unavailable)\n未包含于 useMaterial3 (官方标记为 Unavailable；富文本 Rich 型暂无内置类)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Displays & Feedback\n信息展示页',
      details: 'Tooltip is not listed in Flutter\'s official useMaterial3 affected widgets list. Additionally, M3 site marks Flutter support as Unavailable due to lack of rich interactive tooltip layouts.\n根据 Flutter 官方文档，Tooltip 甚至未被列入 useMaterial3 影响组件清单；且 M3 官网因缺乏富文本 Rich Tooltip 的原生实现而在状态中将其标为 Unavailable。',
      apiLink: 'https://api.flutter.dev/flutter/material/Tooltip-class.html',
      targetTabIndex: 3,
    ),

    // Navigation
    SpecItem(
      name: 'Navigation Bar\n底部导航栏',
      category: 'Navigation / 导航类',
      flutterSupport: 'Yes (NavigationBar)\n是 (支持 M3 标准底部导航栏)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Navigation & Menus\n导航页',
      details: 'Standard bottom layout navigation bar.\n最多支持 5 个目的地的底部扁平大图标状态栏。',
      apiLink: 'https://api.flutter.dev/flutter/material/NavigationBar-class.html',
      targetTabIndex: 4,
    ),
    SpecItem(
      name: 'Navigation Drawer\n抽屉导航',
      category: 'Navigation / 导航类',
      flutterSupport: 'Yes (NavigationDrawer)\n是 (大屏幕左侧常驻/小屏幕隐藏侧边栏)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Main Layout (Drawer)\n主页面框架',
      details: 'Side navigation drawer for the main app layout.\n展示本应用整体结构的多层侧边栏导航。',
      apiLink: 'https://api.flutter.dev/flutter/material/NavigationDrawer-class.html',
      targetTabIndex: null,
    ),
    SpecItem(
      name: 'Navigation Rail\n导航导轨',
      category: 'Navigation / 导航类',
      flutterSupport: 'Yes (NavigationRail)\n是 (适合平板侧边细长状态条)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Navigation & Menus\n导航页',
      details: 'Side navigation rail for wide-screen layout navigation.\n中宽屏布局下，常驻左侧的不占位纵向图标栏。',
      apiLink: 'https://api.flutter.dev/flutter/material/NavigationRail-class.html',
      targetTabIndex: 4,
    ),
    SpecItem(
      name: 'Search\n搜索控件',
      category: 'Navigation / 导航类',
      flutterSupport: 'Yes (SearchBar, SearchAnchor)\n是 (搜索输入框及历史浮层)',
      m3eSupport: 'Custom (Contained Search)\n支持 (嵌入式 0-Elevation 容器搜索)',
      demoTab: 'Inputs & Chips\n输入框页',
      details: 'Baseline floating search (pill shape) & M3 Expressive Contained search (surface container, 0 elevation, 16dp corners, integrated actions).\n支持标准悬浮 Pillar 搜索条与 M3 Expressive 嵌入式 (Contained) 0-Elevation 容器搜索层。',
      apiLink: 'https://m3.material.io/components/search/specs',
      targetTabIndex: 2,
    ),
    SpecItem(
      name: 'Tabs\n标签页栏',
      category: 'Navigation / 导航类',
      flutterSupport: 'Yes (TabBar, TabBarView)\n是 (标准选项卡与切换视图)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Navigation & Menus\n导航页',
      details: 'Tab bar and views to switch sections locally.\n滑动手势绑定的标签栏与多页面本地控制器。',
      apiLink: 'https://api.flutter.dev/flutter/material/TabBar-class.html',
      targetTabIndex: 4,
    ),
    SpecItem(
      name: 'Cascading Menu\n级联菜单',
      category: 'Navigation / 导航类',
      flutterSupport: 'Yes (MenuAnchor, SubmenuButton, MenuItemButton)\n是 (支持嵌套子菜单)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Navigation & Menus\n导航页',
      details: 'Cascading nested sub-menus from button triggers.\n桌面级级联选项，点击支持折叠展开子项。',
      apiLink: 'https://api.flutter.dev/flutter/material/MenuAnchor-class.html',
      targetTabIndex: 4,
    ),

    // Selection
    SpecItem(
      name: 'Checkbox\n复选框',
      category: 'Selection / 选择控制类',
      flutterSupport: 'Yes (Checkbox)\n是 (支持三态复选)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Selection Controls\n选择控制页',
      details: 'Tri-state (parent/child) and standard checkboxes.\n普通二态勾选框与包含半选/全选 (Tristate) 联动逻辑的组合复选框。',
      apiLink: 'https://api.flutter.dev/flutter/material/Checkbox-class.html',
      targetTabIndex: 1,
    ),
    SpecItem(
      name: 'Chips\n纸片',
      category: 'Selection / 选择控制类',
      flutterSupport: 'Yes (ActionChip, FilterChip, InputChip, ChoiceChip)\n是 (提供 4 种规格纸片)',
      m3eSupport: 'Yes (Tags inside M3EDropdownMenu)\n是 (支持下拉选项带 Chip 回填动画)',
      demoTab: 'Inputs & Chips / Design System\n输入框页 / 设计系统页',
      details: 'Assist, filter, suggestion, and input chips.\n辅助动作、多选过滤、选择性单选以及带头像的输入标签。',
      apiLink: 'https://api.flutter.dev/flutter/material/ActionChip-class.html',
      targetTabIndex: 2,
    ),
    SpecItem(
      name: 'Date pickers\n日期选择器',
      category: 'Selection / 选择控制类',
      flutterSupport: 'Yes (showDatePicker)\n是 (官方日历选择面板)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Selection Controls\n选择控制页',
      details: 'Standard picker overlay for picking dates.\n原生高度整合 M3 设计规范的月历式日期弹窗。',
      apiLink: 'https://api.flutter.dev/flutter/material/showDatePicker.html',
      targetTabIndex: 1,
    ),
    SpecItem(
      name: 'Menus\n选择菜单',
      category: 'Selection / 选择控制类',
      flutterSupport: 'Yes (DropdownMenu)\n是 (单选下拉选择框)',
      m3eSupport: 'Yes (M3EDropdownMenu)\n是 (带模糊过滤与 Chip 多选菜单)',
      demoTab: 'Navigation / Design System\n导航页 / 设计系统页',
      details: 'TextField-style dropdown and M3E dropdown menu with fuzzy search.\n标准文本输入下拉选择器，与 M3E 流体物理多选下拉列表。',
      apiLink: 'https://api.flutter.dev/flutter/material/DropdownMenu-class.html',
      targetTabIndex: 4,
    ),
    SpecItem(
      name: 'Radio button\n单选按钮',
      category: 'Selection / 选择控制类',
      flutterSupport: 'Yes (Radio)\n是 (单选项按钮)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Selection Controls\n选择控制页',
      details: 'Single choice item selector list.\n在一组互斥选项中只允许选中一项。',
      apiLink: 'https://api.flutter.dev/flutter/material/Radio-class.html',
      targetTabIndex: 1,
    ),
    SpecItem(
      name: 'Slider / Range Slider\n滑块/范围滑块',
      category: 'Selection / 选择控制类',
      flutterSupport: 'Yes (Slider, RangeSlider)\n是 (单点滑动与双点范围选择)',
      m3eSupport: 'Yes (M3ESlider)\n是 (带随动气泡的物理弹性滑块)',
      demoTab: 'Selection / Design System\n选择控制页 / 设计系统页',
      details: 'Continuous and discrete sliders, range sliders, and M3E tactile sliders.\n普通连续型、带刻度的离散型，以及带气泡指示器 and 弹性摩擦阻尼的 M3E 滑块。',
      apiLink: 'https://api.flutter.dev/flutter/material/Slider-class.html',
      targetTabIndex: 1,
    ),
    SpecItem(
      name: 'Switch\n开关',
      category: 'Selection / 选择控制类',
      flutterSupport: 'Yes (Switch)\n是 (标准双态控制开关)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Selection Controls\n选择控制页',
      details: 'Boolean toggles with custom icons inside thumb.\n左右滑动开关，滑块中央支持加载 Check / Close 等辅助标识。',
      apiLink: 'https://api.flutter.dev/flutter/material/Switch-class.html',
      targetTabIndex: 1,
    ),
    SpecItem(
      name: 'Time pickers\n时间选择器',
      category: 'Selection / 选择控制类',
      flutterSupport: 'Yes (showTimePicker)\n是 (时间拨盘面板)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Selection Controls\n选择控制页',
      details: 'Standard selector overlay for picking times.\n原生 M3 表盘选时器，支持 AM/PM 切分及键盘打字模式。',
      apiLink: 'https://api.flutter.dev/flutter/material/showTimePicker.html',
      targetTabIndex: 1,
    ),

    // Text Inputs
    SpecItem(
      name: 'Text fields\n文本输入框',
      category: 'Text Inputs / 输入框类',
      flutterSupport: 'Yes (TextField / InputDecoration)\n是 (支持填充和描边输入框)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Inputs & Chips\n输入框页',
      details: 'Standard filled and outlined text inputs with error state support.\n标准单行/多行输入框，自带状态辅助与错误警告绑定。',
      apiLink: 'https://api.flutter.dev/flutter/material/TextField-class.html',
      targetTabIndex: 2,
    ),

    // Extended / M3E Custom
    SpecItem(
      name: 'Swipe-to-Dismiss\n滑动删除',
      category: 'Extended / M3E 扩展组件',
      flutterSupport: 'No (Flutter Dismissible has no spring pull)\n否 (原生组件没有邻近卡片拉伸效果)',
      m3eSupport: 'Yes (M3EDismissibleCardList)\n是 (基于物理力学滑动删除)',
      demoTab: 'Design System\n设计系统页',
      details: 'Card list with spring physics and neighbor-pull feedback.\n多卡片交互滑动，滑动时相邻卡片会随手势拉伸，并在回弹时具备拉扯感。',
      apiLink: 'https://pub.dev/packages/m3e_core',
      targetTabIndex: 6,
    ),
    SpecItem(
      name: 'Floating Toolbar\n悬浮浮动工具栏',
      category: 'Extended / M3E 扩展组件',
      flutterSupport: 'No / 否',
      m3eSupport: 'Yes (M3EHorizontalFloatingToolbar)\n是 (折叠展开悬浮工具按钮栏)',
      demoTab: 'Design System\n设计系统页',
      details: 'Expandable/collapsible floating action toolbar.\n点击按钮弹出扩展工具区，各选项会呈现弹性滑入。',
      apiLink: 'https://pub.dev/packages/m3e_core',
      targetTabIndex: 6,
    ),
    SpecItem(
      name: 'Top App Bars\n顶部应用栏/标题栏',
      category: 'Navigation / 导航类',
      flutterSupport: 'Yes (AppBar, SliverAppBar)\n是 (支持标准及弹性收缩标题栏)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Navigation & Menus\n导航与菜单页',
      details: 'Four standard sizes: Center-aligned, Small, Medium, and Large Top App Bars.\n官方规范定义的四种大小规格的顶部标题栏。',
      apiLink: 'https://api.flutter.dev/flutter/material/AppBar-class.html',
      targetTabIndex: 4,
    ),
    SpecItem(
      name: 'Lists\n列表',
      category: 'Containment / 容器类',
      flutterSupport: 'Yes (ListView, ListTile)\n是 (支持滚动列表与列表项)',
      m3eSupport: 'Yes (M3ECardList for structured list layout)\n是 (通过 M3ECardList 展示卡片流)',
      demoTab: 'Displays & Feedback\n信息展示页',
      details: 'One, two, and three-line list items with leading and trailing widgets.\n单行、双行及三行列表项，支持前置头像/图标与后置开关/复选框。',
      apiLink: 'https://api.flutter.dev/flutter/widgets/ListView-class.html',
      targetTabIndex: 3,
    ),
    SpecItem(
      name: 'Subheaders\n列表小标题',
      category: 'Containment / 容器类',
      flutterSupport: 'Yes (ListTile / Text styling)\n是 (通过文本样式或 ListTile 表现)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Displays & Feedback\n信息展示页',
      details: 'Used to describe and separate categories within list tiles.\n列表分类标题，用于纵向卡片列表中的结构化划分。',
      apiLink: 'https://api.flutter.dev/flutter/material/ListTile-class.html',
      targetTabIndex: 3,
    ),
    SpecItem(
      name: 'Toolbars\n工具栏',
      category: 'Actions / 操作类',
      flutterSupport: 'Yes (BottomAppBar)\n是 (支持底部应用工具栏)',
      m3eSupport: 'Yes (M3EHorizontalFloatingToolbar)\n是 (提供带悬浮折叠动效的工具栏)',
      demoTab: 'Design System\n设计系统页',
      details: 'Contextual or bottom actions container.\n底部操作工具栏，支持放置 FAB 以及菜单图标组合。',
      apiLink: 'https://api.flutter.dev/flutter/material/BottomAppBar-class.html',
      targetTabIndex: 6,
    ),
    SpecItem(
      name: 'Index Bar\n索引条',
      category: 'Navigation / 导航类',
      flutterSupport: 'No native widget (Use custom scroll bindings)\n否 (无原生组件，需结合滚动监听自定义)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Navigation & Menus\n导航页',
      details: 'Alphabetical sidebar index scroller (A-Z) linked to list offsets.\n纵向联系人 A-Z 快速滑动索引导轨，点击会计算偏移并平滑滚动到指定区域。',
      apiLink: 'https://api.flutter.dev/flutter/widgets/ScrollController-class.html',
      targetTabIndex: 4,
    ),
    SpecItem(
      name: 'Scrollbars\n滚动条',
      category: 'Containment / 容器类',
      flutterSupport: 'Yes (Scrollbar, RawScrollbar)\n是 (支持常规滚动条与高度定制滚动条)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Displays & Feedback\n信息展示页',
      details: 'Visual indicator indicating scroll progress, supports drag-to-scroll.\n滚动进度指示器，支持滑块常驻显示及拖拽滚动。',
      apiLink: 'https://api.flutter.dev/flutter/material/Scrollbar-class.html',
      targetTabIndex: 3,
    ),
    SpecItem(
      name: 'Page Indicators\n页面指示器',
      category: 'Communication / 信息交流类',
      flutterSupport: 'No native dot component (Implemented using custom row of circles)\n否 (无原生圆点小组件，可通过 Row 配合动画自研)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Displays & Feedback\n信息展示页',
      details: 'Indicator dots linked to PageView scroll controllers.\n走马灯/卡片滑动对应的圆点型页面位置状态条，支持点按动画过渡。',
      apiLink: 'https://api.flutter.dev/flutter/widgets/PageView-class.html',
      targetTabIndex: 3,
    ),
    SpecItem(
      name: 'Bubbles\n气泡消息',
      category: 'Communication / 信息交流类',
      flutterSupport: 'Yes (Tooltip, PopupRoute)\n是 (支持文本提示气泡与覆盖气泡路由)',
      m3eSupport: 'Yes (M3ESlider value popup bubbles)\n是 (支持 M3ESlider 滑动时浮现的气泡)',
      demoTab: 'Displays / Selection\n多页展示',
      details: 'Bubble notification popups or sliders label popups.\n数字提示气泡、文字提示浮层以及滑块拖拽时显示的数值浮动气泡。',
      apiLink: 'https://api.flutter.dev/flutter/material/Tooltip-class.html',
      targetTabIndex: 3,
    ),
    SpecItem(
      name: 'Modal Popovers\n模态与气泡弹窗',
      category: 'Containment / 容器类',
      flutterSupport: 'Yes (MenuAnchor, showDialog)\n是 (级联弹出气泡框及模态窗)',
      m3eSupport: 'N/A / 暂无',
      demoTab: 'Navigation / Dialogs\n多页展示',
      details: 'iOS popover equivalents styled for MD3 menus and anchors.\n相当于 iOS Popover 的气泡卡片浮层，在 M3 中通过 MenuAnchor 与 Dialog 实现。',
      apiLink: 'https://api.flutter.dev/flutter/material/MenuAnchor-class.html',
      targetTabIndex: 4,
    ),
  ];

  static final List<SpecItem> _sortedSpecs = List<SpecItem>.from(_specs)
    ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final sortedSpecs = _sortedSpecs;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Material Design 3 Spec Status Guide\nMD3 组件规格支持一览与兼容性说明',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 8.0),
            Text(
              'This screen lists all Material Design 3 specifications and checks their compatibility status inside the standard Flutter SDK versus the extended Material 3 Expressive (M3E) library ecosystem, all mapped to this gallery demo.\n'
              '本页面为您提供了完整的 Material Design 3 规格对照，对比了原生 Flutter SDK 的内置支持程度与 M3E (Material 3 Expressive) 第三方库所提供的物理形变动画扩展支持，并将其对应到了本 Demo 的具体交互页。',
              style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 24.0),

            Card(
              clipBehavior: Clip.antiAlias,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  headingRowColor: WidgetStateProperty.all(
                    isDark
                        ? theme.colorScheme.surfaceContainerHighest
                        : theme.colorScheme.secondaryContainer.withOpacity(0.4),
                  ),
                  columns: const [
                    DataColumn(label: Text('Component\n组件名称', style: TextStyle(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('API Docs\n官方链接', style: TextStyle(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('Demo Jumps\n界面跳转', style: TextStyle(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('Category\n分类目录', style: TextStyle(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('Flutter SDK Support\nFlutter 官方支持', style: TextStyle(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('M3 Expressive (M3E) Support\nM3E 物理动效扩展包支持', style: TextStyle(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('Demo Screen\n演示页面位置', style: TextStyle(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('Specification Details\n规格详情与操作体验说明', style: TextStyle(fontWeight: FontWeight.bold))),
                  ],
                  rows: sortedSpecs.map((item) {
                    final isExtendedOnly = item.category.contains('Extended');
                    return DataRow(
                      cells: [
                        DataCell(
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6.0),
                            child: Text(
                              item.name,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        // 2nd Column: Clickable URL link
                        DataCell(
                          IconButton(
                            icon: const Icon(Icons.link, color: Colors.blue),
                            tooltip: 'Open Flutter API documentation',
                            onPressed: () {
                              if (kIsWeb) {
                                launchUrlWeb(item.apiLink);
                              }
                            },
                          ),
                        ),
                        // 3rd Column: Tab Jump Button
                        DataCell(
                          item.targetTabIndex != null
                              ? FilledButton.tonal(
                                  onPressed: () => onJumpToTab(item.targetTabIndex!),
                                  child: const Text('Go / 去演示', style: TextStyle(fontSize: 12)),
                                )
                              : const Text('N/A', style: TextStyle(color: Colors.grey)),
                        ),
                        // 4th Column: Category
                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: isExtendedOnly
                                  ? theme.colorScheme.tertiaryContainer
                                  : theme.colorScheme.primaryContainer.withOpacity(0.4),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              item.category,
                              style: TextStyle(
                                fontSize: 12,
                                color: isExtendedOnly
                                    ? theme.colorScheme.onTertiaryContainer
                                    : theme.colorScheme.onPrimaryContainer,
                              ),
                            ),
                          ),
                        ),
                        DataCell(
                          Text(
                            item.flutterSupport,
                            style: TextStyle(
                              color: item.flutterSupport.startsWith('No')
                                  ? theme.colorScheme.error
                                  : null,
                            ),
                          ),
                        ),
                        DataCell(
                          Text(
                            item.m3eSupport,
                            style: TextStyle(
                              color: item.m3eSupport != 'N/A' && !item.m3eSupport.startsWith('N/A')
                                  ? theme.colorScheme.primary
                                  : theme.colorScheme.onSurfaceVariant.withOpacity(0.5),
                              fontWeight: item.m3eSupport != 'N/A' && !item.m3eSupport.startsWith('N/A') ? FontWeight.w500 : null,
                            ),
                          ),
                        ),
                        DataCell(
                          Text(
                            item.demoTab,
                            style: const TextStyle(fontStyle: FontStyle.italic),
                          ),
                        ),
                        DataCell(
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4.0),
                            child: Text(
                              item.details,
                              style: const TextStyle(fontSize: 13),
                            ),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
