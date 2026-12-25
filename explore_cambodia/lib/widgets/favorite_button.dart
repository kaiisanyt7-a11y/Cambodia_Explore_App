import 'package:flutter/material.dart';

import '../services/app_state.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.destinationId, this.size = 22});
  final String destinationId;
  final double size;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final fav = state.isFavorite(destinationId);
    return Material(
      color: Colors.black.withOpacity(0.35),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () => state.toggleFavorite(destinationId),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
            child: Icon(
              fav ? Icons.favorite : Icons.favorite_border,
              key: ValueKey(fav),
              size: size,
              color: fav ? const Color(0xFFFF6B6B) : Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

/// Heart without the dark circle, for use on plain backgrounds.
class FavoriteButtonLight extends StatelessWidget {
  const FavoriteButtonLight({super.key, required this.destinationId});
  final String destinationId;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final fav = state.isFavorite(destinationId);
    return IconButton(
      onPressed: () => state.toggleFavorite(destinationId),
      icon: Icon(fav ? Icons.favorite : Icons.favorite_border),
      color: fav ? const Color(0xFFE05555) : Theme.of(context).colorScheme.onSurfaceVariant,
    );
  }
}
