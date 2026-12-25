import 'package:flutter/material.dart';

import '../../app/routing/app_router.dart';
import '../../data/destination_data.dart';
import '../../data/province_data.dart';
import '../../models/province.dart';
import '../../utils/strings.dart';
import '../../widgets/smart_image.dart';

/// First photo available for a province (null when none was supplied).
String? provincePhoto(Province p) {
  for (final d in destinationsForProvince(p.id)) {
    if (d.mainImage != null) return d.mainImage;
  }
  return null;
}

class ProvincesScreen extends StatelessWidget {
  const ProvincesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final khmer = context.isKhmer;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          Text(context.tr('navProvinces'), style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 4),
          Text('25 — 24 + 1', style: TextStyle(color: scheme.onSurfaceVariant)),
          for (final region in regions) ...[
            Padding(
              padding: const EdgeInsets.only(top: 26, bottom: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'REGION 0${region.number} • ${region.tagline.toUpperCase()}',
                    style: TextStyle(color: scheme.secondary, fontSize: 11.5, fontWeight: FontWeight.w800, letterSpacing: 1),
                  ),
                  const SizedBox(height: 2),
                  Text(region.name, style: Theme.of(context).textTheme.titleLarge),
                ],
              ),
            ),
            for (final p in provinces.where((p) => p.regionId == region.id)) _ProvinceTile(province: p, khmer: khmer),
          ],
        ],
      ),
    );
  }
}

class _ProvinceTile extends StatelessWidget {
  const _ProvinceTile({required this.province, required this.khmer});
  final Province province;
  final bool khmer;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: () => openProvince(context, province),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHighest.withOpacity(0.55),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: SizedBox(width: 74, height: 74, child: SmartImage(path: provincePhoto(province), cacheWidth: 300)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(province.title(khmer), style: Theme.of(context).textTheme.titleMedium),
                  Text(province.subtitle(khmer), style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13)),
                  const SizedBox(height: 4),
                  Text(
                    '${context.tr('capital')}: ${province.capital}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 12),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: scheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}
