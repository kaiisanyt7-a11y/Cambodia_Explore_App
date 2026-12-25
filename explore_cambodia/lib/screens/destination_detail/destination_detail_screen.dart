import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/routing/app_router.dart';
import '../../app/theme/app_theme.dart';
import '../../data/destination_data.dart';
import '../../data/province_data.dart';
import '../../models/destination.dart';
import '../../services/app_state.dart';
import '../../utils/strings.dart';
import '../../widgets/destination_card.dart';
import '../../widgets/favorite_button.dart';
import '../../widgets/image_gallery.dart';
import '../../widgets/smart_image.dart';

class DestinationDetailScreen extends StatefulWidget {
  const DestinationDetailScreen({super.key, required this.destination, required this.heroTag});
  final Destination destination;
  final String heroTag;

  @override
  State<DestinationDetailScreen> createState() => _DestinationDetailScreenState();
}

class _DestinationDetailScreenState extends State<DestinationDetailScreen> {
  @override
  void initState() {
    super.initState();
    // Record in "recently viewed" once the first frame is out.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) AppScope.of(context).addRecent(widget.destination.id);
    });
  }

  void _copy(BuildContext context) {
    final d = widget.destination;
    final p = provinceById(d.provinceId);
    final text = StringBuffer()
      ..writeln(d.name)
      ..writeln('${p?.name ?? ''}, Cambodia')
      ..writeln()
      ..writeln(d.shortDescription)
      ..writeln()
      ..writeln('${context.tr('attractions')}: ${d.attractions.join(', ')}');
    Clipboard.setData(ClipboardData(text: text.toString()));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(context.tr('copied')), behavior: SnackBarBehavior.floating));
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.destination;
    final scheme = Theme.of(context).colorScheme;
    final khmer = context.isKhmer;
    final province = provinceById(d.provinceId);

    // Related: other destinations from the same region (excluding this one).
    final related = destinations
        .where((o) =>
            o.id != d.id &&
            provinceById(o.provinceId)?.regionId == province?.regionId &&
            o.mainImage != null)
        .take(6)
        .toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 340,
            backgroundColor: scheme.primary,
            leading: _RoundIcon(icon: Icons.arrow_back, onTap: () => Navigator.of(context).pop()),
            actions: [
              _RoundIcon(icon: Icons.copy_outlined, onTap: () => _copy(context)),
              Padding(padding: const EdgeInsets.only(right: 10, left: 6), child: FavoriteButton(destinationId: d.id)),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: GestureDetector(
                onTap: d.images.isEmpty
                    ? null
                    : () => openFullScreenGallery(context, d.images, 0, 'gallery-${d.id}'),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Hero(tag: widget.heroTag, child: SmartImage(path: d.mainImage, cacheWidth: 1400)),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0x55000000), Color(0x00000000), Color(0x55000000)],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(d.name, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontSize: 28)),
                  const SizedBox(height: 10),
                  if (province != null)
                    GestureDetector(
                      onTap: () => openProvince(context, province),
                      child: Row(
                        children: [
                          Icon(Icons.place, size: 18, color: scheme.secondary),
                          const SizedBox(width: 4),
                          Text(
                            '${province.title(khmer)} · ${province.subtitle(khmer)}',
                            style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w700),
                          ),
                          const Icon(Icons.chevron_right, size: 18),
                        ],
                      ),
                    ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final c in d.categories)
                        Chip(
                          avatar: Icon(categoryIcons[c], size: 16, color: scheme.primary),
                          label: Text(context.categoryLabel(c)),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(d.shortDescription, style: const TextStyle(fontSize: 16, height: 1.5)),
                  const SizedBox(height: 8),
                  if (province != null)
                    _Section(
                      icon: Icons.account_balance_outlined,
                      title: context.tr('capital'),
                      child: Text(province.capital, style: const TextStyle(fontSize: 15, height: 1.45)),
                    ),
                  _Section(
                    icon: Icons.place_outlined,
                    title: context.tr('attractions'),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final a in d.attractions)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 3),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 7, right: 10),
                                  child: Icon(Icons.circle, size: 6, color: scheme.secondary),
                                ),
                                Expanded(child: Text(a, style: const TextStyle(fontSize: 15, height: 1.4))),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                  _Section(
                    icon: Icons.landscape_outlined,
                    title: context.tr('landscape'),
                    child: Text(d.landscape, style: const TextStyle(fontSize: 15, height: 1.45)),
                  ),
                  _Section(
                    icon: Icons.account_balance,
                    title: context.tr('significance'),
                    child: Text(d.significance, style: const TextStyle(fontSize: 15, height: 1.45)),
                  ),
                ],
              ),
            ),
          ),
          if (d.images.isNotEmpty) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                child: Text(context.tr('gallery'), style: Theme.of(context).textTheme.titleLarge),
              ),
            ),
            SliverToBoxAdapter(child: ImageGalleryStrip(images: d.images, heroPrefix: 'gallery-${d.id}')),
          ],
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (d.photoNote != null)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.gold.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.info_outline, size: 18, color: AppColors.gold),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              '${context.tr('photoNote')}: ${d.photoNote}',
                              style: const TextStyle(fontSize: 13, height: 1.4),
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (d.photoSource != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        '${context.tr('photoSource')}: ${d.photoSource}',
                        style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 12),
                      ),
                    ),
                ],
              ),
            ),
          ),
          if (related.isNotEmpty) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
                child: Text(context.tr('related'), style: Theme.of(context).textTheme.titleLarge),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 170,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  scrollDirection: Axis.horizontal,
                  itemCount: related.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, i) =>
                      DestinationCard(destination: related[i], width: 220, heroPrefix: 'related-${d.id}'),
                ),
              ),
            ),
          ],
          const SliverToBoxAdapter(child: SizedBox(height: 40)),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.icon, required this.title, required this.child});
  final IconData icon;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(top: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: scheme.primary),
              const SizedBox(width: 8),
              Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: scheme.primary)),
            ],
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class _RoundIcon extends StatelessWidget {
  const _RoundIcon({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: Material(
        color: Colors.black.withOpacity(0.35),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Padding(padding: const EdgeInsets.all(8), child: Icon(icon, color: Colors.white, size: 22)),
        ),
      ),
    );
  }
}
