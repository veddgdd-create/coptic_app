import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/local_storage_service.dart';

class ThemeNotifier extends StateNotifier<bool> {
  final LocalStorageService _storage = LocalStorageService();

  ThemeNotifier() : super(false) {
    _loadTheme();
  }

  void _loadTheme() {
    state = _storage.isDarkMode();
  }

  Future<void> toggleTheme() async {
    state = !state;
    await _storage.setDarkMode(state);
  }
}

final themeProvider = StateNotifierProvider<ThemeNotifier, bool>((ref) {
  return ThemeNotifier();
});
