import 'package:hive_flutter/hive_flutter.dart';

class LocalStorageService {
  static final LocalStorageService _instance = LocalStorageService._internal();
  factory LocalStorageService() => _instance;
  LocalStorageService._internal();

  late Box _settingsBox;
  late Box _bibleCacheBox;
  late Box _favoritesBox;

  Future<void> init() async {
    await Hive.initFlutter();
    _settingsBox = await Hive.openBox('settings');
    _bibleCacheBox = await Hive.openBox('bible_cache');
    _favoritesBox = await Hive.openBox('bookmarks');
  }

  // --- Theme & Language settings ---
  
  bool isDarkMode() {
    return _settingsBox.get('darkMode', defaultValue: false) as bool;
  }

  Future<void> setDarkMode(bool val) async {
    await _settingsBox.put('darkMode', val);
  }

  String getLanguageCode() {
    return _settingsBox.get('langCode', defaultValue: 'en') as String;
  }

  Future<void> setLanguageCode(String code) async {
    await _settingsBox.put('langCode', code);
  }

  double getFontSizeMultiplier() {
    return _settingsBox.get('fontSizeMultiplier', defaultValue: 1.0) as double;
  }

  Future<void> setFontSizeMultiplier(double multiplier) async {
    await _settingsBox.put('fontSizeMultiplier', multiplier);
  }

  // --- Favorites management ---

  List<String> getFavorites() {
    final list = _favoritesBox.get('items', defaultValue: <String>[]);
    return List<String>.from(list as Iterable);
  }

  Future<void> saveFavorites(List<String> items) async {
    await _favoritesBox.put('items', items);
  }

  Future<void> toggleFavorite(String itemKey) async {
    final list = getFavorites();
    if (list.contains(itemKey)) {
      list.remove(itemKey);
    } else {
      list.add(itemKey);
    }
    await saveFavorites(list);
  }

  // --- Bible caching ---

  String? getCachedChapter(String bookName, int chapter) {
    return _bibleCacheBox.get('${bookName}_$chapter') as String?;
  }

  Future<void> cacheChapter(String bookName, int chapter, String jsonContent) async {
    await _bibleCacheBox.put('${bookName}_$chapter', jsonContent);
  }

  // --- Search History ---

  List<String> getSearchHistory() {
    final list = _settingsBox.get('search_history', defaultValue: <String>[]);
    return List<String>.from(list as Iterable);
  }

  Future<void> addSearchQuery(String query) async {
    final list = getSearchHistory();
    if (list.contains(query)) list.remove(query);
    list.insert(0, query);
    if (list.length > 10) list.removeLast(); // Keep top 10 search queries
    await _settingsBox.put('search_history', list);
  }

  Future<void> clearSearchHistory() async {
    await _settingsBox.put('search_history', <String>[]);
  }
}
