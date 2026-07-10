import 'package:flutter/material.dart';

class SearchAppBarDemo extends StatelessWidget {
  const SearchAppBarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            floating: true,
            snap: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
            title: const SearchBar(
              elevation: WidgetStatePropertyAll(0),
              leading: Icon(Icons.search),
              hintText: 'Search product...',
            ),
            actions: [
              IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
            ],
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => ListTile(
                leading: const Icon(Icons.history),
                title: Text('Search History/Result Item #${index + 1}'),
                subtitle: const Text('Scroll up to snap/float search bar'),
              ),
              childCount: 50,
            ),
          ),
        ],
      ),
    );
  }
}

class SmallAppBarDemo extends StatelessWidget {
  const SmallAppBarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            pinned: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
            title: const Text('Small App Bar'),
            actions: [
              IconButton(icon: const Icon(Icons.favorite), onPressed: () {}),
              IconButton(icon: const Icon(Icons.search), onPressed: () {}),
            ],
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => ListTile(
                title: Text('Standard List Item #${index + 1}'),
                subtitle: const Text('Scroll to see header color overlay changes'),
              ),
              childCount: 50,
            ),
          ),
        ],
      ),
    );
  }
}

class MediumAppBarDemo extends StatelessWidget {
  const MediumAppBarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar.medium(
            pinned: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
            title: const Text('Medium App Bar'),
            actions: [
              IconButton(icon: const Icon(Icons.favorite), onPressed: () {}),
              IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
            ],
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => ListTile(
                title: Text('Medium Scrollable Item #${index + 1}'),
                subtitle: const Text('Scroll up to see Title collapse to Small'),
              ),
              childCount: 50,
            ),
          ),
        ],
      ),
    );
  }
}

class LargeAppBarDemo extends StatelessWidget {
  const LargeAppBarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar.large(
            pinned: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
            title: const Text('Large App Bar'),
            actions: [
              IconButton(icon: const Icon(Icons.favorite), onPressed: () {}),
              IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
            ],
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => ListTile(
                title: Text('Large Scrollable Item #${index + 1}'),
                subtitle: const Text('Scroll up to see Title transition to top bar'),
              ),
              childCount: 50,
            ),
          ),
        ],
      ),
    );
  }
}
