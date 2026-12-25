import 'package:flutter/material.dart';

import '../../app/theme/app_theme.dart';
import '../../data/destination_data.dart';
import '../../data/province_data.dart';
import '../../services/app_state.dart';
import '../../utils/strings.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final scheme = Theme.of(context).colorScheme;
    final khmer = state.isKhmer;

    // Photo credits: one line per photo source, from the guide's "Image Sources" slides.
    final credits = <String>[
      for (final d in destinations)
        if (d.photoSource != null && d.images.isNotEmpty)
          '${provinceById(d.provinceId)?.title(khmer) ?? d.name} — ${d.photoSource}',
    ];

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: [
          Text(context.tr('navAbout'), style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: AppColors.deepGreen, borderRadius: BorderRadius.circular(22)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('KINGDOM OF CAMBODIA',
                    style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.w800, letterSpacing: 1.4, fontSize: 12)),
                const SizedBox(height: 8),
                Text(context.tr('appName'),
                    style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800)),
                const SizedBox(height: 10),
                Text(context.tr('aboutBody'), style: const TextStyle(color: Colors.white70, height: 1.45)),
                const SizedBox(height: 16),
                Row(
                  children: const [
                    _Stat(value: '25', label: 'Divisions'),
                    _Stat(value: '24+1', label: 'Provinces + capital'),
                    _Stat(value: '5', label: 'Regions'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(context.tr('language'), style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'en', label: Text('English')),
              ButtonSegment(value: 'km', label: Text('ខ្មែរ')),
            ],
            selected: {state.language},
            onSelectionChanged: (s) => state.setLanguage(s.first),
          ),
          const SizedBox(height: 22),
          Text(context.tr('theme'), style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          SegmentedButton<ThemeMode>(
            segments: [
              ButtonSegment(value: ThemeMode.system, label: Text(context.tr('system')), icon: const Icon(Icons.brightness_auto)),
              ButtonSegment(value: ThemeMode.light, label: Text(context.tr('light')), icon: const Icon(Icons.light_mode)),
              ButtonSegment(value: ThemeMode.dark, label: Text(context.tr('dark')), icon: const Icon(Icons.dark_mode)),
            ],
            selected: {state.themeMode},
            onSelectionChanged: (s) => state.setThemeMode(s.first),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: state.favorites.isEmpty ? null : state.clearFavorites,
                  child: Text(context.tr('clearFavorites')),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: state.recent.isEmpty ? null : state.clearRecent,
                  child: Text(context.tr('clearRecent')),
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          Text(context.tr('credits'), style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(context.tr('creditsHint'), style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13)),
          const SizedBox(height: 10),
          for (final c in credits)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Text(c, style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13)),
            ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: const TextStyle(color: AppColors.gold, fontSize: 24, fontWeight: FontWeight.w800)),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }
}
