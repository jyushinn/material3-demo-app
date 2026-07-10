import 'package:flutter/material.dart';

class ButtonsScreen extends StatefulWidget {
  const ButtonsScreen({super.key});

  @override
  State<ButtonsScreen> createState() => _ButtonsScreenState();
}

class _ButtonsScreenState extends State<ButtonsScreen> {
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
                Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  children: [
                    const IconButton(
                      icon: const Icon(Icons.settings),
                      onPressed: null,
                    ),
                    IconButton.filled(
                      icon: const Icon(Icons.settings),
                      onPressed: null,
                    ),
                    IconButton.filledTonal(
                      icon: const Icon(Icons.settings),
                      onPressed: null,
                    ),
                    IconButton.outlined(
                      icon: const Icon(Icons.settings),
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
