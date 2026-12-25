/// Categories that make sense for the supplied content.
enum DestCategory {
  heritage, // temples, ancient sites, historical places
  nature, // forests, mountains, parks, landscapes
  waterfalls, // waterfalls and lakes
  beaches, // beaches and islands
  rivers, // Mekong, Tonle Sap, wetlands, wildlife on the water
  culture, // markets, crafts, rural life, towns
}

class Destination {
  const Destination({
    required this.id,
    required this.name,
    required this.provinceId,
    required this.categories,
    required this.shortDescription,
    required this.attractions,
    required this.landscape,
    required this.significance,
    required this.images,
    this.photoSource,
    this.photoNote,
  });

  final String id;
  final String name;
  final String provinceId;
  final List<DestCategory> categories;

  /// One-line summary shown on cards.
  final String shortDescription;

  /// Famous places / attractions listed in the guide for this province.
  final List<String> attractions;

  /// Landscape & environment text from the guide.
  final String landscape;

  /// Cultural / historical significance text from the guide.
  final String significance;

  /// Asset paths. May be empty when no photo was supplied.
  final List<String> images;

  /// Website the photo came from (credit shown in the app).
  final String? photoSource;

  /// Honest note when a photo could not be matched with full confidence.
  final String? photoNote;

  String? get mainImage => images.isEmpty ? null : images.first;
}
