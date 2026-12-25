import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// App-wide state: favorites, recently viewed, theme and language.
/// Everything is persisted locally with shared_preferences.
class AppState extends ChangeNotifier {
  AppState._(this._prefs, this._favorites, this._recent, this._themeMode, this._language);

  static const _kFavorites = 'favorites';
  static const _kRecent = 'recent';
  static const _kTheme = 'theme';
  static const _kLang = 'lang';
  static const int maxRecent = 8;

  final SharedPreferences _prefs;
  final Set<String> _favorites;
  final List<String> _recent;
  ThemeMode _themeMode;
  String _language;

  static Future<AppState> load() async {
    final prefs = await SharedPreferences.getInstance();
    final themeName = prefs.getString(_kTheme) ?? 'system';
    return AppState._(
      prefs,
      (prefs.getStringList(_kFavorites) ?? <String>[]).toSet(),
      List<String>.from(prefs.getStringList(_kRecent) ?? <String>[]),
      ThemeMode.values.firstWhere((m) => m.name == themeName, orElse: () => ThemeMode.system),
      prefs.getString(_kLang) ?? 'en',
    );
  }

  // ---- favorites ----
  Set<String> get favorites => Set.unmodifiable(_favorites);
  bool isFavorite(String id) => _favorites.contains(id);

  void toggleFavorite(String id) {
    if (!_favorites.remove(id)) _favorites.add(id);
    _prefs.setStringList(_kFavorites, _favorites.toList());
    notifyListeners();
  }

  void clearFavorites() {
    _favorites.clear();
    _prefs.setStringList(_kFavorites, <String>[]);
    notifyListeners();
  }

  // ---- recently viewed ----
  List<String> get recent => List.unmodifiable(_recent);

  void addRecent(String id) {
    _recent.remove(id);
    _recent.insert(0, id);
    if (_recent.length > maxRecent) _recent.removeRange(maxRecent, _recent.length);
    _prefs.setStringList(_kRecent, _recent);
    notifyListeners();
  }

  void clearRecent() {
    _recent.clear();
    _prefs.setStringList(_kRecent, <String>[]);
    notifyListeners();
  }

  // ---- theme ----
  ThemeMode get themeMode => _themeMode;
  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    _prefs.setString(_kTheme, mode.name);
    notifyListeners();
  }

  // ---- language ('en' or 'km') ----
  String get language => _language;
  bool get isKhmer => _language == 'km';
  void setLanguage(String code) {
    _language = code;
    _prefs.setString(_kLang, code);
    notifyListeners();
  }
}

/// Makes [AppState] available to every widget below it.
class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child}) : super(notifier: state);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope not found above this context');
    return scope!.notifier!;
  }
}
