import 'package:flutter/material.dart';

import 'smart_image.dart';

/// Horizontal strip of thumbnails. Tap one to open the full-screen viewer.
class ImageGalleryStrip extends StatelessWidget {
  const ImageGalleryStrip({super.key, required this.images, this.heroPrefix = 'gallery'});
  final List<String> images;
  final String heroPrefix;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: images.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) => GestureDetector(
          onTap: () => openFullScreenGallery(context, images, i, heroPrefix),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AspectRatio(
              aspectRatio: 1.4,
              child: Hero(tag: '$heroPrefix-$i', child: SmartImage(path: images[i], cacheWidth: 500)),
            ),
          ),
        ),
      ),
    );
  }
}

void openFullScreenGallery(BuildContext context, List<String> images, int index, String heroPrefix) {
  Navigator.of(context).push(PageRouteBuilder<void>(
    opaque: false,
    barrierColor: Colors.black,
    transitionDuration: const Duration(milliseconds: 280),
    pageBuilder: (_, __, ___) => FullScreenGallery(images: images, initialIndex: index, heroPrefix: heroPrefix),
    transitionsBuilder: (_, a, __, child) => FadeTransition(opacity: a, child: child),
  ));
}

class FullScreenGallery extends StatefulWidget {
  const FullScreenGallery({super.key, required this.images, required this.initialIndex, required this.heroPrefix});
  final List<String> images;
  final int initialIndex;
  final String heroPrefix;

  @override
  State<FullScreenGallery> createState() => _FullScreenGalleryState();
}

class _FullScreenGalleryState extends State<FullScreenGallery> {
  late final PageController _controller = PageController(initialPage: widget.initialIndex);
  late int _index = widget.initialIndex;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: widget.images.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (context, i) => InteractiveViewer(
              minScale: 1,
              maxScale: 4,
              child: Center(
                child: Hero(
                  tag: '${widget.heroPrefix}-$i',
                  child: SmartImage(path: widget.images[i], fit: BoxFit.contain),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const Spacer(),
                  Text('${_index + 1} / ${widget.images.length}', style: const TextStyle(color: Colors.white70)),
                  const SizedBox(width: 12),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
