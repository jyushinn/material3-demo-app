import 'package:flutter/material.dart';
import '../widgets/app_expressive_menu.dart';

class InputsScreen extends StatelessWidget {
  const InputsScreen({super.key});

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
                InputsScreenNewOS(),
                InputsScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class InputsScreenNewOS extends StatefulWidget {
  const InputsScreenNewOS({super.key});

  @override
  State<InputsScreenNewOS> createState() => _InputsScreenNewOSState();
}

class _InputsScreenNewOSState extends State<InputsScreenNewOS> {
  // Chips States
  bool _filter1Selected = false;
  bool _filter2Selected = true;
  bool _filter3Selected = false;

  // Text Controllers
  final TextEditingController _textController1 = TextEditingController();
  final TextEditingController _textController2 = TextEditingController();
  final TextEditingController _textController3 = TextEditingController();
  final TextEditingController _multiLineController = TextEditingController();

  bool _obscurePassword = true;
  String? _selectedCategory = 'Engineering';

  @override
  void dispose() {
    _textController1.dispose();
    _textController2.dispose();
    _textController3.dispose();
    _multiLineController.dispose();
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
            'Inputs & Chips',
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            'Text fields allow users to enter text into a UI. Chips are compact elements that represent an input, attribute, or action.',
            style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24.0),

