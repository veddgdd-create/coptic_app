import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../../core/services/local_storage_service.dart';

class BibleApiService {
  final Dio _dio = Dio();
  final LocalStorageService _storage = LocalStorageService();

  // Public, free scripture API for getting chapters without auth keys
  static const String _apiBaseUrl = 'https://getbible.net/json';

  Future<List<String>> fetchChapterVerses(String bookName, int chapter) async {
    final cacheKey = '${bookName.toLowerCase()}_$chapter';
    
    // 1. Try reading from Offline Cache first if exists
    final cached = _storage.getCachedChapter(bookName, chapter);
    if (cached != null) {
      debugPrint("Retrieving $bookName Chapter $chapter from local cache.");
      final decoded = json.decode(cached);
      return List<String>.from(decoded as Iterable);
    }

    // 2. Otherwise fetch from Web API
    try {
      final response = await _dio.get(
        _apiBaseUrl,
        queryParameters: {
          'text': '$bookName $chapter',
          'version': 'kjv',
        },
      );

      if (response.statusCode == 200) {
        final rawBody = response.data.toString();
        // Handle jsonp wrappers from old legacy Bible servers if they exist
        String cleanedJson = rawBody;
        if (rawBody.startsWith('(') && rawBody.endsWith(');')) {
          cleanedJson = rawBody.substring(1, rawBody.length - 2);
        }

        final parsed = json.decode(cleanedJson);
        final List<String> verses = [];
        
        if (parsed['verses'] != null) {
          for (var item in parsed['verses']) {
            verses.add(item['text'] as String);
          }
        } else if (parsed['chapter'] != null) {
          final chapterData = parsed['chapter'] as Map<String, dynamic>;
          chapterData.forEach((key, value) {
            verses.add(value['verse'] as String);
          });
        }

        if (verses.isNotEmpty) {
          // Store in Local Cache for future offline usage
          await _storage.cacheChapter(bookName, chapter, json.encode(verses));
          return verses;
        }
      }
      
      // Fallback to offline hardcoded scriptures if server returns bad structure
      return _localScriptureFallback(bookName, chapter);
    } on DioException catch (e) {
      debugPrint("Bible API Error, falling back to local dataset: $e");
      return _localScriptureFallback(bookName, chapter);
    } catch (e) {
      debugPrint("Unexpected Bible error: $e");
      return _localScriptureFallback(bookName, chapter);
    }
  }

  List<String> _localScriptureFallback(String bookName, int chapter) {
    // Return structured default texts for key books
    final lower = bookName.toLowerCase();
    if (lower.contains('gen')) {
      return [
        "In the beginning God created the heaven and the earth.",
        "And the earth was without form, and void; and darkness was upon the face of the deep.",
        "And God said, Let there be light: and there was light.",
        "And God saw the light, that it was good: and God divided the light from the darkness.",
        "And God called the light Day, and the darkness he called Night."
      ];
    } else if (lower.contains('mat') || lower.contains('john')) {
      return [
        "In the beginning was the Word, and the Word was with God, and the Word was God.",
        "The same was in the beginning with God.",
        "All things were made by him; and without him was not any thing made that was made.",
        "In him was life; and the life was the light of men.",
        "And the light shineth in darkness; and the darkness comprehended it not."
      ];
    }
    return [
      "Blessed is the man who walks not in the counsel of the ungodly.",
      "But his delight is in the law of the Lord, and in His law he meditates day and night.",
      "He shall be like a tree planted by the rivers of water, that brings forth its fruit in its season."
    ];
  }
}
