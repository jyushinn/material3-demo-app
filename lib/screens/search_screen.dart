import 'package:flutter/material.dart';

/// Dedicated screen for testing Material 3 and M3 Expressive Search capabilities.
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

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
                SearchScreenNewOS(),
                SearchScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SearchScreenNewOS extends StatefulWidget {
  const SearchScreenNewOS({super.key});

  @override
  State<SearchScreenNewOS> createState() => _SearchScreenNewOSState();
}

class _SearchScreenNewOSState extends State<SearchScreenNewOS> {
  // Search state for Interactive Filter Demo
  final TextEditingController _filterSearchController = TextEditingController();
  String _selectedCategory = 'All';
  bool _onlyFavorites = false;

  final List<Map<String, String>> _allItems = const [
    {'title': 'Material 3 Expressive Guidelines', 'category': 'Docs', 'fav': 'true'},
    {'title': 'Button Groups Overview & Spec', 'category': 'Components', 'fav': 'true'},
    {'title': 'Dynamic Color Extraction API', 'category': 'Theming', 'fav': 'false'},
    {'title': 'Adaptive Window Size Classes', 'category': 'Layout', 'fav': 'true'},
    {'title': 'Figma Design to Code MCP Plugin', 'category': 'Tools', 'fav': 'false'},
    {'title': 'Contained Search Surface Container', 'category': 'Components', 'fav': 'true'},
    {'title': 'Segmented & Split Buttons', 'category': 'Components', 'fav': 'false'},
  ];

