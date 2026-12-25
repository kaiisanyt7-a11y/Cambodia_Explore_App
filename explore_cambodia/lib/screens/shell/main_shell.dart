import 'package:flutter/material.dart';

import '../../models/destination.dart';
import '../../utils/strings.dart';
import '../explore/explore_screen.dart';
import '../favorites/favorites_screen.dart';
import '../home/home_screen.dart';
import '../profile/profile_screen.dart';
import '../provinces/provinces_screen.dart';

/// Shared between Home and Explore so tapping a category or the search bar on
/// Home opens Explore already filtered.
class ExploreFilter extends ChangeNotifier {
  String query = '';
  DestCategory? category;

  void apply({String? query, DestCategory? category}) {
    this.query = query ?? '';
    this.category = category;
    notifyListeners();
  }

  void setQuery(String q) {
    query = q;
    notifyListeners();
  }

  void setCategory(DestCategory? c) {
    category = c;
    notifyListeners();
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;
  final ExploreFilter _filter = ExploreFilter();

  @override
  void dispose() {
    _filter.dispose();
    super.dispose();
  }

  void _go(int i) => setState(() => _index = i);

  void _openExplore({DestCategory? category}) {
    _filter.apply(category: category);
    _go(1);
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomeScreen(onOpenExplore: _openExplore, onOpenProvinces: () => _go(2)),
      ExploreScreen(filter: _filter),
      const ProvincesScreen(),
      FavoritesScreen(onBrowse: () => _go(1)),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _go,
        destinations: [
          NavigationDestination(
              icon: const Icon(Icons.home_outlined), selectedIcon: const Icon(Icons.home), label: context.tr('navHome')),
          NavigationDestination(
              icon: const Icon(Icons.explore_outlined), selectedIcon: const Icon(Icons.explore), label: context.tr('navExplore')),
          NavigationDestination(
              icon: const Icon(Icons.map_outlined), selectedIcon: const Icon(Icons.map), label: context.tr('navProvinces')),
          NavigationDestination(
              icon: const Icon(Icons.favorite_border),
              selectedIcon: const Icon(Icons.favorite),
              label: context.tr('navFavorites')),
          NavigationDestination(
              icon: const Icon(Icons.info_outline), selectedIcon: const Icon(Icons.info), label: context.tr('navAbout')),
        ],
      ),
    );
  }
}
