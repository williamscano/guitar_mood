import 'dart:ui';

import 'package:guitar_mood/styles/app_styles.dart';

enum Mood { amor, desamor, pasion, calma }

class Song {
  final String id;
  final String title;
  final String artist;
  final List<String> chords;
  final Mood mood;
  final String imageUrl;
  final String lyrics;
  int progressPercentage;
  final String level;

  Song({
    this.id = '', // Id par usar Firestore
    required this.title,
    required this.artist,
    required this.chords,
    required this.mood,
    required this.imageUrl,
    required this.lyrics,
    this.progressPercentage = 0,
    this.level = 'Principiante',
  });

  // ========================================================
  // HelPERS para Firestore
  // ========================================================

  /// Para guardar en Firestore (no incluye id ni progreso: el id es el doc,
  /// y el progreso se guarda en /users/{uid}/favorites/{id})
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'artist': artist,
      'chords': chords,
      'mood': mood.name,
      'imageUrl': imageUrl,
      'lyrics': lyrics,
      'level': level,
    };
  }

  /// Para leer de Firestore
  factory Song.fromMap(Map<String, dynamic> data, String id) {
    return Song(
      id: id,
      title: data['title'] ?? '',
      artist: data['artist'] ?? '',
      chords: List<String>.from(data['chords'] ?? []),
      mood: Mood.values.firstWhere(
        (m) => m.name == data['mood'],
        orElse: () => Mood.amor,
      ),
      imageUrl: data['imageUrl'] ?? '',
      lyrics: data['lyrics'] ?? '',
      progressPercentage: (data['progressPercentage'] as num?)?.toInt() ?? 0,
      level: data['level'] ?? 'Principiante',
    );
  }

  /// Copia con cambios (útil para actualizar progreso sin mutar)
  Song copyWith({
    String? id,
    String? title,
    String? artist,
    List<String>? chords,
    Mood? mood,
    String? imageUrl,
    String? lyrics,
    // int? progressPercentage, // <-- Ya no lo uso, porque se guarda en /users/{uid}/favorites/{id}
    String? level,
  }) {
    return Song(
      id: id ?? this.id,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      chords: chords ?? this.chords,
      mood: mood ?? this.mood,
      imageUrl: imageUrl ?? this.imageUrl,
      lyrics: lyrics ?? this.lyrics,
      // progressPercentage: progressPercentage ?? this.progressPercentage, // <-- Ya no lo uso, porque se guarda en /users/{uid}/favorites/{id}
      level: level ?? this.level,
    );
  }
}

//Método auxiliar para obtener el nombre del estado.
extension MoodExtension on Mood {
  String get displayName {
    switch (this) {
      case Mood.amor:
        return 'Amor ❤️';
      case Mood.desamor:
        return 'Desamor 💔';
      case Mood.pasion:
        return 'Pasión 🔥';
      case Mood.calma:
        return 'Calma 🧘';
    }
  }
}

//Método para obtener el color asociado a cada estado de ánimo.
extension MoodColorExtension on Mood {
  Color get color {
    switch (this) {
      case Mood.amor:
        return AppStyles.amorColor;
      case Mood.desamor:
        return AppStyles.desamorColor;
      case Mood.pasion:
        return AppStyles.pasionColor;
      case Mood.calma:
        return AppStyles.calmaColor;
    }
  }
}
