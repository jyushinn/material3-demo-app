import 'package:flutter/material.dart';
import 'app_bar_demos.dart';

class NavigationScreen extends StatelessWidget {
  const NavigationScreen({super.key});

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
                NavigationScreenNewOS(),
                NavigationScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class NavigationScreenNewOS extends StatefulWidget {
  const NavigationScreenNewOS({super.key});

  @override
  State<NavigationScreenNewOS> createState() => _NavigationScreenNewOSState();
}

class _NavigationScreenNewOSState extends State<NavigationScreenNewOS> with TickerProviderStateMixin {
  late TabController _tabController;

  // Dropdown States
  final List<String> _options = ['Option A', 'Option B', 'Option C', 'Option D'];
  String? _selectedDropdownVal;

  int _navBarIndex = 0;
  int _railIndex = 0;

  // Alphabetical Index States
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
    setState(() {
      _selectedLetter = letter;
    });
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
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _contactsScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Navigation & Menus',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            'Navigation components help users move through an app. Menus display choices on temporary surfaces.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24.0),

          // Tabs Card
          _buildComponentCard(
            title: 'Tabs',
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
          const SizedBox(height: 16.0),

          // Dropdown Menu Card
          _buildComponentCard(
            title: 'Dropdown Menu',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('M3 Dropdown Menu (TextField style selection):'),
                const SizedBox(height: 12.0),
                DropdownMenu<String>(
                  initialSelection: _selectedDropdownVal,
                  label: const Text('Select Option'),
                  onSelected: (String? value) {
                    setState(() {
                      _selectedDropdownVal = value;
                    });
                  },
                  dropdownMenuEntries: _options.map<DropdownMenuEntry<String>>((String value) {
                    return DropdownMenuEntry<String>(
                      value: value,
                      label: value,
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Menu Anchor (Cascading Menus) Card
          _buildComponentCard(
            title: 'Cascading Menus (MenuAnchor)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Cascading menu triggers:'),
                const SizedBox(height: 12.0),
                MenuAnchor(
                  builder: (BuildContext context, MenuController controller, Widget? child) {
                    return FilledButton.tonalIcon(
                      onPressed: () {
                        if (controller.isOpen) {
                          controller.close();
                        } else {
                          controller.open();
                        }
                      },
                      icon: const Icon(Icons.menu),
                      label: const Text('File Options'),
                    );
                  },
                  menuChildren: [
                    MenuItemButton(
                      leadingIcon: const Icon(Icons.file_open),
                      onPressed: () {},
                      child: const Text('Open file'),
                    ),
                    MenuItemButton(
                      leadingIcon: const Icon(Icons.save),
                      onPressed: () {},
                      child: const Text('Save file'),
                    ),
                    SubmenuButton(
                      leadingIcon: const Icon(Icons.share),
                      menuChildren: [
                        MenuItemButton(
                          leadingIcon: const Icon(Icons.email),
                          onPressed: () {},
                          child: const Text('Share via Email'),
                        ),
                        MenuItemButton(
                          leadingIcon: const Icon(Icons.message),
                          onPressed: () {},
                          child: const Text('Share via Message'),
                        ),
                      ],
                      child: const Text('Export & Share'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Navigation Bar & Navigation Rail Card
          _buildComponentCard(
            title: 'Layout Navigation (NavigationBar & NavigationRail)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('NavigationBar (Bottom Navigation):'),
                const SizedBox(height: 8.0),
                NavigationBar(
                  selectedIndex: _navBarIndex,
                  onDestinationSelected: (int index) {
                    setState(() {
                      _navBarIndex = index;
                    });
                  },
                  destinations: const <Widget>[
                    NavigationDestination(
                      selectedIcon: Icon(Icons.home),
                      icon: Icon(Icons.home_outlined),
                      label: 'Home',
                    ),
                    NavigationDestination(
                      selectedIcon: Icon(Icons.notifications),
                      icon: Icon(Icons.notifications_outlined),
                      label: 'Notifications',
                    ),
                    NavigationDestination(
                      selectedIcon: Icon(Icons.person),
                      icon: Icon(Icons.person_outline),
                      label: 'Profile',
                    ),
                  ],
                ),
                const SizedBox(height: 24.0),
                const Text('NavigationRail (Side Navigation):'),
                const SizedBox(height: 8.0),
                SizedBox(
                  height: 200,
                  child: NavigationRail(
                    selectedIndex: _railIndex,
                    onDestinationSelected: (int index) {
                      setState(() {
                        _railIndex = index;
                      });
                    },
                    labelType: NavigationRailLabelType.selected,
                    destinations: const <NavigationRailDestination>[
                      NavigationRailDestination(
                        icon: Icon(Icons.favorite_border),
                        selectedIcon: Icon(Icons.favorite),
                        label: Text('Favorites'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.bookmark_border),
                        selectedIcon: Icon(Icons.bookmark),
                        label: Text('Bookmarks'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.star_border),
                        selectedIcon: Icon(Icons.star),
                        label: Text('Starred'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24.0),
                const Text('BottomAppBar (With Action Icons & Docked FAB):'),
                const SizedBox(height: 8.0),
                ClipRRect(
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
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          _buildComponentCard(
            title: 'Top App Bars (标题栏 - 四种规格)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Material 3 defines four types of Top App Bars. '
                  'Tap on any bar below to enter a dedicated full-screen scrolling demo and observe collapse/tint animations:\n'
                  '点击下方任意标题栏，可进入专属的上下滑动测试页，查看 M3 收缩与变色动效：',
                  style: TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 16.0),
                
                // 1. Center Aligned / Search
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SearchAppBarDemo()),
                    );
                  },
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12.0),
                      decoration: BoxDecoration(
                        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
                      ),
                      child: AppBar(
                        primary: false,
                        leading: const Icon(Icons.arrow_back),
                        title: const Text('Center-aligned (Tap to test scroll)'),
                        centerTitle: true,
                        actions: [IconButton(icon: const Icon(Icons.account_circle), onPressed: () {})],
                      ),
                    ),
                  ),
                ),
                
                // 2. Small
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SmallAppBarDemo()),
                    );
                  },
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12.0),
                      decoration: BoxDecoration(
                        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
                      ),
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
                ),

                // 3. Medium
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const MediumAppBarDemo()),
                    );
                  },
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12.0),
                      decoration: BoxDecoration(
                        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
                      ),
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
                ),

                // 4. Large
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LargeAppBarDemo()),
                    );
                  },
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
                      ),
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
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Alphabetical Index Bar Card
          _buildComponentCard(
            title: 'Index Bar (索引条 A-Z 侧边快速滑动)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Quick scroll index strip bar (alphabet sidebar list matching names):'),
                const SizedBox(height: 12.0),
                Container(
                  height: 250,
                  decoration: BoxDecoration(
                    border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Row(
                    children: [
                      // List of names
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
                                    backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                                    child: Text(letter),
                                  ),
                                  const SizedBox(width: 12.0),
                                  Text(
                                    isFirstOfLetter
                                        ? 'Contact Person ${letter}1'
                                        : 'Contact Person ${letter}2',
                                    style: const TextStyle(fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      
                      // Alphabet Index strip
                      Container(
                        width: 28,
                        color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: _alphabets.map((letter) {
                              final isSelected = _selectedLetter == letter;
                              return GestureDetector(
                                onTap: () => _scrollToLetter(letter),
                                child: Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    color: isSelected ? Theme.of(context).colorScheme.primary : Colors.transparent,
                                    shape: BoxShape.circle,
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    letter,
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: isSelected ? Theme.of(context).colorScheme.onPrimary : Theme.of(context).colorScheme.onSurface,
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
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComponentCard({required String title, required Widget child}) {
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
}

class NavigationScreenMaterial extends StatefulWidget {
  const NavigationScreenMaterial({super.key});

  @override
  State<NavigationScreenMaterial> createState() => _NavigationScreenMaterialState();
}

class _NavigationScreenMaterialState extends State<NavigationScreenMaterial> with TickerProviderStateMixin {
  late TabController _tabController;

  // Dropdown States
  final List<String> _options = ['Option A', 'Option B', 'Option C', 'Option D'];
  String? _selectedDropdownVal;

  int _navBarIndex = 0;
  int _railIndex = 0;

  // Alphabetical Index States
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
    setState(() {
      _selectedLetter = letter;
    });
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
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _contactsScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Navigation & Menus',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            'Navigation components help users move through an app. Menus display choices on temporary surfaces.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24.0),

          // Tabs Card
          _buildComponentCard(
            title: 'Tabs',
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
          const SizedBox(height: 16.0),

          // Dropdown Menu Card
          _buildComponentCard(
            title: 'Dropdown Menu',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('M3 Dropdown Menu (TextField style selection):'),
                const SizedBox(height: 12.0),
                DropdownMenu<String>(
                  initialSelection: _selectedDropdownVal,
                  label: const Text('Select Option'),
                  onSelected: (String? value) {
                    setState(() {
                      _selectedDropdownVal = value;
                    });
                  },
                  dropdownMenuEntries: _options.map<DropdownMenuEntry<String>>((String value) {
                    return DropdownMenuEntry<String>(
                      value: value,
                      label: value,
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Menu Anchor (Cascading Menus) Card
          _buildComponentCard(
            title: 'Cascading Menus (MenuAnchor)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Cascading menu triggers:'),
                const SizedBox(height: 12.0),
                MenuAnchor(
                  builder: (BuildContext context, MenuController controller, Widget? child) {
                    return FilledButton.tonalIcon(
                      onPressed: () {
                        if (controller.isOpen) {
                          controller.close();
                        } else {
                          controller.open();
                        }
                      },
                      icon: const Icon(Icons.menu),
                      label: const Text('File Options'),
                    );
                  },
                  menuChildren: [
                    MenuItemButton(
                      leadingIcon: const Icon(Icons.file_open),
                      onPressed: () {},
                      child: const Text('Open file'),
                    ),
                    MenuItemButton(
                      leadingIcon: const Icon(Icons.save),
                      onPressed: () {},
                      child: const Text('Save file'),
                    ),
                    SubmenuButton(
                      leadingIcon: const Icon(Icons.share),
                      menuChildren: [
                        MenuItemButton(
                          leadingIcon: const Icon(Icons.email),
                          onPressed: () {},
                          child: const Text('Share via Email'),
                        ),
                        MenuItemButton(
                          leadingIcon: const Icon(Icons.message),
                          onPressed: () {},
                          child: const Text('Share via Message'),
                        ),
                      ],
                      child: const Text('Export & Share'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Navigation Bar & Navigation Rail Card
          _buildComponentCard(
            title: 'Layout Navigation (NavigationBar & NavigationRail)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('NavigationBar (Bottom Navigation):'),
                const SizedBox(height: 8.0),
                NavigationBar(
                  selectedIndex: _navBarIndex,
                  onDestinationSelected: (int index) {
                    setState(() {
                      _navBarIndex = index;
                    });
                  },
                  destinations: const <Widget>[
                    NavigationDestination(
                      selectedIcon: Icon(Icons.home),
                      icon: Icon(Icons.home_outlined),
                      label: 'Home',
                    ),
                    NavigationDestination(
                      selectedIcon: Icon(Icons.notifications),
                      icon: Icon(Icons.notifications_outlined),
                      label: 'Notifications',
                    ),
                    NavigationDestination(
                      selectedIcon: Icon(Icons.person),
                      icon: Icon(Icons.person_outline),
                      label: 'Profile',
                    ),
                  ],
                ),
                const SizedBox(height: 24.0),
                const Text('NavigationRail (Side Navigation):'),
                const SizedBox(height: 8.0),
                SizedBox(
                  height: 200,
                  child: NavigationRail(
                    selectedIndex: _railIndex,
                    onDestinationSelected: (int index) {
                      setState(() {
                        _railIndex = index;
                      });
                    },
                    labelType: NavigationRailLabelType.selected,
                    destinations: const <NavigationRailDestination>[
                      NavigationRailDestination(
                        icon: Icon(Icons.favorite_border),
                        selectedIcon: Icon(Icons.favorite),
                        label: Text('Favorites'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.bookmark_border),
                        selectedIcon: Icon(Icons.bookmark),
                        label: Text('Bookmarks'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.star_border),
                        selectedIcon: Icon(Icons.star),
                        label: Text('Starred'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24.0),
                const Text('BottomAppBar (With Action Icons & Docked FAB):'),
                const SizedBox(height: 8.0),
                ClipRRect(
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
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          _buildComponentCard(
            title: 'Top App Bars (标题栏 - 四种规格)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Material 3 defines four types of Top App Bars. '
                  'Tap on any bar below to enter a dedicated full-screen scrolling demo and observe collapse/tint animations:\n'
                  '点击下方任意标题栏，可进入专属的上下滑动测试页，查看 M3 收缩与变色动效：',
                  style: TextStyle(fontSize: 13, fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 16.0),
                
                // 1. Center Aligned / Search
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SearchAppBarDemo()),
                    );
                  },
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12.0),
                      decoration: BoxDecoration(
                        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
                      ),
                      child: AppBar(
                        primary: false,
                        leading: const Icon(Icons.arrow_back),
                        title: const Text('Center-aligned (Tap to test scroll)'),
                        centerTitle: true,
                        actions: [IconButton(icon: const Icon(Icons.account_circle), onPressed: () {})],
                      ),
                    ),
                  ),
                ),
                
                // 2. Small
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SmallAppBarDemo()),
                    );
                  },
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12.0),
                      decoration: BoxDecoration(
                        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
                      ),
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
                ),

                // 3. Medium
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const MediumAppBarDemo()),
                    );
                  },
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12.0),
                      decoration: BoxDecoration(
                        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
                      ),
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
                ),

                // 4. Large
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LargeAppBarDemo()),
                    );
                  },
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
                      ),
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
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Alphabetical Index Bar Card
          _buildComponentCard(
            title: 'Index Bar (索引条 A-Z 侧边快速滑动)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Quick scroll index strip bar (alphabet sidebar list matching names):'),
                const SizedBox(height: 12.0),
                Container(
                  height: 250,
                  decoration: BoxDecoration(
                    border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Row(
                    children: [
                      // List of names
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
                                    backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                                    child: Text(letter),
                                  ),
                                  const SizedBox(width: 12.0),
                                  Text(
                                    isFirstOfLetter
                                        ? 'Contact Person ${letter}1'
                                        : 'Contact Person ${letter}2',
                                    style: const TextStyle(fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      
                      // Alphabet Index strip
                      Container(
                        width: 28,
                        color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: _alphabets.map((letter) {
                              final isSelected = _selectedLetter == letter;
                              return GestureDetector(
                                onTap: () => _scrollToLetter(letter),
                                child: Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    color: isSelected ? Theme.of(context).colorScheme.primary : Colors.transparent,
                                    shape: BoxShape.circle,
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    letter,
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: isSelected ? Theme.of(context).colorScheme.onPrimary : Theme.of(context).colorScheme.onSurface,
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
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComponentCard({required String title, required Widget child}) {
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
}
