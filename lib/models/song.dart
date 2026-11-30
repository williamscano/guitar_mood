import 'dart:ui';

import 'package:guitar_mood/styles/app_styles.dart';

enum Mood { amor, desamor, pasion, calma }

class Song {
  final String title;
  final String artist;
  final List<String> chords;
  final Mood mood;
  final String imageUrl;
  final String lyrics;
  int progressPercentage;
  final String level;

  Song({
    required this.title,
    required this.artist,
    required this.chords,
    required this.mood,
    required this.imageUrl,
    required this.lyrics,
    this.progressPercentage = 0,
    this.level = 'Principiante',
  });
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
//Mètodo para obtener el color asociado a cada estado de ánimo.
extension MoodColorExtension on Mood {
  Color get color {
    switch (this) {
      case Mood.amor: return AppStyles.amorColor;
      case Mood.desamor: return AppStyles.desamorColor;
      case Mood.pasion: return AppStyles.pasionColor;
      case Mood.calma: return AppStyles.calmaColor;
    }
  }
}