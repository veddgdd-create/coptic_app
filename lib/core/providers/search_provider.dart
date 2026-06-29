import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../constants/data.dart';
import '../services/local_storage_service.dart';

class SearchResult {
  final String title;
  final String subtitle;
  final String category; // 'Bible', 'Agpeya', 'Popes', 'Hymns', 'Synaxarium'
  final String routePath;

  SearchResult({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.routePath,
  });
}

class SearchNotifier extends StateNotifier<List<SearchResult>> {
  final LocalStorageService _storage = LocalStorageService();

  SearchNotifier() : super([]);

  void performSearch(String query) {
    if (query.trim().isEmpty) {
      state = [];
      return;
    }

    final lower = query.toLowerCase();
    final List<SearchResult> results = [];

    // 1. Search Bible books
    for (var book in kBibleBooks) {
      if (book.name.toLowerCase().contains(lower) ||
          book.testament.toLowerCase().contains(lower)) {
        results.add(SearchResult(
          title: book.name,
          subtitle:
              "${book.testament} Testament • ${book.chaptersCount} Chapters",
          category: "Bible",
          routePath: "/bible",
        ));
      }
    }

    // 2. Search Agpeya hour contents
    for (var hour in kAgpeyaHours) {
      if (hour.title.toLowerCase().contains(lower) ||
          hour.subtitle.toLowerCase().contains(lower) ||
          hour.description.toLowerCase().contains(lower)) {
        results.add(SearchResult(
          title: "${hour.title} (${hour.copticTitle})",
          subtitle: hour.description,
          category: "Agpeya",
          routePath: "/agpeya",
        ));
      }
      for (var psalm in hour.psalms) {
        if (psalm.text.toLowerCase().contains(lower)) {
          results.add(SearchResult(
            title: "${hour.title} - Psalm ${psalm.number}",
            subtitle: psalm.text,
            category: "Agpeya",
            routePath: "/agpeya",
          ));
        }
      }
    }

    // 3. Search Popes list
    for (var pope in kPopesSuccession) {
      if (pope.name.toLowerCase().contains(lower) ||
          pope.achievement.toLowerCase().contains(lower) ||
          pope.context.toLowerCase().contains(lower)) {
        results.add(SearchResult(
          title: "${pope.number}. ${pope.name}",
          subtitle: "${pope.years} • ${pope.achievement}",
          category: "Popes",
          routePath: "/home",
        ));
      }
    }

    // 4. Search Hymns
    for (var track in kHymnsLibrary) {
      if (track.title.toLowerCase().contains(lower) ||
          track.category.toLowerCase().contains(lower) ||
          track.lyrics.english.toLowerCase().contains(lower) ||
          track.lyrics.arabic.contains(query) ||
          track.lyrics.coptic.toLowerCase().contains(lower)) {
        results.add(SearchResult(
          title: track.title,
          subtitle:
              "Category: ${track.category} • Lyrics excerpt: ${track.lyrics.english}",
          category: "Hymns",
          routePath: "/hymns",
        ));
      }
    }

    // 5. Search Synaxarium Commemorations
    for (var comm in kTodayCommemorations) {
      if (comm.title.toLowerCase().contains(lower) ||
          comm.description.toLowerCase().contains(lower)) {
        results.add(SearchResult(
          title: comm.title,
          subtitle: comm.description,
          category: "Synaxarium",
          routePath: "/home",
        ));
      }
    }

    // Add search to cache history
    _storage.addSearchQuery(query);

    state = results;
  }
}

final searchProvider =
    StateNotifierProvider<SearchNotifier, List<SearchResult>>((ref) {
  return SearchNotifier();
});
