# Explore Cambodia 🇰🇭 (Flutter)

A tourism discovery app built **only from your "Cambodia 25 Provinces & Capital Visual Guide" PDF**:
24 provinces + Phnom Penh, 5 regions, 25 featured destinations, Khmer province names, and the photos
cropped from your slides. Material 3 · green / beige / gold · light + dark · English + Khmer UI.

## 1. Run it

You need Flutter 3.22 or newer (`flutter --version`).

```bash
cd explore_cambodia
flutter create --org com.example --project-name explore_cambodia .   # adds android/ and ios/ folders
flutter pub get
flutter run
```

`flutter create .` keeps your `lib/`, `assets/` and `pubspec.yaml`. If it adds a different
`test/widget_test.dart`, replace it with the one in this project (it tests the data).

Build an APK: `flutter build apk --release`

## 2. Features

| Tab | What it does |
|---|---|
| Home | Angkor hero, search, category chips, Popular, Regions, Recommended, Recently viewed |
| Explore | Live search (name, province, Khmer name, landmark, capital, category, keywords) + category filters |
| Provinces | All 25 divisions grouped by the guide's 5 regions → province page with capital, facts, famous places, destinations |
| Favorites | Save / remove, kept after restart |
| About | Language (English / ខ្មែរ), theme (system / light / dark), photo credits, clear data |

Destination page: large photo, province link, categories, description, capital, attractions, landscape,
cultural significance, photo gallery with full-screen pinch-zoom, related places, favorite, copy details.

Not included on purpose: interactive map (your guide has no coordinates, and I will not invent them) and
share-sheet (copy-to-clipboard instead, to avoid an extra dependency).

## 3. Dependencies

Only one: `shared_preferences` (stores favorites, recently viewed, theme, language). Installed by `flutter pub get`.

## 4. Project structure

```
lib/
  main.dart
  app/            app.dart, theme/app_theme.dart, routing/app_router.dart
  models/         destination.dart, province.dart
  data/           province_data.dart (25 provinces, 5 regions), destination_data.dart (25 destinations)
  services/       app_state.dart (favorites, recents, theme, language)
  utils/          strings.dart (EN/KM labels), search.dart
  widgets/        destination_card, search_bar, category_chip, image_gallery, smart_image, ...
  screens/        shell, home, explore, provinces, destination_detail, favorites, profile
assets/images/provinces/   the photos
test/widget_test.dart      data + search tests (run: flutter test)
```

## 5. Add a destination

1. Put the photo in `assets/images/provinces/` (e.g. `bayon.jpg`).
2. In `lib/data/destination_data.dart` add:

```dart
Destination(
  id: 'bayon',
  name: 'Bayon Temple',
  provinceId: 'siem-reap',          // must match an id in province_data.dart
  categories: [DestCategory.heritage],
  shortDescription: '...',
  attractions: ['...'],
  landscape: '...',
  significance: '...',
  images: ['${_p}bayon.jpg'],       // several images = gallery
  photoSource: 'where the photo came from',
),
```
3. Hot restart. It appears in Explore, search, its province page and Home (if listed in `_popularIds` / `_recommendedIds` in `home_screen.dart`).

## 6. Replace or update photos

Overwrite the file in `assets/images/provinces/` with a new one **of the same name** (JPG, ideally 1400 px wide),
then fully stop and re-run. To use a new filename, change the path in `destination_data.dart`.

## 7. Photos that need your attention

These could not be matched with full confidence (the app also shows a "Photo note" on each page):

- **Stung Treng** and **Pursat** – the images did not load in your PDF (broken image icons). They show a
  "Photo coming soon" placeholder. Add `stung-treng.jpg` / `pursat.jpg` and list them in `images`.
- **Oddar Meanchey** – the source file is named *Pu Mat National Park, Annamese Cordillera, Vietnam* (Britannica).
  It may not show Cambodia. Consider replacing it.
- **Prey Veng and Svay Rieng** – your guide uses one photo for both provinces.
- **Phnom Penh, Battambang, Pailin, Mondulkiri, Kampot, Preah Sihanouk, Koh Kong** – the guide does not name the exact
  place in the photo, so those destination names are kept general.
- **Kampong Speu** – the image is a poster graphic that already contains text.
- Photos were cropped from slide images in the PDF, so some are lower resolution than the originals.
- Guide text is English only; Khmer is used for UI labels and province names (as written in the guide).

Photo credits (site per photo) are listed in the About tab. Check each site's licence before publishing the app.

## 8. Troubleshooting

- **Images missing / "Unable to load asset"** → stop the app completely and run again (assets are bundled at build time); check `flutter: assets:` in `pubspec.yaml`.
- **`flutter create` complains about the folder name** → the project name must be `explore_cambodia`.
- **Khmer shows as boxes** → use a device/emulator with Khmer fonts (all recent Android/iOS versions have them).
- **Gradle / Android SDK errors** → run `flutter doctor` and fix what it lists.
- **Old Flutter errors on `surfaceContainerHighest` or `WidgetState`** → upgrade: `flutter upgrade`.
- Run tests: `flutter test`.
