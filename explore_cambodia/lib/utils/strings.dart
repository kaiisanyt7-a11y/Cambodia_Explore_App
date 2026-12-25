import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../models/province.dart';
import '../services/app_state.dart';

/// UI labels in English and Khmer. Guide content (descriptions, attractions)
/// stays in English because the supplied guide is in English; province names
/// are also shown in Khmer, exactly as written in the guide.
const Map<String, Map<String, String>> _strings = {
  'en': {
    'appName': 'Explore Cambodia',
    'tagline': 'Provinces, capitals, landmarks and landscapes',
    'navHome': 'Home',
    'navExplore': 'Explore',
    'navProvinces': 'Provinces',
    'navFavorites': 'Favorites',
    'navAbout': 'About',
    'searchHint': 'Search places, provinces, landmarks…',
    'popular': 'Popular destinations',
    'recommended': 'Recommended places',
    'recent': 'Recently viewed',
    'categories': 'Explore by category',
    'regions': 'Explore by region',
    'all': 'All',
    'seeAll': 'See all',
    'capital': 'Capital',
    'attractions': 'Famous attractions',
    'landscape': 'Landscape & environment',
    'significance': 'Cultural & historical significance',
    'gallery': 'Photo gallery',
    'related': 'Related destinations',
    'province': 'Province',
    'destinationsIn': 'Destinations in this province',
    'language': 'Language',
    'theme': 'Theme',
    'system': 'System',
    'light': 'Light',
    'dark': 'Dark',
    'noFavorites': 'No favorites yet',
    'noFavoritesHint': 'Tap the heart on any destination to save it here.',
    'noResults': 'No places found',
    'noResultsHint': 'Try a different word, province or category.',
    'credits': 'Photo credits',
    'creditsHint': 'Photos come from the sources listed in your visual guide.',
    'about': 'About this app',
    'aboutBody':
        'Explore Cambodia is built from the “Cambodia 25 Provinces & Capital Visual Guide”: 24 provinces plus the capital Phnom Penh, grouped in 5 regions.',
    'clearFavorites': 'Clear favorites',
    'clearRecent': 'Clear recently viewed',
    'copied': 'Details copied to clipboard',
    'copy': 'Copy details',
    'photoSoon': 'Photo coming soon',
    'photoNote': 'Photo note',
    'photoSource': 'Photo source',
    'provincesCount': 'provinces',
    'places': 'places',
    'facts': 'Quick facts',
    'famousPlaces': 'Famous places',
    'results': 'results',
  },
  'km': {
    'appName': 'ស្វែងរកកម្ពុជា',
    'tagline': 'ខេត្ត រាជធានី ទីតាំងល្បី និងទេសភាព',
    'navHome': 'ទំព័រដើម',
    'navExplore': 'ស្វែងរក',
    'navProvinces': 'ខេត្ត',
    'navFavorites': 'ចំណូលចិត្ត',
    'navAbout': 'អំពី',
    'searchHint': 'ស្វែងរកទីតាំង ខេត្ត…',
    'popular': 'ទីតាំងពេញនិយម',
    'recommended': 'ទីតាំងណែនាំ',
    'recent': 'បានមើលថ្មីៗ',
    'categories': 'ស្វែងរកតាមប្រភេទ',
    'regions': 'ស្វែងរកតាមតំបន់',
    'all': 'ទាំងអស់',
    'seeAll': 'មើលទាំងអស់',
    'capital': 'ទីរួមខេត្ត',
    'attractions': 'ទីតាំងល្បីៗ',
    'landscape': 'ទេសភាព និងបរិស្ថាន',
    'significance': 'សារៈសំខាន់វប្បធម៌ និងប្រវត្តិសាស្ត្រ',
    'gallery': 'វិចិត្រសាលរូបភាព',
    'related': 'ទីតាំងពាក់ព័ន្ធ',
    'province': 'ខេត្ត',
    'destinationsIn': 'ទីតាំងក្នុងខេត្តនេះ',
    'language': 'ភាសា',
    'theme': 'ទម្រង់ពណ៌',
    'system': 'តាមប្រព័ន្ធ',
    'light': 'ភ្លឺ',
    'dark': 'ងងឹត',
    'noFavorites': 'មិនទាន់មានចំណូលចិត្តទេ',
    'noFavoritesHint': 'ចុចរូបបេះដូងលើទីតាំងណាមួយ ដើម្បីរក្សាទុកនៅទីនេះ។',
    'noResults': 'រកមិនឃើញទីតាំង',
    'noResultsHint': 'សូមសាកល្បងពាក្យ ខេត្ត ឬប្រភេទផ្សេងទៀត។',
    'credits': 'ប្រភពរូបភាព',
    'creditsHint': 'រូបភាពមកពីប្រភពដែលបានបញ្ជាក់ក្នុងឯកសារណែនាំរបស់អ្នក។',
    'about': 'អំពីកម្មវិធីនេះ',
    'aboutBody':
        'ស្វែងរកកម្ពុជា បង្កើតពីឯកសារ “Cambodia 25 Provinces & Capital Visual Guide”៖ ២៤ខេត្ត និងរាជធានីភ្នំពេញ ក្នុង ៥តំបន់។',
    'clearFavorites': 'សម្អាតចំណូលចិត្ត',
    'clearRecent': 'សម្អាតបានមើលថ្មីៗ',
    'copied': 'បានចម្លងព័ត៌មាន',
    'copy': 'ចម្លងព័ត៌មាន',
    'photoSoon': 'រូបភាពនឹងមកដល់ឆាប់ៗ',
    'photoNote': 'កំណត់ចំណាំរូបភាព',
    'photoSource': 'ប្រភពរូបភាព',
    'provincesCount': 'ខេត្ត',
    'places': 'ទីតាំង',
    'facts': 'ព័ត៌មានរហ័ស',
    'famousPlaces': 'ទីតាំងល្បីៗ',
    'results': 'លទ្ធផល',
  },
};