  @override
  void dispose() {
    _filterSearchController.dispose();
    super.dispose();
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
          Text(
            'Search & Expressive Search',
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            'Search allows users to enter a keyword or phrase to find relevant content. M3 offers Baseline Floating SearchBar, Fullscreen Search View, and M3 Expressive Contained Search.',
            style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24.0),

          // 1. M3 Expressive Contained Search Card
          _buildCard(
            title: '1. M3 Expressive Contained Search View (0 Elevation Inline Container)',
            subtitle: 'Embedded inside a surface container with 28dp corners, back action, mic icon, and inline live suggestions.',
            child: const _ContainedSearchViewDemo(),
          ),
          const SizedBox(height: 16.0),

          // 2. M3 Spec Search Views: Docked (Floating Window) vs Fullscreen
          _buildCard(
            title: '2. M3 Spec Search Views: Docked (浮窗) vs Fullscreen (全屏)',
            subtitle: 'According to M3 spec, search views adapt into Docked (floating dropdown panel below SearchBar) or Full-screen (full-page takeover).',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // A. Docked Search View
                Text(
                  'A. Docked Search View (浮窗悬浮下拉视图 - isFullScreen: false):',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  'Anchors below the search bar, preserving desktop/tablet page context.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8.0),
                SearchAnchor(
                  isFullScreen: false,
                  builder: (BuildContext context, SearchController controller) {
                    return SearchBar(
                      controller: controller,
                      padding: const WidgetStatePropertyAll<EdgeInsets>(
                        EdgeInsets.symmetric(horizontal: 16.0),
                      ),
                      onTap: () {
                        controller.openView();
                      },
                      onChanged: (_) {
                        controller.openView();
                      },
                      leading: const Icon(Icons.search),
                      hintText: 'Tap to open Docked (浮窗) search view...',
                      trailing: const <Widget>[
                        Icon(Icons.unfold_more),
                      ],
                    );
                  },
                  suggestionsBuilder: (BuildContext context, SearchController controller) {
                    final String query = controller.text.toLowerCase();
                    final List<String> samples = [
                      'Docked Search View Spec',
                      'Button Groups Overview',
                      'Design to Code Figma MCP',
                      'Color Palette Extraction',
                      'Dialog Specs & Rules',
                    ];
                    return samples
                        .where((item) => item.toLowerCase().contains(query))
                        .map(
                          (item) => ListTile(
                            leading: const Icon(Icons.history),
                            title: Text(item),
                            subtitle: const Text('Docked floating suggestion'),
                            trailing: const Icon(Icons.north_west, size: 16),
                            onTap: () {
                              setState(() {
                                controller.closeView(item);
                              });
                            },
                          ),
                        );
                  },
                ),
                const SizedBox(height: 24.0),

                // B. Full-screen Search View
                Text(
                  'B. Full-screen Search View (全屏搜索页面 - isFullScreen: true):',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  'Expands to take over the entire screen with top search app bar and back button.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8.0),
                SearchAnchor(
                  isFullScreen: true,
                  builder: (BuildContext context, SearchController controller) {
                    return SearchBar(
                      controller: controller,
                      padding: const WidgetStatePropertyAll<EdgeInsets>(
                        EdgeInsets.symmetric(horizontal: 16.0),
                      ),
                      onTap: () {
                        controller.openView();
                      },
                      onChanged: (_) {
                        controller.openView();
                      },
                      leading: const Icon(Icons.search),
                      hintText: 'Tap to open Full-screen (全屏) search view...',
                      trailing: const <Widget>[
                        Icon(Icons.fullscreen),
                      ],
                    );
                  },
                  suggestionsBuilder: (BuildContext context, SearchController controller) {
                    final String query = controller.text.toLowerCase();
                    final List<String> samples = [
                      'Full-screen Search View Spec',
                      'Material 3 Expressive Guidelines',
                      'Adaptive Window Size Classes',
                      'Px vs Dp Ratio',
                      'Segmented & Split Buttons',
                    ];
                    return samples
                        .where((item) => item.toLowerCase().contains(query))
                        .map(
                          (item) => ListTile(
                            leading: const Icon(Icons.search),
                            title: Text(item),
                            subtitle: const Text('Fullscreen search item'),
                            trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                            onTap: () {
                              setState(() {
                                controller.closeView(item);
                              });
                            },
                          ),
                        );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // 3. Search with Filter Chips & Real-time Results Card
          _buildCard(
            title: '3. Filterable Real-time Search Demo',
            subtitle: 'Combine query inputs with filter chips to instantly query content.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _filterSearchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _filterSearchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _filterSearchController.clear();
                              setState(() {});
                            },
                          )
                        : null,
                    hintText: 'Filter documentation & tools...',
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(28.0),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12.0),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: FilterChip(
                          avatar: _onlyFavorites ? const Icon(Icons.star, size: 16) : null,
                          label: const Text('Favorites Only'),
                          selected: _onlyFavorites,
                          onSelected: (val) {
                            setState(() => _onlyFavorites = val);
                          },
                        ),
                      ),
                      ...['All', 'Components', 'Docs', 'Theming', 'Layout', 'Tools'].map((cat) {
                        final isSelected = _selectedCategory == cat;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: ChoiceChip(
                            label: Text(cat),
                            selected: isSelected,
                            onSelected: (val) {
                              if (val) setState(() => _selectedCategory = cat);
                            },
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                const Divider(height: 24.0),
                ..._getFilteredResults().map((item) {
                  return ListTile(
                    leading: Icon(
                      item['category'] == 'Components'
                          ? Icons.smart_button
                          : item['category'] == 'Docs'
                              ? Icons.description
                              : item['category'] == 'Theming'
                                  ? Icons.palette
                                  : item['category'] == 'Layout'
                                      ? Icons.space_dashboard
                                      : Icons.build,
                      color: colorScheme.primary,
                    ),
                    title: Text(item['title']!),
                    subtitle: Text('Category: ${item['category']}'),
                    trailing: Icon(
                      item['fav'] == 'true' ? Icons.star : Icons.star_border,
                      color: item['fav'] == 'true' ? Colors.amber : colorScheme.onSurfaceVariant,
                    ),
                  );
                }),
                if (_getFilteredResults().isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Center(
                      child: Text(
                        'No matching search results found.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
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

  List<Map<String, String>> _getFilteredResults() {
    final query = _filterSearchController.text.toLowerCase().trim();
    return _allItems.where((item) {
      final matchesCategory = _selectedCategory == 'All' || item['category'] == _selectedCategory;
      final matchesFav = !_onlyFavorites || item['fav'] == 'true';
      final matchesQuery = query.isEmpty || item['title']!.toLowerCase().contains(query);
      return matchesCategory && matchesFav && matchesQuery;
    }).toList();
  }

  Widget _buildCard({
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: Theme.of(context).colorScheme.outlineVariant,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(16)),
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
            const SizedBox(height: 4.0),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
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

class SearchScreenMaterial extends StatefulWidget {
  const SearchScreenMaterial({super.key});

  @override
  State<SearchScreenMaterial> createState() => _SearchScreenMaterialState();
}

class _SearchScreenMaterialState extends State<SearchScreenMaterial> {
  // Search state for Interactive Filter Demo
  final TextEditingController _filterSearchController = TextEditingController();
  String _selectedCategory = 'All';
  bool _onlyFavorites = false;

  final List<Map<String, String>> _allItems = const [
    {'title': 'Material 3 Expressive Guidelines', 'category': 'Docs', 'fav': 'true'},
    {'title': 'Button Groups Overview & Spec', 'category': 'Components', 'fav': 'true'},
    {'title': 'Dynamic Color Extraction API', 'category': 'Theming', 'fav': 'false'},
    {'title': 'Adaptive Window Size Classes', 'category': 'Layout', 'fav': 'true'},
    {'title': 'Figma Design to Code MCP Plugin', 'category': 'Tools', 'fav': 'false'},
    {'title': 'Contained Search Surface Container', 'category': 'Components', 'fav': 'true'},
    {'title': 'Segmented & Split Buttons', 'category': 'Components', 'fav': 'false'},
  ];

  @override
  void dispose() {
    _filterSearchController.dispose();
    super.dispose();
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
          Text(
            'Search & Expressive Search',
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            'Search allows users to enter a keyword or phrase to find relevant content. M3 offers Baseline Floating SearchBar, Fullscreen Search View, and M3 Expressive Contained Search.',
            style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24.0),

          // 1. M3 Expressive Contained Search Card
          _buildCard(
            title: '1. M3 Expressive Contained Search View (0 Elevation Inline Container)',
            subtitle: 'Embedded inside a surface container with 28dp corners, back action, mic icon, and inline live suggestions.',
            child: const _ContainedSearchViewDemo(),
          ),
          const SizedBox(height: 16.0),

          // 2. M3 Spec Search Views: Docked (Floating Window) vs Fullscreen
          _buildCard(
            title: '2. M3 Spec Search Views: Docked (浮窗) vs Fullscreen (全屏)',
            subtitle: 'According to M3 spec, search views adapt into Docked (floating dropdown panel below SearchBar) or Full-screen (full-page takeover).',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // A. Docked Search View
                Text(
                  'A. Docked Search View (浮窗悬浮下拉视图 - isFullScreen: false):',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  'Anchors below the search bar, preserving desktop/tablet page context.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8.0),
                SearchAnchor(
                  isFullScreen: false,
                  builder: (BuildContext context, SearchController controller) {
                    return SearchBar(
                      controller: controller,
                      padding: const WidgetStatePropertyAll<EdgeInsets>(
                        EdgeInsets.symmetric(horizontal: 16.0),
                      ),
                      onTap: () {
                        controller.openView();
                      },
                      onChanged: (_) {
                        controller.openView();
                      },
                      leading: const Icon(Icons.search),
                      hintText: 'Tap to open Docked (浮窗) search view...',
                      trailing: const <Widget>[
                        Icon(Icons.unfold_more),
                      ],
                    );
                  },
                  suggestionsBuilder: (BuildContext context, SearchController controller) {
                    final String query = controller.text.toLowerCase();
                    final List<String> samples = [
                      'Docked Search View Spec',
                      'Button Groups Overview',
                      'Design to Code Figma MCP',
                      'Color Palette Extraction',
                      'Dialog Specs & Rules',
                    ];
                    return samples
                        .where((item) => item.toLowerCase().contains(query))
                        .map(
                          (item) => ListTile(
                            leading: const Icon(Icons.history),
                            title: Text(item),
                            subtitle: const Text('Docked floating suggestion'),
                            trailing: const Icon(Icons.north_west, size: 16),
                            onTap: () {
                              setState(() {
                                controller.closeView(item);
                              });
                            },
                          ),
                        );
                  },
                ),
                const SizedBox(height: 24.0),

                // B. Full-screen Search View
                Text(
                  'B. Full-screen Search View (全屏搜索页面 - isFullScreen: true):',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  'Expands to take over the entire screen with top search app bar and back button.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8.0),
                SearchAnchor(
                  isFullScreen: true,
                  builder: (BuildContext context, SearchController controller) {
                    return SearchBar(
                      controller: controller,
                      padding: const WidgetStatePropertyAll<EdgeInsets>(
                        EdgeInsets.symmetric(horizontal: 16.0),
                      ),
                      onTap: () {
                        controller.openView();
                      },
                      onChanged: (_) {
                        controller.openView();
                      },
                      leading: const Icon(Icons.search),
                      hintText: 'Tap to open Full-screen (全屏) search view...',
                      trailing: const <Widget>[
                        Icon(Icons.fullscreen),
                      ],
                    );
                  },
                  suggestionsBuilder: (BuildContext context, SearchController controller) {
                    final String query = controller.text.toLowerCase();
                    final List<String> samples = [
                      'Full-screen Search View Spec',
                      'Material 3 Expressive Guidelines',
                      'Adaptive Window Size Classes',
                      'Px vs Dp Ratio',
                      'Segmented & Split Buttons',
                    ];
                    return samples
                        .where((item) => item.toLowerCase().contains(query))
                        .map(
                          (item) => ListTile(
                            leading: const Icon(Icons.search),
                            title: Text(item),
                            subtitle: const Text('Fullscreen search item'),
                            trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                            onTap: () {
                              setState(() {
                                controller.closeView(item);
                              });
                            },
                          ),
                        );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // 3. Search with Filter Chips & Real-time Results Card
          _buildCard(
            title: '3. Filterable Real-time Search Demo',
            subtitle: 'Combine query inputs with filter chips to instantly query content.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _filterSearchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _filterSearchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _filterSearchController.clear();
                              setState(() {});
                            },
                          )
                        : null,
                    hintText: 'Filter documentation & tools...',
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(28.0),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12.0),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: FilterChip(
                          avatar: _onlyFavorites ? const Icon(Icons.star, size: 16) : null,
                          label: const Text('Favorites Only'),
                          selected: _onlyFavorites,
                          onSelected: (val) {
                            setState(() => _onlyFavorites = val);
                          },
                        ),
                      ),
                      ...['All', 'Components', 'Docs', 'Theming', 'Layout', 'Tools'].map((cat) {
                        final isSelected = _selectedCategory == cat;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: ChoiceChip(
                            label: Text(cat),
                            selected: isSelected,
                            onSelected: (val) {
                              if (val) setState(() => _selectedCategory = cat);
                            },
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                const Divider(height: 24.0),
                ..._getFilteredResults().map((item) {
                  return ListTile(
                    leading: Icon(
                      item['category'] == 'Components'
                          ? Icons.smart_button
                          : item['category'] == 'Docs'
                              ? Icons.description
                              : item['category'] == 'Theming'
                                  ? Icons.palette
                                  : item['category'] == 'Layout'
                                      ? Icons.space_dashboard
                                      : Icons.build,
                      color: colorScheme.primary,
                    ),
                    title: Text(item['title']!),
                    subtitle: Text('Category: ${item['category']}'),
                    trailing: Icon(
                      item['fav'] == 'true' ? Icons.star : Icons.star_border,
                      color: item['fav'] == 'true' ? Colors.amber : colorScheme.onSurfaceVariant,
                    ),
                  );
                }),
                if (_getFilteredResults().isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Center(
                      child: Text(
                        'No matching search results found.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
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

  List<Map<String, String>> _getFilteredResults() {
    final query = _filterSearchController.text.toLowerCase().trim();
    return _allItems.where((item) {
      final matchesCategory = _selectedCategory == 'All' || item['category'] == _selectedCategory;
      final matchesFav = !_onlyFavorites || item['fav'] == 'true';
      final matchesQuery = query.isEmpty || item['title']!.toLowerCase().contains(query);
      return matchesCategory && matchesFav && matchesQuery;
    }).toList();
  }

  Widget _buildCard({
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: Theme.of(context).colorScheme.outlineVariant,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(16)),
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
            const SizedBox(height: 4.0),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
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

class _ContainedSearchViewDemo extends StatefulWidget {
  const _ContainedSearchViewDemo();

  @override
  State<_ContainedSearchViewDemo> createState() => _ContainedSearchViewDemoState();
}

class _ContainedSearchViewDemoState extends State<_ContainedSearchViewDemo> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  static const List<Map<String, dynamic>> _suggestions = [
    {'icon': Icons.smart_button_outlined, 'label': 'Button Groups Overview'},
    {'icon': Icons.integration_instructions_outlined, 'label': 'Figma Design to Code'},
    {'icon': Icons.palette_outlined, 'label': 'Material 3 Seed Theme'},
    {'icon': Icons.location_on_outlined, 'label': 'M3 Layout Breakpoints'},
    {'icon': Icons.history, 'label': 'Dialog Specs Node 60858:4804'},
  ];

  List<Map<String, dynamic>> _filtered = _suggestions;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onQueryChanged);
  }

  void _onQueryChanged() {
    final q = _controller.text.toLowerCase();
    setState(() {
      if (q.isEmpty) {
        _filtered = _suggestions;
      } else {
        _filtered = _suggestions
            .where((s) => (s['label'] as String).toLowerCase().contains(q))
            .toList();
      }
    });
  }

  @override
  void dispose() {
    _controller.removeListener(_onQueryChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      type: MaterialType.card,
      color: colorScheme.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(28.0),
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 56.0,
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () {
                    _controller.clear();
                    _focusNode.unfocus();
                  },
                  tooltip: 'Back',
                ),
                Expanded(
                  child: TextField(
                    controller: _controller,
                    focusNode: _focusNode,
                    style: textTheme.bodyLarge,
                    decoration: InputDecoration(
                      hintText: 'Search components & guidelines...',
                      hintStyle: textTheme.bodyLarge?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                        vertical: 8.0,
                      ),
                    ),
                  ),
                ),
                if (_controller.text.isNotEmpty)
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => _controller.clear(),
                  ),
                IconButton(
                  icon: const Icon(Icons.mic_outlined),
                  onPressed: () {},
                  tooltip: 'Voice Search',
                ),
              ],
            ),
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: colorScheme.outlineVariant.withValues(alpha: 0.5),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            itemCount: _filtered.length,
            itemBuilder: (context, index) {
              final suggestion = _filtered[index];
              return ListTile(
                leading: Icon(
                  suggestion['icon'] as IconData,
                  color: colorScheme.onSurfaceVariant,
                ),
                title: Text(
                  suggestion['label'] as String,
                  style: textTheme.bodyMedium,
                ),
                dense: true,
                onTap: () {
                  _controller.text = suggestion['label'] as String;
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
