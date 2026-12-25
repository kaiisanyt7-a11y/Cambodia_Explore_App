import 'package:flutter/material.dart';

import '../app/routing/app_router.dart';
import '../app/theme/app_theme.dart';
import '../data/province_data.dart';
import '../models/destination.dart';
import '../utils/strings.dart';
import 'favorite_button.dart';
import 'smart_image.dart';

/// Large photo card with the title over a soft gradient.
class DestinationCard extends StatelessWidget {
  const DestinationCard({
    super.key,
    required this.destination,
    this.width,
    this.aspectRatio = 4 / 3,
    this.heroPrefix = 'card',
  });

  final Destination destination;
  final double? width;
  final double aspectRatio;
  final String heroPrefix;

  @override
  Widget build(BuildContext context) {
    final province = provinceById(destination.provinceId);
    final khmer = context.isKhmer;
    return SizedBox(
      width: width,
      child: AspectRatio(
        aspectRatio: aspectRatio,
        child: GestureDetector(
          onTap: () => openDestination(context, destination, heroPrefix: heroPrefix),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              boxShadow: AppTheme.cardShadow(context),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: '$heroPrefix-${destination.id}',
                    child: SmartImage(path: destination.mainImage, cacheWidth: 900),
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.center,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Color(0xCC000000)],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 14,
                    right: 14,
                    bottom: 12,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          destination.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800, height: 1.15),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.place, size: 14, color: AppColors.gold),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                province?.title(khmer) ?? '',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(color: Colors.white70, fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Positioned(top: 10, right: 10, child: FavoriteButton(destinationId: destination.id)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Compact row used in lists (Explore, Favorites, province pages).
class DestinationListTile extends StatelessWidget {
  const DestinationListTile({super.key, required this.destination, this.heroPrefix = 'tile'});
  final Destination destination;
  final String heroPrefix;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final province = provinceById(destination.provinceId);
    final khmer = context.isKhmer;
    return GestureDetector(
      onTap: () => openDestination(context, destination, heroPrefix: heroPrefix),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHighest.withOpacity(0.55),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(20)),
              child: SizedBox(
                width: 118,
                height: 112,
                child: Hero(
                  tag: '$heroPrefix-${destination.id}',
                  child: SmartImage(path: destination.mainImage, cacheWidth: 400),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(destination.name,
                        maxLines: 2, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.place, size: 14, color: scheme.secondary),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(province?.title(khmer) ?? '',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(destination.shortDescription,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 12.5, height: 1.3)),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: FavoriteButtonLight(destinationId: destination.id),
            ),
          ],
        ),
      ),
    );
  }
}
