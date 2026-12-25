import 'package:flutter/material.dart';

import '../../data/destination_data.dart';
import '../../data/province_data.dart';
import '../../models/province.dart';
import '../../utils/strings.dart';
import '../../widgets/destination_card.dart';
import '../../widgets/smart_image.dart';
import 'provinces_screen.dart';

class ProvinceDetailScreen extends StatelessWidget {
  const ProvinceDetailScreen({super.key, required this.province});
  final Province province;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final khmer = context.isKhmer;
    final region = regionById(province.regionId);
    final dests = destinationsForProvince(province.id);
    final places = <String>{for (final d in dests) ...d.attractions}.toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 280,
            backgroundColor: scheme.primary,
            foregroundColor: Colors.white,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: CircleAvatar(
                backgroundColor: Colors.black38,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  SmartImage(path: provincePhoto(province), cacheWidth: 1200),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.center,
                        end: Alignment.bottomCenter,
                        colors: [Color(0x00000000), Color(0x99000000)],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    province.kicker.toUpperCase(),
                    style: TextStyle(color: scheme.secondary, fontWeight: FontWeight.w800, fontSize: 12, letterSpacing: 1),
                  ),
                  const SizedBox(height: 6),
                  Text(province.title(khmer), style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontSize: 30)),
                  Text(province.subtitle(khmer), style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 18)),
                  const SizedBox(height: 16),
                  _InfoRow(icon: Icons.account_balance_outlined, label: context.tr('capital'), value: province.capital),
                  _InfoRow(
                    icon: Icons.public,
                    label: 'REGION 0${region.number}',
                    value: '${region.name} • ${region.tagline}',
                  ),
                  if (province.facts.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [for (final f in province.facts) Chip(label: Text(f))],
                      ),
                    ),
                  if (places.isNotEmpty) ...[
                    const SizedBox(height: 22),
                    Text(context.tr('famousPlaces'), style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final p in places)
                          Chip(
                            avatar: Icon(Icons.place, size: 16, color: scheme.secondary),
                            label: Text(p),
                          ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 26),
                  Text(context.tr('destinationsIn'), style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  for (final d in dests) DestinationListTile(destination: d, heroPrefix: 'prov'),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label, required this.value});
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: scheme.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Text.rich(TextSpan(children: [
              TextSpan(text: '$label: ', style: const TextStyle(fontWeight: FontWeight.w700)),
              TextSpan(text: value),
            ])),
          ),
        ],
      ),
    );
  }
}
