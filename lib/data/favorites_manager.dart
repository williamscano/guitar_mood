import 'package:flutter/material.dart';
import 'package:guitar_mood/data/mock_songs.dart';
import 'package:guitar_mood/models/song.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesManager extends ChangeNotifier {
  // Lista de canciones favoritas
  final List<Song> _favoriteSongs = [];
  List<Song> get favoriteSongs => _favoriteSongs;

  //Mapa para guardar el progreso de cada canción
  final Map<String, int> _progressMap = {};
  Map<String, int> get progressMap => _progressMap;

  // Constructor: Carga los favoritos al iniciar la app
  FavoritesManager() {
    _loadFavorites();
    _loadProgress();
  }

  // Verificar si una canción es favorita
  bool isFavorite(Song song) {
    return _favoriteSongs.any((s) => s.title == song.title);
  }

  // Añadir o quitar de favoritos y guardar
  void toggleFavorite(Song song) async {
    if (isFavorite(song)) {
      _favoriteSongs.removeWhere((s) => s.title == song.title);
    } else {
      _favoriteSongs.add(song);
    }
    notifyListeners(); // Actualiza la UI
    await _saveFavorites(); // Guarda en el disco
  }

  // ========================================================
  // PERSISTENCIA CON SharedPreferences
  // ========================================================
  // Obtener el progreso de una canción específica
  int getProgress(Song song) {
    return _progressMap[song.title] ?? song.progressPercentage;
  }

  // Actualizar el progreso de una canción
  Future<void> updateProgress(Song song, int newProgress) async {
    // Limitamos el progreso entre 0 y 100
    final clampedProgress = newProgress.clamp(0, 100);

    // Actualizamos el mapa y el objeto canción
    _progressMap[song.title] = clampedProgress;
    song.progressPercentage = clampedProgress;

    notifyListeners(); // Actualizamos la UI
    await _saveProgress(); // Guardamos en el disco
  }

  // Guardar el mapa de progreso en SharedPreferences
  Future<void> _saveProgress() async {
    final prefs = await SharedPreferences.getInstance();
    // Convertimos el Map a una lista de Strings con formato "Titulo|Porcentaje"
    final List<String> progressList = _progressMap.entries
        .map((entry) => '${entry.key}|${entry.value}')
        .toList();
    await prefs.setStringList('song_progress', progressList);
  }

// Cargar el progreso al iniciar
  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? progressList = prefs.getStringList('song_progress');

    if (progressList != null) {
      for (String item in progressList) {
        final parts = item.split('|');
        if (parts.length == 2) {
          final title = parts[0];
          final progress = int.tryParse(parts[1]) ?? 0;
          _progressMap[title] = progress;
          
          // Actualizamos el objeto Song correspondiente en mockSongs
          final song = mockSongs.firstWhere((s) => s.title == title, orElse: () => mockSongs[0]);
          song.progressPercentage = progress;
        }
      }

    }
  }

  // Guardar la lista de títulos de las canciones favoritas
  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    // Guardamos solo los títulos (que son únicos) para saber cuáles son favoritas
    final favoriteTitles = _favoriteSongs.map((song) => song.title).toList();
    await prefs.setStringList('favorite_songs', favoriteTitles);
  }

  // Cargar las canciones favoritas al iniciar
  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? favoriteTitles = prefs.getStringList('favorite_songs');

    if (favoriteTitles != null) {
      // Por cada título guardado, buscamos la canción completa en nuestro mock
      for (String title in favoriteTitles) {
        final song = mockSongs.firstWhere(
          (s) => s.title == title,
          orElse: () => mockSongs[0], // Si no la encuentra, devuelve la primera (por seguridad)
        );
        // Evitamos duplicados
        if (!_favoriteSongs.any((s) => s.title == title)) {
          _favoriteSongs.add(song);
        }
      }
      notifyListeners(); // Avisamos a la UI de que ya hay favoritos cargados
    }
  }
}

// Instancia global
final FavoritesManager favoritesManager = FavoritesManager();
