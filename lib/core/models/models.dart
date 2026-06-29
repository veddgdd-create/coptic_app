import 'package:flutter/foundation.dart';

@immutable
class BibleBook {
  final String name;
  final String testament;
  final int chaptersCount;
  final double progress;
  final String icon;

  const BibleBook({
    required this.name,
    required this.testament,
    required this.chaptersCount,
    required this.progress,
    required this.icon,
  });

  factory BibleBook.fromJson(Map<String, dynamic> json) {
    return BibleBook(
      name: json['name'] as String,
      testament: json['testament'] as String,
      chaptersCount: json['chaptersCount'] as int,
      progress: (json['progress'] as num).toDouble(),
      icon: json['icon'] as String,
    );
  }
}

@immutable
class AgpeyaHour {
  final String id;
  final String title;
  final String copticTitle;
  final String subtitle;
  final String time;
  final String icon;
  final String description;
  final List<Psalm> psalms;
  final String gospel;

  const AgpeyaHour({
    required this.id,
    required this.title,
    required this.copticTitle,
    required this.subtitle,
    required this.time,
    required this.icon,
    required this.description,
    required this.psalms,
    required this.gospel,
  });
}

@immutable
class Psalm {
  final int number;
  final String text;

  const Psalm({
    required this.number,
    required this.text,
  });
}

@immutable
class PopeSuccession {
  final int number;
  final String name;
  final String years;
  final String achievement;
  final String context;
  final String image;

  const PopeSuccession({
    required this.number,
    required this.name,
    required this.years,
    required this.achievement,
    required this.context,
    required this.image,
  });
}

@immutable
class ParishLocation {
  final String name;
  final String address;
  final String phone;
  final String distance;
  final double lat;
  final double lng;

  const ParishLocation({
    required this.name,
    required this.address,
    required this.phone,
    required this.distance,
    required this.lat,
    required this.lng,
  });
}

@immutable
class HymnTrack {
  final String id;
  final String title;
  final String category;
  final String duration;
  final HymnLyrics lyrics;

  const HymnTrack({
    required this.id,
    required this.title,
    required this.category,
    required this.duration,
    required this.lyrics,
  });
}

@immutable
class HymnLyrics {
  final String english;
  final String coptic;
  final String arabic;

  const HymnLyrics({
    required this.english,
    required this.coptic,
    required this.arabic,
  });
}

@immutable
class Commemoration {
  final String id;
  final String title;
  final String description;
  final String icon;

  const Commemoration({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
  });
}

@immutable
class EducationCourse {
  final String id;
  final String title;
  final String subtitle;
  final String duration;
  final String difficulty;
  final double progress;
  final String image;

  const EducationCourse({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.duration,
    required this.difficulty,
    required this.progress,
    required this.image,
  });
}
