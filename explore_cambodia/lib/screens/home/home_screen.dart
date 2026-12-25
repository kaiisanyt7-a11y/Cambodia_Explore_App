import 'package:flutter/material.dart';

import '../../app/theme/app_theme.dart';
import '../../data/destination_data.dart';
import '../../data/province_data.dart';
import '../../models/destination.dart';
import '../../services/app_state.dart';
import '../../utils/strings.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/destination_card.dart';
import '../../widgets/search_bar.dart';
import '../../widgets/section_header.dart';
import '../../widgets/smart_image.dart';

const _popularIds = [
  'angkor-wat',
  'preah-vihear-temple',
  'sihanoukville-islands',
  'yeak-laom',
  'kampi-dolphins',
  'sambor-prei-kuk',
];

const _recommendedIds = [
  'mondulkiri-waterfalls',
  'koh-paen-bamboo-bridge',
  'bokor-hill-station',
  'kep-crab-market',
  'phnom-penh',
  'takeo-funan-temples',
];

/// A representative photo (from the guide) for each of the five regions.
const _regionPhotoDest = {
  'r1': 'sambor-prei-kuk',
  'r2': 'angkor-wat',
  'r3': 'yeak-laom',
  'r4': 'koh-paen-bamboo-bridge',
  'r5': 'sihanoukville-islands',
};

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenExplore, required this.onOpenProvinces});

  final void Function({DestCategory? category}) onOpenExplore;
  final VoidCallback onOpenProvinces;

  List<Destination> _byIds(List<String> ids) =>
      ids.map(destinationById).whereType<Destination>().toList();

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final popular = _byIds(_popularIds);
    final recommended = _byIds(_recommendedIds);
    final recent = _byIds(state.recent);

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _Hero(onSearchTap: () => onOpenExplore()),
        SectionHeader(title: context.tr('categories')),
        SizedBox(
          height: 48,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            children: [
              for (final c in DestCategory.values)
                CategoryChip(
                  label: context.categoryLabel(c),
                  icon: categoryIcons[c],
                  selected: false,
                  onTap: () => onOpenExplore(category: c),
                ),
            ],
          ),
        ),
        SectionHeader(title: context.tr('popular'), onSeeAll: () => onOpenExplore()),
        SizedBox(
          height: 230,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            scrollDirection: Axis.horizontal,
            itemCount: popular.length,
            separatorBuilder: (_, __) => const SizedBox(width: 14),
            itemBuilder: (context, i) =>
                DestinationCard(destination: popular[i], width: 290, heroPrefix: 'home-popular'),
          ),
        ),
        SectionHeader(title: context.tr('regions'), onSeeAll: onOpenProvinces),
        SizedBox(
          height: 150,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
            scrollDirection: Axis.horizontal,
            itemCount: regions.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, i) => _RegionCard(regionIndex: i, onTap: onOpenProvinces),
          ),
        ),
        SectionHeader(title: context.tr('recommended')),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 0.82,
            children: [
              for (final d in recommended) DestinationCard(destination: d, aspectRatio: 0.82, heroPrefix: 'home-rec'),
            ],
          ),
        ),
        if (recent.isNotEmpty) ...[
          SectionHeader(title: context.tr('recent')),
          SizedBox(
            height: 150,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: recent.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, i) =>
                  DestinationCard(destination: recent[i], width: 200, aspectRatio: 4 / 3, heroPrefix: 'home-recent'),
            ),
          ),
        ],
        const SizedBox(height: 32),
      ],
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.onSearchTap});
  final VoidCallback onSearchTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const SmartImage(path: 'assets/images/provinces/cover-angkor.jpg', cacheWidth: 1200),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x66000000), Color(0x00000000), Color(0xE6102A20)],
                stops: [0, 0.35, 1],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.temple_buddhist, color: Colors.white, size: 22),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        context.tr('appName'),
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Text(
                    'KINGDOM OF CAMBODIA',
                    style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.w800, letterSpacing: 1.6, fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.tr('appName'),
                    style: const TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w800, height: 1.1),
                  ),
                  const SizedBox(height: 8),
                  Text(context.tr('tagline'), style: const TextStyle(color: Colors.white70, fontSize: 15, height: 1.35)),
                  const SizedBox(height: 18),
                  AppSearchField(readOnly: true, onTap: onSearchTap, onDark: true),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RegionCard extends StatelessWidget {
  const _RegionCard({required this.regionIndex, required this.onTap});
  final int regionIndex;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final region = regions[regionIndex];
    final count = provinces.where((p) => p.regionId == region.id).length;
    final photo = destinationById(_regionPhotoDest[region.id] ?? '')?.mainImage;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 230,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: AppTheme.cardShadow(context),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              SmartImage(path: photo, cacheWidth: 600),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x00000000), Color(0xD9000000)],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'REGION 0${region.number} • ${region.tagline.toUpperCase()}',
                      style: const TextStyle(color: AppColors.gold, fontSize: 10.5, fontWeight: FontWeight.w800, letterSpacing: 0.8),
                    ),
                    const SizedBox(height: 4),
                    Text(region.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16, height: 1.15)),
                    const SizedBox(height: 2),
                    Text('$count ${context.tr('provincesCount')}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
