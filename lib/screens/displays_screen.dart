import 'package:flutter/material.dart';

class DisplaysScreen extends StatefulWidget {
  const DisplaysScreen({super.key});

  @override
  State<DisplaysScreen> createState() => _DisplaysScreenState();
}

class _DisplaysScreenState extends State<DisplaysScreen> {
  bool _showBanner = false;
  final PageController _pageController = PageController();
  int _currentPageIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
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
            'Information Display & Feedback',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            'Cards hold content and actions. Badges, Progress Indicators, and Tooltips display state and information. Snackbars and Banners provide feedback.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24.0),

          // Banner Demo (if active)
          if (_showBanner)
            MaterialBanner(
              content: const Text('This is a Material 3 Banner. It displays important message and requires user action to dismiss.'),
              leading: const CircleAvatar(child: Icon(Icons.info_outline)),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    setState(() {
                      _showBanner = false;
                    });
                  },
                  child: const Text('DISMISS'),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text('LEARN MORE'),
                ),
              ],
            ),
          if (_showBanner) const SizedBox(height: 16.0),

          // Cards Card
          _buildComponentCard(
            title: 'Cards',
            child: GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 1,
              crossAxisSpacing: 12.0,
              mainAxisSpacing: 12.0,
              childAspectRatio: 1.5,
              children: [
                // Elevated Card
                Card(
                  elevation: 2, // Standard M3 elevated card
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Elevated Card',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8.0),
                        const Text('Has a subtle drop shadow and a container matching light/dark colors.'),
                      ],
                    ),
                  ),
                ),
                // Filled Card
                Card(
                  elevation: 0,
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Filled Card',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8.0),
                        const Text('Uses a filled background color instead of shadow elevation.'),
                      ],
                    ),
                  ),
                ),
                // Outlined Card
                Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    borderRadius: const BorderRadius.all(Radius.circular(12)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Outlined Card',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8.0),
                        const Text('Defined by a boundary outline without filled surface color or shadow.'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Badges & Tooltips
          _buildComponentCard(
            title: 'Badges & Tooltips',
            child: Wrap(
              spacing: 32.0,
              runSpacing: 16.0,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Small Badge: '),
                    const SizedBox(width: 8.0),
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
                    const Text('Large Badge: '),
                    const SizedBox(width: 8.0),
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
                    const Text('Tooltip (Long press icon): '),
                    const SizedBox(width: 8.0),
                    Tooltip(
                      message: 'Settings and preferences',
                      child: IconButton(
                        icon: const Icon(Icons.settings),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Progress Indicators
          _buildComponentCard(
            title: 'Progress Indicators',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Circular Progress (Indeterminate & Determinate):'),
                const SizedBox(height: 16.0),
                const Row(
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(width: 24.0),
                    CircularProgressIndicator(value: 0.7),
                    SizedBox(width: 8.0),
                    Text('70%'),
                  ],
                ),
                const SizedBox(height: 24.0),
                const Text('Linear Progress (Indeterminate & Determinate):'),
                const SizedBox(height: 16.0),
                const LinearProgressIndicator(),
                const SizedBox(height: 16.0),
                const LinearProgressIndicator(value: 0.4),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Feedback Trigger Buttons
          _buildComponentCard(
            title: 'Feedback (Snackbars & Banners)',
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
                        action: SnackBarAction(
                          label: 'UNDO',
                          onPressed: () {},
                        ),
                      ),
                    );
                  },
                  child: const Text('Show Snackbar'),
                ),
                OutlinedButton(
                  onPressed: () {
                    setState(() {
                      _showBanner = !_showBanner;
                    });
                  },
                  child: Text(_showBanner ? 'Hide Banner' : 'Show Banner'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Lists & Subheaders Card
          _buildComponentCard(
            title: 'Lists & Subheaders (列表和小标题)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Text(
                    'Subheader: Settings Group 1',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.wifi),
                  title: const Text('1-Line ListTile'),
                  trailing: Switch(value: true, onChanged: (v) {}),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.bluetooth),
                  title: const Text('2-Line ListTile'),
                  subtitle: const Text('Secondary explanatory subtitle text'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
                const Divider(),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Text(
                    'Subheader: Advanced Info Group 2',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
                ListTile(
                  leading: const CircleAvatar(child: Text('M3')),
                  title: const Text('3-Line ListTile'),
                  subtitle: const Text(
                    'This is a longer subtitle description that spans two lines to show M3 list item layout rules.',
                  ),
                  isThreeLine: true,
                  trailing: Checkbox(value: false, onChanged: (v) {}),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Scrollbar Card
          _buildComponentCard(
            title: 'Scrollbars (滚动条)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('A scrollable container wrapped with an explicit, styled Scrollbar:'),
                const SizedBox(height: 12.0),
                Container(
                  height: 150,
                  decoration: BoxDecoration(
                    border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Scrollbar(
                    thumbVisibility: true,
                    thickness: 8.0,
                    radius: const Radius.circular(4.0),
                    child: ListView.builder(
                      itemCount: 20,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text('Scrollable Item #${index + 1}'),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Page Indicator Card
          _buildComponentCard(
            title: 'Page Indicators (页面指示器)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('A PageView linked to interactive Carousel Indicator Dots:'),
                const SizedBox(height: 12.0),
                SizedBox(
                  height: 120,
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (int index) {
                      setState(() {
                        _currentPageIndex = index;
                      });
                    },
                    children: [
                      Container(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        alignment: Alignment.center,
                        child: Text(
                          'Slide Page 1',
                          style: TextStyle(color: Theme.of(context).colorScheme.onPrimaryContainer),
                        ),
                      ),
                      Container(
                        color: Theme.of(context).colorScheme.secondaryContainer,
                        alignment: Alignment.center,
                        child: Text(
                          'Slide Page 2',
                          style: TextStyle(color: Theme.of(context).colorScheme.onSecondaryContainer),
                        ),
                      ),
                      Container(
                        color: Theme.of(context).colorScheme.tertiaryContainer,
                        alignment: Alignment.center,
                        child: Text(
                          'Slide Page 3',
                          style: TextStyle(color: Theme.of(context).colorScheme.onTertiaryContainer),
                        ),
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
                        _pageController.animateToPage(
                          index,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4.0),
                        height: 8.0,
                        width: isSelected ? 24.0 : 8.0,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.onSurfaceVariant.withOpacity(0.3),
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
