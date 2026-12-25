import '../data/destination_data.dart';
import '../data/province_data.dart';
import '../models/destination.dart';
import 'strings.dart';

/// Builds one lowercase string with everything a user could search for.
String _haystack(Destination d) {
  final p = provinceById(d.provinceId);
  final region = p == null ? '' : regionById(p.regionId).name;
  final cats = d.categories
      .map((c) => '${categoryLabelMap[c]!['en']} ${categoryLabelMap[c]!['km']}')
      .join(' ');
  return [
    d.name,
    d.shortDescription,
    d.landscape,
    d.significance,
    d.attractions.join(' '),
    p?.name ?? '',
    p?.khmerName ?? '',
    p?.capital ?? '',
    region,
    cats,
  ].join(' ').toLowerCase();
}

/// Every word typed must appear somewhere in the destination's text.
/// Optionally restrict to one category.
List<Destination> searchDestinations(String query, {DestCategory? category}) {
  final words = query.toLowerCase().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
  return destinations.where((d) {
    if (category != null && !d.categories.contains(category)) return false;
    if (words.isEmpty) return true;
    final h = _haystack(d);
    return words.every(h.contains);
  }).toList();
}
