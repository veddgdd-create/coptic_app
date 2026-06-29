import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/local_storage_service.dart';
import '../services/firebase_service.dart';

class FavoritesNotifier extends StateNotifier<List<String>> {
  final LocalStorageService _storage = LocalStorageService();
  final FirebaseService _firebase = FirebaseService();

  FavoritesNotifier() : super([]) {
    _loadFavorites();
  }

  void _loadFavorites() {
    state = _storage.getFavorites();
  }

  Future<void> toggleFavorite(String itemKey) async {
    if (state.contains(itemKey)) {
      state = state.where((item) => item != itemKey).toList();
    } else {
      state = [...state, itemKey];
    }
    // Save to Hive locally
    await _storage.saveFavorites(state);

    // Sync to Firestore if signed in
    final user = _firebase.currentUser;
    if (user != null) {
      await _firebase.syncLocalFavorites(user.uid, state);
    }
  }

  bool isFavorite(String itemKey) {
    return state.contains(itemKey);
  }
}

final favoritesProvider = StateNotifierProvider<FavoritesNotifier, List<String>>((ref) {
  return FavoritesNotifier();
});
