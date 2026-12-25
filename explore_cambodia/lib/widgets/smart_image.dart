import 'package:flutter/material.dart';

import '../utils/strings.dart';

/// Loads a bundled photo with a gentle fade-in and a friendly fallback.
/// When [path] is null (no photo supplied yet) it shows a clean placeholder
/// instead of a broken image.
class SmartImage extends StatelessWidget {
  const SmartImage({
    super.key,
    required this.path,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.cacheWidth,
  });

  final String? path;
  final BoxFit fit;
  final Alignment alignment;

  /// Decode width hint to keep memory low on long lists.
  final int? cacheWidth;

  @override
  Widget build(BuildContext context) {
    if (path == null) return const PhotoPlaceholder();
    return Image.asset(
      path!,
      fit: fit,
      alignment: alignment,
      cacheWidth: cacheWidth,
      gaplessPlayback: true,
      frameBuilder: (context, child, frame, sync) {
        if (sync) return child;
        return AnimatedOpacity(
          opacity: frame == null ? 0 : 1,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          child: child,
        );
      },
      errorBuilder: (context, error, stack) => const PhotoPlaceholder(),
    );
  }
}

class PhotoPlaceholder extends StatelessWidget {
  const PhotoPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [scheme.primaryContainer, scheme.surfaceContainerHighest],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.landscape_outlined, size: 36, color: scheme.onPrimaryContainer.withOpacity(0.6)),
            const SizedBox(height: 6),
            Text(
              context.tr('photoSoon'),
              style: TextStyle(fontSize: 12, color: scheme.onPrimaryContainer.withOpacity(0.7)),
            ),
          ],
        ),
      ),
    );
  }
}
