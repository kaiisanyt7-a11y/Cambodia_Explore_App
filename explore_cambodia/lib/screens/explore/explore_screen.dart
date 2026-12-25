import 'package:flutter/material.dart';

import '../../models/destination.dart';
import '../../utils/search.dart';
import '../../utils/strings.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/destination_card.dart';
import '../../widgets/search_bar.dart';
import '../../widgets/section_header.dart';
import '../shell/main_shell.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key, required this.filter});
  final ExploreFilter filter;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    widget.filter.addListener(_onFilterChanged);
  }

  @override
  void dispose() {
    widget.filter.removeListener(_onFilterChanged);
    _controller.dispose();
    super.dispose();
  }

  void _onFilterChanged() {
    if (_controller.text != widget.filter.query) {
      _controller.text = widget.filter.query;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final filter = widget.filter;
    final results = searchDestinations(filter.query, category: filter.category);

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: Text(context.tr('navExplore'), style: Theme.of(context).textTheme.headlineSmall),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: AppSearchField(controller: _controller, onChanged: filter.setQuery),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 48,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              children: [
                CategoryChip(
                  label: context.tr('all'),
                  selected: filter.category == null,
                  onTap: () => filter.setCategory(null),
                ),
                for (final c in DestCategory.values)
                  CategoryChip(
                    label: context.categoryLabel(c),
                    icon: categoryIcons[c],
                    selected: filter.category == c,
                    onTap: () => filter.setCategory(filter.category == c ? null : c),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
            child: Text(
              '${results.length} ${context.tr('results')}',
              style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? EmptyState(
                    icon: Icons.search_off,
                    title: context.tr('noResults'),
                    message: context.tr('noResultsHint'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    itemCount: results.length,
                    itemBuilder: (context, i) =>
                        DestinationListTile(destination: results[i], heroPrefix: 'explore'),
                  ),
          ),
        ],
      ),
    );
  }
}
