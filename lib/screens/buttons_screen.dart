import 'package:flutter/material.dart';
import 'package:m3e_core/m3e_core.dart';
import '../widgets/app_expressive_menu.dart';
import '../widgets/m3e_demo_widgets.dart';


class ButtonsScreen extends StatelessWidget {
  const ButtonsScreen({super.key});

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
                ButtonsScreenNewOS(),
                ButtonsScreenMaterial(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ButtonsScreenNewOS extends StatefulWidget {
  const ButtonsScreenNewOS({super.key});

  @override
  State<ButtonsScreenNewOS> createState() => _ButtonsScreenNewOSState();
}

class _ButtonsScreenNewOSState extends State<ButtonsScreenNewOS> {
  // States for Segmented Buttons
  String _singleSelected = 'day';
  final Set<String> _multiSelected = {'wifi'};

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Buttons',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            'Material 3 buttons help users take action. There are five common button types, plus FABs, icon buttons, and segmented buttons.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24.0),

          // Common Buttons Card
          _buildComponentCard(
            title: 'Common Buttons',
            child: Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Elevated'),
                ),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text('Elevated Icon'),
                ),
                FilledButton(
                  onPressed: () {},
                  child: const Text('Filled'),
                ),
                FilledButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share),
                  label: const Text('Filled Icon'),
                ),
                FilledButton.tonal(
                  onPressed: () {},
                  child: const Text('Filled Tonal'),
                ),
                FilledButton.tonalIcon(
                  onPressed: () {},
                  icon: const Icon(Icons.favorite),
                  label: const Text('Tonal Icon'),
                ),
                OutlinedButton(
                  onPressed: () {},
                  child: const Text('Outlined'),
                ),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.edit),
                  label: const Text('Outlined Icon'),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text('Text'),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.info),
                  label: const Text('Text Icon'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Button Sizes & Scale (XS to XL)
          _buildComponentCard(
            title: 'Button Sizes & Densities (XS to XL)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Material 3 defines 5 button size tiers: Extra Small (XS: 32dp), Small (S: 36dp), Medium (M: 40dp default), Large (L: 48dp), and Extra Large (XL: 56dp).',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 16.0),

                // Filled Buttons Sizes
                const Text('Filled Button Sizes (XS -> XL):'),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    FilledButton(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 32),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        textStyle: Theme.of(context).textTheme.labelSmall,
                      ),
                      onPressed: () {},
                      child: const Text('XS (32dp)'),
                    ),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 36),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        textStyle: Theme.of(context).textTheme.labelMedium,
                      ),
                      onPressed: () {},
                      child: const Text('Small (36dp)'),
                    ),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 40),
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        textStyle: Theme.of(context).textTheme.labelLarge,
                      ),
                      onPressed: () {},
                      child: const Text('Medium (40dp)'),
                    ),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 48),
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        textStyle: Theme.of(context).textTheme.titleSmall,
                      ),
                      onPressed: () {},
                      child: const Text('Large (48dp)'),
                    ),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 56),
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        textStyle: Theme.of(context).textTheme.titleMedium,
                      ),
                      onPressed: () {},
                      child: const Text('XL (56dp)'),
                    ),
                  ],
                ),
                const SizedBox(height: 20.0),

                // Outlined Buttons Sizes with Icons
                const Text('Outlined Button Sizes with Icons (XS -> XL):'),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 32),
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        iconSize: 16,
                        textStyle: Theme.of(context).textTheme.labelSmall,
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.star),
                      label: const Text('XS Star'),
                    ),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 36),
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        iconSize: 18,
                        textStyle: Theme.of(context).textTheme.labelMedium,
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.star),
                      label: const Text('Small Star'),
                    ),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 40),
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        iconSize: 20,
                        textStyle: Theme.of(context).textTheme.labelLarge,
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.star),
                      label: const Text('Medium Star'),
                    ),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 48),
                        padding: const EdgeInsets.symmetric(horizontal: 22),
                        iconSize: 24,
                        textStyle: Theme.of(context).textTheme.titleSmall,
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.star),
                      label: const Text('Large Star'),
                    ),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 56),
                        padding: const EdgeInsets.symmetric(horizontal: 26),
                        iconSize: 28,
                        textStyle: Theme.of(context).textTheme.titleMedium,
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.star),
                      label: const Text('XL Star'),
                    ),
                  ],
                ),
                const SizedBox(height: 20.0),

                // Icon Button Sizes
                const Text('Icon Button Sizes (Small 32dp, Medium 40dp, Large 48dp, XL 56dp):'),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    IconButton.filled(
                      style: IconButton.styleFrom(
                        minimumSize: const Size(32, 32),
                        iconSize: 16,
                        padding: EdgeInsets.zero,
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.favorite),
                      tooltip: 'Small (32dp)',
                    ),
                    IconButton.filled(
                      style: IconButton.styleFrom(
                        minimumSize: const Size(40, 40),
                        iconSize: 20,
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.favorite),
                      tooltip: 'Medium (40dp)',
                    ),
                    IconButton.filled(
                      style: IconButton.styleFrom(
                        minimumSize: const Size(48, 48),
                        iconSize: 24,
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.favorite),
                      tooltip: 'Large (48dp)',
                    ),
                    IconButton.filled(
                      style: IconButton.styleFrom(
                        minimumSize: const Size(56, 56),
                        iconSize: 28,
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.favorite),
                      tooltip: 'XL (56dp)',
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Floating Action Buttons (FABs)
          _buildComponentCard(
            title: 'Floating Action Buttons (FAB)',
            child: Wrap(
              spacing: 16.0,
              runSpacing: 16.0,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                FloatingActionButton.small(
                  onPressed: () {},
                  tooltip: 'Small FAB',
                  child: const Icon(Icons.add),
                ),
                FloatingActionButton(
                  onPressed: () {},
                  tooltip: 'Regular FAB',
                  child: const Icon(Icons.navigation),
                ),
                FloatingActionButton.large(
                  onPressed: () {},
                  tooltip: 'Large FAB',
                  child: const Icon(Icons.edit),
                ),
                FloatingActionButton.extended(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text('Extended FAB'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Icon Buttons
          _buildComponentCard(
            title: 'Icon Buttons',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Standard, Filled, Tonal, and Outlined icon buttons:'),
                const SizedBox(height: 12.0),
                Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.settings),
                      onPressed: () {},
                    ),
                    IconButton.filled(
                      icon: const Icon(Icons.settings),
                      onPressed: () {},
                    ),
                    IconButton.filledTonal(
                      icon: const Icon(Icons.settings),
                      onPressed: () {},
                    ),
                    IconButton.outlined(
                      icon: const Icon(Icons.settings),
                      onPressed: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 16.0),
                const Text('Disabled states:'),
                const SizedBox(height: 12.0),
                const Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  children: [
                    IconButton(
                      icon: Icon(Icons.settings),
                      onPressed: null,
                    ),
                    IconButton.filled(
                      icon: Icon(Icons.settings),
                      onPressed: null,
                    ),
                    IconButton.filledTonal(
                      icon: Icon(Icons.settings),
                      onPressed: null,
                    ),
                    IconButton.outlined(
                      icon: Icon(Icons.settings),
                      onPressed: null,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Segmented Buttons
          _buildComponentCard(
            title: 'Segmented Buttons',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Single Selection:'),
                const SizedBox(height: 8.0),
                SegmentedButton<String>(
                  segments: const <ButtonSegment<String>>[
                    ButtonSegment<String>(
                      value: 'day',
                      label: Text('Day'),
                      icon: Icon(Icons.calendar_view_day),
                    ),
                    ButtonSegment<String>(
                      value: 'week',
                      label: Text('Week'),
                      icon: Icon(Icons.calendar_view_week),
                    ),
                    ButtonSegment<String>(
                      value: 'month',
                      label: Text('Month'),
                      icon: Icon(Icons.calendar_view_month),
                    ),
                  ],
                  selected: <String>{_singleSelected},
                  onSelectionChanged: (Set<String> newSelection) {
                    setState(() {
                      _singleSelected = newSelection.first;
                    });
                  },
                ),
                const SizedBox(height: 20.0),
                const Text('Multi Selection:'),
                const SizedBox(height: 8.0),
                SegmentedButton<String>(
                  segments: const <ButtonSegment<String>>[
                    ButtonSegment<String>(
                      value: 'wifi',
                      label: Text('WiFi'),
                      icon: Icon(Icons.wifi),
                    ),
                    ButtonSegment<String>(
                      value: 'bluetooth',
                      label: Text('Bluetooth'),
                      icon: Icon(Icons.bluetooth),
                    ),
                    ButtonSegment<String>(
                      value: 'location',
                      label: Text('Location'),
                      icon: Icon(Icons.location_on),
                    ),
                  ],
                  selected: _multiSelected,
                  onSelectionChanged: (Set<String> newSelection) {
                    setState(() {
                      _multiSelected.clear();
                      _multiSelected.addAll(newSelection);
                    });
                  },
                  multiSelectionEnabled: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // M3 Button Groups (Spec Reference: https://m3.material.io/components/button-groups/overview)
          _buildComponentCard(
            title: 'Button Groups (M3 Specification Overview)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Button groups organize 2 or more related buttons together. They come in standard (spaced), connected (merged borders), split buttons, and segmented buttons.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 16.0),

                // 1. Standard Button Groups (Spaced)
                Text(
                  '1. Standard Spaced Button Group (8dp Gap):',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 8.0,
                  runSpacing: 8.0,
                  children: [
                    OutlinedButton(
                      onPressed: () {},
                      child: const Text('Cancel'),
                    ),
                    FilledButton.tonal(
                      onPressed: () {},
                      child: const Text('Save Draft'),
                    ),
                    FilledButton(
                      onPressed: () {},
                      child: const Text('Publish'),
                    ),
                  ],
                ),
                const SizedBox(height: 20.0),

                // 2. Connected Action Button Group
                Text(
                  '2. Connected Action Button Group (Merged Edges):',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  children: [
                    // Connected Outlined Action Group
                    _M3ConnectedButtonGroup(
                      children: [
                        OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.format_bold, size: 18),
                          label: const Text('Bold'),
                        ),
                        OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.format_italic, size: 18),
                          label: const Text('Italic'),
                        ),
                        OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.format_underlined, size: 18),
                          label: const Text('Underline'),
                        ),
                      ],
                    ),
                    // Connected Tonal Action Group
                    _M3ConnectedButtonGroup(
                      children: [
                        FilledButton.tonal(
                          onPressed: () {},
                          child: const Text('Prev'),
                        ),
                        FilledButton.tonal(
                          onPressed: () {},
                          child: const Text('Page 1 of 5'),
                        ),
                        FilledButton.tonal(
                          onPressed: () {},
                          child: const Text('Next'),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20.0),

                // 3. Split Buttons
                Text(
                  '3. Split Button (Filled, Tonal, Outlined, Elevated):',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  children: [
                    _M3SplitButton(
                      style: M3SplitButtonStyle.filled,
                      primaryLabel: 'Save Document',
                      primaryIcon: Icons.save,
                      onPrimaryPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Saved document!')),
                        );
                      },
                      menuItems: const [
                        PopupMenuItem(value: 'draft', child: Text('Save as Draft')),
                        PopupMenuItem(value: 'pdf', child: Text('Export to PDF')),
                        PopupMenuItem(value: 'cloud', child: Text('Sync to Cloud')),
                      ],
                      onMenuItemSelected: (val) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Selected action: $val')),
                        );
                      },
                    ),
                    _M3SplitButton(
                      style: M3SplitButtonStyle.tonal,
                      primaryLabel: 'Merge Pull Request',
                      primaryIcon: Icons.call_merge,
                      onPrimaryPressed: () {},
                      menuItems: const [
                        PopupMenuItem(value: 'squash', child: Text('Squash and merge')),
                        PopupMenuItem(value: 'rebase', child: Text('Rebase and merge')),
                      ],
                      onMenuItemSelected: (val) {},
                    ),
                    _M3SplitButton(
                      style: M3SplitButtonStyle.outlined,
                      primaryLabel: 'Export Data',
                      primaryIcon: Icons.download,
                      onPrimaryPressed: () {},
                      menuItems: const [
                        PopupMenuItem(value: 'csv', child: Text('Export CSV')),
                        PopupMenuItem(value: 'json', child: Text('Export JSON')),
                      ],
                      onMenuItemSelected: (val) {},
                    ),
                    _M3SplitButton(
                      style: M3SplitButtonStyle.elevated,
                      primaryLabel: 'Print File',
                      primaryIcon: Icons.print,
                      onPrimaryPressed: () {},
                      menuItems: const [
                        PopupMenuItem(value: 'preview', child: Text('Print Preview')),
                        PopupMenuItem(value: 'pdf', child: Text('Save to PDF')),
                      ],
                      onMenuItemSelected: (val) {},
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // M3 Expressive Tactile Buttons
          _buildComponentCard(
            title: 'M3 Expressive Tactile Buttons',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 16.0,
                  runSpacing: 16.0,
                  children: [
                    M3EFilledButton(
                      onPressed: () {},
                      child: const Text('Spring Filled Button'),
                    ),
                    M3EOutlinedButton(
                      onPressed: () {},
                      child: const Text('Spring Outlined'),
                    ),
                  ],
                ),
                const SizedBox(height: 12.0),
                M3EToggleButtonsDemo(),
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

class ButtonsScreenMaterial extends StatefulWidget {
  const ButtonsScreenMaterial({super.key});

  @override
  State<ButtonsScreenMaterial> createState() => _ButtonsScreenMaterialState();
}

class _ButtonsScreenMaterialState extends State<ButtonsScreenMaterial> {
  // States for Segmented Buttons
  String _singleSelected = 'day';
  final Set<String> _multiSelected = {'wifi'};

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Buttons',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            'Material 3 buttons help users take action. There are five common button types, plus FABs, icon buttons, and segmented buttons.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24.0),

          // Common Buttons Card
          _buildComponentCard(
            title: 'Common Buttons',
            child: Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Elevated'),
                ),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text('Elevated Icon'),
                ),
                FilledButton(
                  onPressed: () {},
                  child: const Text('Filled'),
                ),
                FilledButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share),
                  label: const Text('Filled Icon'),
                ),
                FilledButton.tonal(
                  onPressed: () {},
                  child: const Text('Filled Tonal'),
                ),
                FilledButton.tonalIcon(
                  onPressed: () {},
                  icon: const Icon(Icons.favorite),
                  label: const Text('Tonal Icon'),
                ),
                OutlinedButton(
                  onPressed: () {},
                  child: const Text('Outlined'),
                ),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.edit),
                  label: const Text('Outlined Icon'),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text('Text'),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.info),
                  label: const Text('Text Icon'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Button Sizes & Scale (XS to XL)
          _buildComponentCard(
            title: 'Button Sizes & Densities (XS to XL)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Material 3 defines 5 button size tiers: Extra Small (XS: 32dp), Small (S: 36dp), Medium (M: 40dp default), Large (L: 48dp), and Extra Large (XL: 56dp).',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 16.0),

                // Filled Buttons Sizes
                const Text('Filled Button Sizes (XS -> XL):'),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    FilledButton(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 32),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        textStyle: Theme.of(context).textTheme.labelSmall,
                      ),
                      onPressed: () {},
                      child: const Text('XS (32dp)'),
                    ),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 36),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        textStyle: Theme.of(context).textTheme.labelMedium,
                      ),
                      onPressed: () {},
                      child: const Text('Small (36dp)'),
                    ),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 40),
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        textStyle: Theme.of(context).textTheme.labelLarge,
                      ),
                      onPressed: () {},
                      child: const Text('Medium (40dp)'),
                    ),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 48),
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        textStyle: Theme.of(context).textTheme.titleSmall,
                      ),
                      onPressed: () {},
                      child: const Text('Large (48dp)'),
                    ),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 56),
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        textStyle: Theme.of(context).textTheme.titleMedium,
                      ),
                      onPressed: () {},
                      child: const Text('XL (56dp)'),
                    ),
                  ],
                ),
                const SizedBox(height: 20.0),

                // Outlined Buttons Sizes with Icons
                const Text('Outlined Button Sizes with Icons (XS -> XL):'),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 32),
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        iconSize: 16,
                        textStyle: Theme.of(context).textTheme.labelSmall,
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.star),
                      label: const Text('XS Star'),
                    ),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 36),
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        iconSize: 18,
                        textStyle: Theme.of(context).textTheme.labelMedium,
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.star),
                      label: const Text('Small Star'),
                    ),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 40),
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        iconSize: 20,
                        textStyle: Theme.of(context).textTheme.labelLarge,
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.star),
                      label: const Text('Medium Star'),
                    ),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 48),
                        padding: const EdgeInsets.symmetric(horizontal: 22),
                        iconSize: 24,
                        textStyle: Theme.of(context).textTheme.titleSmall,
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.star),
                      label: const Text('Large Star'),
                    ),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 56),
                        padding: const EdgeInsets.symmetric(horizontal: 26),
                        iconSize: 28,
                        textStyle: Theme.of(context).textTheme.titleMedium,
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.star),
                      label: const Text('XL Star'),
                    ),
                  ],
                ),
                const SizedBox(height: 20.0),

                // Icon Button Sizes
                const Text('Icon Button Sizes (Small 32dp, Medium 40dp, Large 48dp, XL 56dp):'),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    IconButton.filled(
                      style: IconButton.styleFrom(
                        minimumSize: const Size(32, 32),
                        iconSize: 16,
                        padding: EdgeInsets.zero,
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.favorite),
                      tooltip: 'Small (32dp)',
                    ),
                    IconButton.filled(
                      style: IconButton.styleFrom(
                        minimumSize: const Size(40, 40),
                        iconSize: 20,
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.favorite),
                      tooltip: 'Medium (40dp)',
                    ),
                    IconButton.filled(
                      style: IconButton.styleFrom(
                        minimumSize: const Size(48, 48),
                        iconSize: 24,
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.favorite),
                      tooltip: 'Large (48dp)',
                    ),
                    IconButton.filled(
                      style: IconButton.styleFrom(
                        minimumSize: const Size(56, 56),
                        iconSize: 28,
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.favorite),
                      tooltip: 'XL (56dp)',
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Floating Action Buttons (FABs)
          _buildComponentCard(
            title: 'Floating Action Buttons (FAB)',
            child: Wrap(
              spacing: 16.0,
              runSpacing: 16.0,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                FloatingActionButton.small(
                  onPressed: () {},
                  tooltip: 'Small FAB',
                  child: const Icon(Icons.add),
                ),
                FloatingActionButton(
                  onPressed: () {},
                  tooltip: 'Regular FAB',
                  child: const Icon(Icons.navigation),
                ),
                FloatingActionButton.large(
                  onPressed: () {},
                  tooltip: 'Large FAB',
                  child: const Icon(Icons.edit),
                ),
                FloatingActionButton.extended(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text('Extended FAB'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Icon Buttons
          _buildComponentCard(
            title: 'Icon Buttons',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Standard, Filled, Tonal, and Outlined icon buttons:'),
                const SizedBox(height: 12.0),
                Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.settings),
                      onPressed: () {},
                    ),
                    IconButton.filled(
                      icon: const Icon(Icons.settings),
                      onPressed: () {},
                    ),
                    IconButton.filledTonal(
                      icon: const Icon(Icons.settings),
                      onPressed: () {},
                    ),
                    IconButton.outlined(
                      icon: const Icon(Icons.settings),
                      onPressed: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 16.0),
                const Text('Disabled states:'),
                const SizedBox(height: 12.0),
                const Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  children: [
                    IconButton(
                      icon: Icon(Icons.settings),
                      onPressed: null,
                    ),
                    IconButton.filled(
                      icon: Icon(Icons.settings),
                      onPressed: null,
                    ),
                    IconButton.filledTonal(
                      icon: Icon(Icons.settings),
                      onPressed: null,
                    ),
                    IconButton.outlined(
                      icon: Icon(Icons.settings),
                      onPressed: null,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Segmented Buttons
          _buildComponentCard(
            title: 'Segmented Buttons',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Single Selection:'),
                const SizedBox(height: 8.0),
                SegmentedButton<String>(
                  segments: const <ButtonSegment<String>>[
                    ButtonSegment<String>(
                      value: 'day',
                      label: Text('Day'),
                      icon: Icon(Icons.calendar_view_day),
                    ),
                    ButtonSegment<String>(
                      value: 'week',
                      label: Text('Week'),
                      icon: Icon(Icons.calendar_view_week),
                    ),
                    ButtonSegment<String>(
                      value: 'month',
                      label: Text('Month'),
                      icon: Icon(Icons.calendar_view_month),
                    ),
                  ],
                  selected: <String>{_singleSelected},
                  onSelectionChanged: (Set<String> newSelection) {
                    setState(() {
                      _singleSelected = newSelection.first;
                    });
                  },
                ),
                const SizedBox(height: 20.0),
                const Text('Multi Selection:'),
                const SizedBox(height: 8.0),
                SegmentedButton<String>(
                  segments: const <ButtonSegment<String>>[
                    ButtonSegment<String>(
                      value: 'wifi',
                      label: Text('WiFi'),
                      icon: Icon(Icons.wifi),
                    ),
                    ButtonSegment<String>(
                      value: 'bluetooth',
                      label: Text('Bluetooth'),
                      icon: Icon(Icons.bluetooth),
                    ),
                    ButtonSegment<String>(
                      value: 'location',
                      label: Text('Location'),
                      icon: Icon(Icons.location_on),
                    ),
                  ],
                  selected: _multiSelected,
                  onSelectionChanged: (Set<String> newSelection) {
                    setState(() {
                      _multiSelected.clear();
                      _multiSelected.addAll(newSelection);
                    });
                  },
                  multiSelectionEnabled: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // M3 Button Groups (Spec Reference: https://m3.material.io/components/button-groups/overview)
          _buildComponentCard(
            title: 'Button Groups (M3 Specification Overview)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Button groups organize 2 or more related buttons together. They come in standard (spaced), connected (merged borders), split buttons, and segmented buttons.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 16.0),

                // 1. Standard Button Groups (Spaced)
                Text(
                  '1. Standard Spaced Button Group (8dp Gap):',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 8.0,
                  runSpacing: 8.0,
                  children: [
                    OutlinedButton(
                      onPressed: () {},
                      child: const Text('Cancel'),
                    ),
                    FilledButton.tonal(
                      onPressed: () {},
                      child: const Text('Save Draft'),
                    ),
                    FilledButton(
                      onPressed: () {},
                      child: const Text('Publish'),
                    ),
                  ],
                ),
                const SizedBox(height: 20.0),

                // 2. Connected Action Button Group
                Text(
                  '2. Connected Action Button Group (Merged Edges):',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  children: [
                    // Connected Outlined Action Group
                    _M3ConnectedButtonGroup(
                      children: [
                        OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.format_bold, size: 18),
                          label: const Text('Bold'),
                        ),
                        OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.format_italic, size: 18),
                          label: const Text('Italic'),
                        ),
                        OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.format_underlined, size: 18),
                          label: const Text('Underline'),
                        ),
                      ],
                    ),
                    // Connected Tonal Action Group
                    _M3ConnectedButtonGroup(
                      children: [
                        FilledButton.tonal(
                          onPressed: () {},
                          child: const Text('Prev'),
                        ),
                        FilledButton.tonal(
                          onPressed: () {},
                          child: const Text('Page 1 of 5'),
                        ),
                        FilledButton.tonal(
                          onPressed: () {},
                          child: const Text('Next'),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20.0),

                // 3. Split Buttons
                Text(
                  '3. Split Button (Filled, Tonal, Outlined, Elevated):',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  children: [
                    _M3SplitButton(
                      style: M3SplitButtonStyle.filled,
                      primaryLabel: 'Save Document',
                      primaryIcon: Icons.save,
                      onPrimaryPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Saved document!')),
                        );
                      },
                      menuItems: const [
                        PopupMenuItem(value: 'draft', child: Text('Save as Draft')),
                        PopupMenuItem(value: 'pdf', child: Text('Export to PDF')),
                        PopupMenuItem(value: 'cloud', child: Text('Sync to Cloud')),
                      ],
                      onMenuItemSelected: (val) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Selected action: $val')),
                        );
                      },
                    ),
                    _M3SplitButton(
                      style: M3SplitButtonStyle.tonal,
                      primaryLabel: 'Merge Pull Request',
                      primaryIcon: Icons.call_merge,
                      onPrimaryPressed: () {},
                      menuItems: const [
                        PopupMenuItem(value: 'squash', child: Text('Squash and merge')),
                        PopupMenuItem(value: 'rebase', child: Text('Rebase and merge')),
                      ],
                      onMenuItemSelected: (val) {},
                    ),
                    _M3SplitButton(
                      style: M3SplitButtonStyle.outlined,
                      primaryLabel: 'Export Data',
                      primaryIcon: Icons.download,
                      onPrimaryPressed: () {},
                      menuItems: const [
                        PopupMenuItem(value: 'csv', child: Text('Export CSV')),
                        PopupMenuItem(value: 'json', child: Text('Export JSON')),
                      ],
                      onMenuItemSelected: (val) {},
                    ),
                    _M3SplitButton(
                      style: M3SplitButtonStyle.elevated,
                      primaryLabel: 'Print File',
                      primaryIcon: Icons.print,
                      onPrimaryPressed: () {},
                      menuItems: const [
                        PopupMenuItem(value: 'preview', child: Text('Print Preview')),
                        PopupMenuItem(value: 'pdf', child: Text('Save to PDF')),
                      ],
                      onMenuItemSelected: (val) {},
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

enum M3SplitButtonStyle { filled, tonal, outlined, elevated }

class _M3SplitButton extends StatelessWidget {
  final String primaryLabel;
  final IconData? primaryIcon;
  final VoidCallback onPrimaryPressed;
  final List<PopupMenuEntry<String>> menuItems;
  final ValueChanged<String> onMenuItemSelected;
  final M3SplitButtonStyle style;

  const _M3SplitButton({
    required this.primaryLabel,
    this.primaryIcon,
    required this.onPrimaryPressed,
    required this.menuItems,
    required this.onMenuItemSelected,
    this.style = M3SplitButtonStyle.filled,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    Color containerColor;
    Color contentColor;
    BorderSide borderSide = BorderSide.none;

    switch (style) {
      case M3SplitButtonStyle.filled:
        containerColor = colorScheme.primary;
        contentColor = colorScheme.onPrimary;
        break;
      case M3SplitButtonStyle.tonal:
        containerColor = colorScheme.secondaryContainer;
        contentColor = colorScheme.onSecondaryContainer;
        break;
      case M3SplitButtonStyle.outlined:
        containerColor = Colors.transparent;
        contentColor = colorScheme.primary;
        borderSide = BorderSide(color: colorScheme.outline);
        break;
      case M3SplitButtonStyle.elevated:
        containerColor = colorScheme.surfaceContainerLow;
        contentColor = colorScheme.primary;
        break;
    }

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
      side: borderSide,
    );

    return Material(
      color: containerColor,
      shape: shape,
      elevation: style == M3SplitButtonStyle.elevated ? 1 : 0,
      clipBehavior: Clip.antiAlias,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: onPrimaryPressed,
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 12, top: 10, bottom: 10),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (primaryIcon != null) ...[
                    Icon(primaryIcon, size: 18, color: contentColor),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    primaryLabel,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: contentColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            width: 1,
            height: 24,
            color: contentColor.withValues(alpha: 0.3),
          ),
          AppExpressivePopupMenuButton<String>(
            onSelected: onMenuItemSelected,
            itemBuilder: (context) => menuItems,
            icon: Icon(
              Icons.arrow_drop_down,
              size: 20,
              color: contentColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _M3ConnectedButtonGroup extends StatelessWidget {
  final List<Widget> children;

  const _M3ConnectedButtonGroup({required this.children});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(children.length, (index) {
        final isFirst = index == 0;
        final isLast = index == children.length - 1;
        final borderRadius = BorderRadius.only(
          topLeft: isFirst ? const Radius.circular(20) : Radius.zero,
          bottomLeft: isFirst ? const Radius.circular(20) : Radius.zero,
          topRight: isLast ? const Radius.circular(20) : Radius.zero,
          bottomRight: isLast ? const Radius.circular(20) : Radius.zero,
        );

        return Padding(
          padding: EdgeInsets.only(right: isLast ? 0 : 1.0),
          child: ClipRRect(
            borderRadius: borderRadius,
            child: children[index],
          ),
        );
      }),
    );
  }
}
