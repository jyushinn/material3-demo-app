import 'package:flutter/material.dart';

class InputsScreen extends StatefulWidget {
  const InputsScreen({super.key});

  @override
  State<InputsScreen> createState() => _InputsScreenState();
}

class _InputsScreenState extends State<InputsScreen> {
  // Chips States
  bool _filter1Selected = false;
  bool _filter2Selected = true;
  bool _filter3Selected = false;

  // Controllers
  final TextEditingController _textController1 = TextEditingController();
  final TextEditingController _textController2 = TextEditingController();
  final TextEditingController _textController3 = TextEditingController();

  @override
  void dispose() {
    _textController1.dispose();
    _textController2.dispose();
    _textController3.dispose();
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
            'Inputs & Chips',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8.0),
          Text(
            'Text fields allow users to enter text into a UI. Chips are compact elements that represent an input, attribute, or action.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24.0),

          // Text Fields Card
          _buildComponentCard(
            title: 'Text Fields',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Filled style (Default for M3):'),
                const SizedBox(height: 8.0),
                TextField(
                  controller: _textController1,
                  decoration: const InputDecoration(
                    filled: true,
                    labelText: 'Label Text',
                    helperText: 'Helper text (e.g., info or instructions)',
                    prefixIcon: Icon(Icons.person),
                    suffixIcon: Icon(Icons.clear),
                  ),
                ),
                const SizedBox(height: 24.0),
                const Text('Outlined style:'),
                const SizedBox(height: 8.0),
                TextField(
                  controller: _textController2,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Label Text',
                    hintText: 'Enter text here',
                    prefixIcon: Icon(Icons.email),
                    suffixText: '@gmail.com',
                  ),
                ),
                const SizedBox(height: 24.0),
                const Text('Error and Validation:'),
                const SizedBox(height: 8.0),
                TextField(
                  controller: _textController3,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Password',
                    errorText: 'Password must be at least 8 characters',
                    prefixIcon: Icon(Icons.lock),
                    suffixIcon: Icon(Icons.error),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Chips Card
          _buildComponentCard(
            title: 'Chips',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Assist Chips (Take actions):'),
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
                  ],
                ),
                const Divider(height: 32.0),
                const Text('Filter Chips (Filter content):'),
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
                const Text('Input Chips (Represent items):'),
                const SizedBox(height: 8.0),
                Wrap(
                  spacing: 8.0,
                  children: [
                    InputChip(
                      label: const Text('John Doe'),
                      avatar: const CircleAvatar(
                        child: Text('JD'),
                      ),
                      onDeleted: () {},
                      onPressed: () {},
                    ),
                    InputChip(
                      label: const Text('Flutter Development'),
                      onDeleted: () {},
                      onPressed: () {},
                    ),
                  ],
                ),
                const Divider(height: 32.0),
                const Text('Suggestion Chips (Predictive choices):'),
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

          // Search Card
          _buildComponentCard(
            title: 'Search (SearchBar & SearchAnchor)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('SearchBar (Basic input):'),
                const SizedBox(height: 8.0),
                const SearchBar(
                  leading: Icon(Icons.search),
                  hintText: 'Type search text here...',
                ),
                const SizedBox(height: 24.0),
                const Text('SearchAnchor (Shows suggestion overlay on tap):'),
                const SizedBox(height: 8.0),
                SearchAnchor(
                  builder: (BuildContext context, SearchController controller) {
                    return SearchBar(
                      controller: controller,
                      onTap: () {
                        controller.openView();
                      },
                      onChanged: (_) {
                        controller.openView();
                      },
                      leading: const Icon(Icons.search),
                      hintText: 'Tap to see search suggestions',
                    );
                  },
                  suggestionsBuilder: (BuildContext context, SearchController controller) {
                    return List<ListTile>.generate(3, (int index) {
                      final String item = 'Suggested search item $index';
                      return ListTile(
                        title: Text(item),
                        onTap: () {
                          controller.closeView(item);
                        },
                      );
                    });
                  },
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
