import 'package:flutter/material.dart';

import '../../data/destination_data.dart';
import '../../services/app_state.dart';
import '../../utils/strings.dart';
import '../../widgets/destination_card.dart';
import '../../widgets/section_header.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key, required this.onBrowse});
  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final saved = destinations.where((d) => state.isFavorite(d.id)).toList();

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: Text(context.tr('navFavorites'), style: Theme.of(context).textTheme.headlineSmall),
          ),
          Expanded(
            child: saved.isEmpty
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      EmptyState(
                        icon: Icons.favorite_border,
                        title: context.tr('noFavorites'),
                        message: context.tr('noFavoritesHint'),
                      ),
                      FilledButton.tonal(onPressed: onBrowse, child: Text(context.tr('navExplore'))),
                      const SizedBox(height: 60),
                    ],
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    itemCount: saved.length,
                    itemBuilder: (context, i) => DestinationListTile(destination: saved[i], heroPrefix: 'fav'),
                  ),
          ),
        ],
      ),
    );
  }
}
