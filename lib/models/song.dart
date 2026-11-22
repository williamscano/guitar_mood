enum Mood { amor, desamor, pasion, calma }

class Song {
  final String title;
  final String artist;
  final List<String> chords;
  final Mood mood;
  final String imageUrl;
  final String lyrics;

  Song({
    required this.title,
    required this.artist,
    required this.chords,
    required this.mood,
    required this.imageUrl,
    required this.lyrics,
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
