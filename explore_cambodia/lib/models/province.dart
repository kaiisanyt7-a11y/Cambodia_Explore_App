class Region {
  const Region({required this.id, required this.number, required this.name, required this.tagline});
  final String id;
  final int number;
  final String name;
  final String tagline;
}

class Province {
  const Province({
    required this.id,
    required this.name,
    required this.khmerName,
    required this.regionId,
    required this.capital,
    required this.kicker,
    this.isCapitalCity = false,
    this.facts = const [],
  });

  final String id;
  final String name;
  final String khmerName;
  final String regionId;

  /// Administrative capital as written in the guide.
  final String capital;

  /// Short label that appears above the province title in the guide.
  final String kicker;
  final bool isCapitalCity;

  /// Extra facts from the guide (area, number of khans, etc.).
  final List<String> facts;
}