const Map<DestCategory, Map<String, String>> categoryLabelMap = {
  DestCategory.heritage: {'en': 'Temples & Heritage', 'km': 'ប្រាសាទ និងបេតិកភណ្ឌ'},
  DestCategory.nature: {'en': 'Nature & Landscapes', 'km': 'ធម្មជាតិ និងទេសភាព'},
  DestCategory.waterfalls: {'en': 'Waterfalls', 'km': 'ទឹកធ្លាក់'},
  DestCategory.beaches: {'en': 'Beaches & Islands', 'km': 'ឆ្នេរ និងកោះ'},
  DestCategory.rivers: {'en': 'Rivers & Wetlands', 'km': 'ទន្លេ និងវាលសើម'},
  DestCategory.culture: {'en': 'Culture & Towns', 'km': 'វប្បធម៌ និងទីក្រុង'},
};

const Map<DestCategory, IconData> categoryIcons = {
  DestCategory.heritage: Icons.temple_buddhist_outlined,
  DestCategory.nature: Icons.forest_outlined,
  DestCategory.waterfalls: Icons.water_outlined,
  DestCategory.beaches: Icons.beach_access_outlined,
  DestCategory.rivers: Icons.sailing_outlined,
  DestCategory.culture: Icons.storefront_outlined,
};

extension BuildContextStrings on BuildContext {
  /// Translate a UI label using the language chosen in the app.
  String tr(String key) {
    final lang = AppScope.of(this).language;
    return _strings[lang]?[key] ?? _strings['en']![key] ?? key;
  }

  bool get isKhmer => AppScope.of(this).isKhmer;

  String categoryLabel(DestCategory c) {
    final lang = AppScope.of(this).language;
    return categoryLabelMap[c]![lang] ?? categoryLabelMap[c]!['en']!;
  }
}

extension ProvinceNames on Province {
  /// Title in the chosen language (Khmer name in Khmer mode).
  String title(bool khmer) => khmer ? khmerName : name;

  /// The other-language name, shown as a smaller subtitle.
  String subtitle(bool khmer) => khmer ? name : khmerName;
}