          // 1. Text Fields Card
          _buildComponentCard(
            title: 'Text Fields (Filled, Outlined, Dense, Password, Multi-line)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Filled style (Default for M3):'),
                const SizedBox(height: 8.0),
                TextField(
                  controller: _textController1,
                  decoration: const InputDecoration(
                    filled: true,
                    labelText: 'Full Name',
                    helperText: 'Enter your given and family name',
                    prefixIcon: Icon(Icons.person),
                    suffixIcon: Icon(Icons.clear),
                  ),
                ),
                const SizedBox(height: 20.0),
                const Text('Outlined style:'),
                const SizedBox(height: 8.0),
                TextField(
                  controller: _textController2,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Work Email',
                    hintText: 'user@company.com',
                    prefixIcon: Icon(Icons.email),
                    suffixText: '@company.com',
                  ),
                ),
                const SizedBox(height: 20.0),
                const Text('Password Obscure with Visibility Toggle:'),
                const SizedBox(height: 8.0),
                TextField(
                  controller: _textController3,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    labelText: 'Password',
                    helperText: 'At least 8 characters including numbers',
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(_obscurePassword ? Icons.visibility : Icons.visibility_off),
                      onPressed: () {
                        setState(() => _obscurePassword = !_obscurePassword);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20.0),
                const Text('Multi-line Text Area (3 Rows):'),
                const SizedBox(height: 8.0),
                TextField(
                  controller: _multiLineController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Project Description',
                    hintText: 'Enter detailed scope...',
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 20.0),
                const Text('Disabled Text Fields:'),
                const SizedBox(height: 8.0),
                const Wrap(
                  spacing: 16.0,
                  runSpacing: 16.0,
                  children: [
                    SizedBox(
                      width: 260,
                      child: TextField(
                        enabled: false,
                        decoration: InputDecoration(
                          filled: true,
                          labelText: 'Disabled Filled',
                          prefixIcon: Icon(Icons.block),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 260,
                      child: TextField(
                        enabled: false,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'Disabled Outlined',
                          prefixIcon: Icon(Icons.block),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // 2. Dropdown Menu Card
          _buildComponentCard(
            title: 'Native M3 DropdownMenu',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'M3 DropdownMenu component supporting leading icons, search filtering, and custom width:',
                  style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 12.0),
                AppExpressiveDropdownMenu<String>(
                  initialSelection: _selectedCategory,
                  leadingIcon: const Icon(Icons.category),
                  label: const Text('Department Category'),
                  onSelected: (String? val) {
                    setState(() => _selectedCategory = val);
                  },
                  dropdownMenuEntries: const [
                    DropdownMenuEntry(value: 'Engineering', label: 'Engineering & Architecture', leadingIcon: Icon(Icons.build)),
                    DropdownMenuEntry(value: 'Design', label: 'UX / UI Product Design', leadingIcon: Icon(Icons.palette)),
                    DropdownMenuEntry(value: 'Marketing', label: 'Growth & Brand Marketing', leadingIcon: Icon(Icons.campaign)),
                    DropdownMenuEntry(value: 'Finance', label: 'Finance & Treasury Ops', leadingIcon: Icon(Icons.attach_money)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // 3. Chips Card
          _buildComponentCard(
            title: 'Chips (Assist, Filter, Choice, Input, Suggestion)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Assist Chips (Action triggers):'),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 8.0,
                  children: [
                    ActionChip(
                      onPressed: () {},
                      avatar: const Icon(Icons.event),
                      label: const Text('Add to Calendar'),
                    ),
                    ActionChip(
                      onPressed: () {},
                      avatar: const Icon(Icons.map),
                      label: const Text('Get Directions'),
                    ),
                    const ActionChip(
                      onPressed: null,
                      avatar: Icon(Icons.block),
                      label: Text('Disabled Action'),
                    ),
                  ],
                ),
                const Divider(height: 32.0),
                const Text('Filter Chips (Multi-selection):'),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 8.0,
                  children: [
                    FilterChip(
                      label: const Text('Fast Delivery'),
                      selected: _filter1Selected,
                      onSelected: (bool value) {
                        setState(() => _filter1Selected = value);
                      },
                    ),
                    FilterChip(
                      label: const Text('Top Rated'),
                      selected: _filter2Selected,
                      onSelected: (bool value) {
                        setState(() => _filter2Selected = value);
                      },
                    ),
                    FilterChip(
                      label: const Text('Discounts'),
                      selected: _filter3Selected,
                      onSelected: (bool value) {
                        setState(() => _filter3Selected = value);
                      },
                    ),
                  ],
                ),
                const Divider(height: 32.0),
                const Text('Input Chips (Removable tags/people):'),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 8.0,
                  children: [
                    InputChip(
                      label: const Text('John Doe'),
                      avatar: const CircleAvatar(child: Text('JD')),
                      onDeleted: () {},
                      onPressed: () {},
                    ),
                    InputChip(
                      label: const Text('Flutter M3 Spec'),
                      onDeleted: () {},
                      onPressed: () {},
                    ),
                  ],
                ),
                const Divider(height: 32.0),
                const Text('Suggestion Chips (Predictive prompts):'),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 8.0,
                  children: [
                    ActionChip(
                      onPressed: () {},
                      label: const Text('Yes, please'),
                    ),
                    ActionChip(
                      onPressed: () {},
                      label: const Text('Maybe later'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // 4. Search Banner Card
          _buildComponentCard(
            title: 'Search Components (Dedicated Tab Available)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, size: 18, color: colorScheme.onPrimaryContainer),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'For full interactive search testing, open the dedicated "Search & M3 Search" tab in the left drawer.',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16.0),
                const SearchBar(
                  leading: Icon(Icons.search),
                  hintText: 'Search in baseline mode...',
                ),
                const SizedBox(height: 24.0),
                const _ContainedSearchView(),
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

class InputsScreenMaterial extends StatefulWidget {
  const InputsScreenMaterial({super.key});

  @override
  State<InputsScreenMaterial> createState() => _InputsScreenMaterialState();
}

class _InputsScreenMaterialState extends State<InputsScreenMaterial> {
  // Chips States
  bool _filter1Selected = false;
  bool _filter2Selected = true;
  bool _filter3Selected = false;

  // Text Controllers
  final TextEditingController _textController1 = TextEditingController();
  final TextEditingController _textController2 = TextEditingController();
  final TextEditingController _textController3 = TextEditingController();
  final TextEditingController _multiLineController = TextEditingController();

  bool _obscurePassword = true;
  String? _selectedCategory = 'Engineering';

  @override
  void dispose() {
    _textController1.dispose();
    _textController2.dispose();
    _textController3.dispose();
    _multiLineController.dispose();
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
            'Inputs & Chips',
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            'Text fields allow users to enter text into a UI. Chips are compact elements that represent an input, attribute, or action.',
            style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24.0),

          // 1. Text Fields Card
          _buildComponentCard(
            title: 'Text Fields (Filled, Outlined, Dense, Password, Multi-line)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Filled style (Default for M3):'),
                const SizedBox(height: 8.0),
                TextField(
                  controller: _textController1,
                  decoration: const InputDecoration(
                    filled: true,
                    labelText: 'Full Name',
                    helperText: 'Enter your given and family name',
                    prefixIcon: Icon(Icons.person),
                    suffixIcon: Icon(Icons.clear),
                  ),
                ),
                const SizedBox(height: 20.0),
                const Text('Outlined style:'),
                const SizedBox(height: 8.0),
                TextField(
                  controller: _textController2,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Work Email',
                    hintText: 'user@company.com',
                    prefixIcon: Icon(Icons.email),
                    suffixText: '@company.com',
                  ),
                ),
                const SizedBox(height: 20.0),
                const Text('Password Obscure with Visibility Toggle:'),
                const SizedBox(height: 8.0),
                TextField(
                  controller: _textController3,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    labelText: 'Password',
                    helperText: 'At least 8 characters including numbers',
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(_obscurePassword ? Icons.visibility : Icons.visibility_off),
                      onPressed: () {
                        setState(() => _obscurePassword = !_obscurePassword);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20.0),
                const Text('Multi-line Text Area (3 Rows):'),
                const SizedBox(height: 8.0),
                TextField(
                  controller: _multiLineController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Project Description',
                    hintText: 'Enter detailed scope...',
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 20.0),
                const Text('Disabled Text Fields:'),
                const SizedBox(height: 8.0),
                const Wrap(
                  spacing: 16.0,
                  runSpacing: 16.0,
                  children: [
                    SizedBox(
                      width: 260,
                      child: TextField(
                        enabled: false,
                        decoration: InputDecoration(
                          filled: true,
                          labelText: 'Disabled Filled',
                          prefixIcon: Icon(Icons.block),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 260,
                      child: TextField(
                        enabled: false,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'Disabled Outlined',
                          prefixIcon: Icon(Icons.block),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // 2. Dropdown Menu Card
          _buildComponentCard(
            title: 'Native M3 DropdownMenu',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'M3 DropdownMenu component supporting leading icons, search filtering, and custom width:',
                  style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 12.0),
                AppExpressiveDropdownMenu<String>(
                  initialSelection: _selectedCategory,
                  leadingIcon: const Icon(Icons.category),
                  label: const Text('Department Category'),
                  onSelected: (String? val) {
                    setState(() => _selectedCategory = val);
                  },
                  dropdownMenuEntries: const [
                    DropdownMenuEntry(value: 'Engineering', label: 'Engineering & Architecture', leadingIcon: Icon(Icons.build)),
                    DropdownMenuEntry(value: 'Design', label: 'UX / UI Product Design', leadingIcon: Icon(Icons.palette)),
                    DropdownMenuEntry(value: 'Marketing', label: 'Growth & Brand Marketing', leadingIcon: Icon(Icons.campaign)),
                    DropdownMenuEntry(value: 'Finance', label: 'Finance & Treasury Ops', leadingIcon: Icon(Icons.attach_money)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // 3. Chips Card
          _buildComponentCard(
            title: 'Chips (Assist, Filter, Choice, Input, Suggestion)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Assist Chips (Action triggers):'),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 8.0,
                  children: [
                    ActionChip(
                      onPressed: () {},
                      avatar: const Icon(Icons.event),
                      label: const Text('Add to Calendar'),
                    ),
                    ActionChip(
                      onPressed: () {},
                      avatar: const Icon(Icons.map),
                      label: const Text('Get Directions'),
                    ),
                    const ActionChip(
                      onPressed: null,
                      avatar: Icon(Icons.block),
                      label: Text('Disabled Action'),
                    ),
                  ],
                ),
                const Divider(height: 32.0),
                const Text('Filter Chips (Multi-selection):'),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 8.0,
                  children: [
                    FilterChip(
                      label: const Text('Fast Delivery'),
                      selected: _filter1Selected,
                      onSelected: (bool value) {
                        setState(() => _filter1Selected = value);
                      },
                    ),
                    FilterChip(
                      label: const Text('Top Rated'),
                      selected: _filter2Selected,
                      onSelected: (bool value) {
                        setState(() => _filter2Selected = value);
                      },
                    ),
                    FilterChip(
                      label: const Text('Discounts'),
                      selected: _filter3Selected,
                      onSelected: (bool value) {
                        setState(() => _filter3Selected = value);
                      },
                    ),
                  ],
                ),
                const Divider(height: 32.0),
                const Text('Input Chips (Removable tags/people):'),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 8.0,
                  children: [
                    InputChip(
                      label: const Text('John Doe'),
                      avatar: const CircleAvatar(child: Text('JD')),
                      onDeleted: () {},
                      onPressed: () {},
                    ),
                    InputChip(
                      label: const Text('Flutter M3 Spec'),
                      onDeleted: () {},
                      onPressed: () {},
                    ),
                  ],
                ),
                const Divider(height: 32.0),
                const Text('Suggestion Chips (Predictive prompts):'),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 8.0,
                  children: [
                    ActionChip(
                      onPressed: () {},
                      label: const Text('Yes, please'),
                    ),
                    ActionChip(
                      onPressed: () {},
                      label: const Text('Maybe later'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // 4. Search Banner Card
          _buildComponentCard(
            title: 'Search Components (Dedicated Tab Available)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, size: 18, color: colorScheme.onPrimaryContainer),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'For full interactive search testing, open the dedicated "Search & M3 Search" tab in the left drawer.',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16.0),
                const SearchBar(
                  leading: Icon(Icons.search),
                  hintText: 'Search in baseline mode...',
                ),
                const SizedBox(height: 24.0),
                const _ContainedSearchView(),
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

class _ContainedSearchView extends StatefulWidget {
  const _ContainedSearchView();

  @override
  State<_ContainedSearchView> createState() => _ContainedSearchViewState();
}

class _ContainedSearchViewState extends State<_ContainedSearchView> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  static const List<_SuggestionItem> _suggestions = [
    _SuggestionItem(Icons.play_circle_outline, 'Animations'),
    _SuggestionItem(Icons.location_on_outlined, 'Munich'),
    _SuggestionItem(Icons.calendar_today_outlined, 'One year ago'),
    _SuggestionItem(Icons.history, 'Peanut'),
  ];

  List<_SuggestionItem> _filteredSuggestions = _suggestions;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onQueryChanged);
  }

  void _onQueryChanged() {
    final query = _controller.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredSuggestions = _suggestions;
      } else {
        _filteredSuggestions = _suggestions
            .where((s) => s.label.toLowerCase().contains(query))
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
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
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
                      hintText: 'Search your library',
                      hintStyle: textTheme.bodyLarge?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 0,
                        vertical: 8.0,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.mic_outlined),
                  onPressed: () {},
                  tooltip: 'Voice search',
                ),
              ],
            ),
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: colorScheme.outlineVariant.withValues(alpha: 0.5),
          ),
          Column(
            children: _filteredSuggestions.map((suggestion) {
              return ListTile(
                leading: Icon(
                  suggestion.icon,
                  color: colorScheme.onSurfaceVariant,
                ),
                title: Text(
                  suggestion.label,
                  style: textTheme.bodyLarge,
                ),
                dense: true,
                onTap: () {
                  setState(() {
                    _controller.text = suggestion.label;
                  });
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _SuggestionItem {
  final IconData icon;
  final String label;
  const _SuggestionItem(this.icon, this.label);
}
