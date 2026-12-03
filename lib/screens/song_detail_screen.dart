import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:guitar_mood/data/chord_images.dart';
import 'package:guitar_mood/data/favorites_manager.dart';
import 'package:guitar_mood/models/song.dart';
import 'package:guitar_mood/styles/app_styles.dart';

class SongDetailScreen extends StatelessWidget {
  final Song song;

  const SongDetailScreen({super.key, required this.song});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.background,
      appBar: AppBar(
        backgroundColor: AppStyles.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text('Detalle Canción', style: AppStyles.titleMedium),
        actions: [
          ListenableBuilder(
            listenable: favoritesManager,
            builder: (context, child) {
              final isFav = favoritesManager.isFavorite(song);
              return IconButton(
                onPressed: () {
                  favoritesManager.toggleFavorite(song);
                },
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? song.mood.color : Colors.white,
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: AppStyles.screenPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Cabecera (Etiqueta de Ánimo)
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: song.mood.color.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    song.mood.displayName,
                    style: TextStyle(
                      fontSize: 10,
                      color: song.mood.color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            AppStyles.smallSeparator,

            // Título y Artista
            Text(song.title, style: AppStyles.titleLarge),
            Text(song.artist, style: AppStyles.bodyText),
            AppStyles.bigSeparator,

            // 2. Los Chips de Acordes (SCROLL HORIZONTAL)
            Text('ACORDES DE LA CANCIÓN', style: AppStyles.subtitle),
            AppStyles.smallSeparator,

            SizedBox(
              height: 110, // Altura para imagen (80) + texto
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: song.chords.map((chord) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 12.0),
                      child: GestureDetector(
                        onTap: () => _showChordImage(context, chord),
                        child: Column(
                          children: [
                            Container(
                              height: 75,
                              width: 75,
                              decoration: BoxDecoration(
                                color: AppStyles.surface,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: song.mood.color.withValues(alpha: 0.3),
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  'assets/images/chords/$chord.png',
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) =>
                                      Icon(
                                        Icons.music_note,
                                        color: AppStyles.textLight,
                                        size: 30,
                                      ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              chord,
                              style: TextStyle(
                                color: song.mood.color,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            AppStyles.bigSeparator,

            // 3. LA LETRA CON ACORDES
            Row(
              children: [
                Icon(Icons.queue_music, color: song.mood.color, size: 20),
                AppStyles.smallSeparator,
                Text('LETRA Y ACORDES', style: AppStyles.subtitle),
              ],
            ),
            AppStyles.mediumSeparator,

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppStyles.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
              ),
              child: _buildLyrics(context, song.lyrics),
            ),

            AppStyles.bigSeparator,

            // BOTÓN DE "HE PRACTICADO"
            Center(
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () {
                    int currentProgress = favoritesManager.getProgress(song);

                    if (currentProgress < 100) {
                      int newProgress = currentProgress + 20;
                      favoritesManager.updateProgress(song, newProgress);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '¡Progreso guardado! Ahora estás al ${newProgress.clamp(0, 100)}%',
                          ),
                          backgroundColor: song.mood.color,
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('¡Ya dominas esta canción al 100%!'),
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: song.mood.color,
                    foregroundColor: AppStyles.textStrong,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text(
                    'He practicado',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),
            AppStyles.bigSeparator,
          ],
        ),
      ),
    );
  }

  // ========================================================
  // LA FUNCIÓN MÁGICA: Procesa la letra y los acordes
  // ========================================================
  Widget _buildLyrics(BuildContext context, String lyrics) {
    final lines = lyrics.split('\n');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: lines.map((line) {
        if (line.trim().isEmpty) return const SizedBox(height: 16);

        final chordMatches = RegExp(r'\[([^\]]+)\]').allMatches(line).toList();
        if (chordMatches.isEmpty) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(line, style: AppStyles.bodyText),
          );
        }

        final lineWidgets = <Widget>[];
        final leadingLyrics = line.substring(0, chordMatches.first.start);
        if (leadingLyrics.isNotEmpty) {
          lineWidgets.add(
            Padding(
              padding: const EdgeInsets.only(top: 16, right: 4),
              child: Text(leadingLyrics, style: AppStyles.bodyText),
            ),
          );
        }

        for (var index = 0; index < chordMatches.length; index++) {
          final match = chordMatches[index];
          final lyricsEnd = index + 1 < chordMatches.length
              ? chordMatches[index + 1].start
              : line.length;
          final lyricsSegment = line.substring(match.end, lyricsEnd);

          lineWidgets.add(
            Padding(
              padding: const EdgeInsets.only(right: 4),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () => _showChordImage(context, match.group(1)!),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: song.mood.color.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        match.group(1)!,
                        style: TextStyle(
                          color: song.mood.color,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                  if (lyricsSegment.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(lyricsSegment, style: AppStyles.bodyText),
                    ),
                ],
              ),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.end,
            spacing: 2,
            runSpacing: 4,
            children: lineWidgets,
          ),
        );
      }).toList(),
    );
  }

  // ========================================================
  // LA FUNCIÓN DEL BOTTOM SHEET + AUDIO + ICONO DE PLAY
  // ========================================================
  void _showChordImage(BuildContext context, String chordName) {
    final imagePath = chordImages[chordName];
    final audioPlayer = AudioPlayer();

    if (imagePath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Aún no hay imagen para el acorde $chordName')),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: 350,
          decoration: const BoxDecoration(
            color: AppStyles.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 12, bottom: 20),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppStyles.textLight,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Text(
                'Acorde: $chordName',
                style: AppStyles.titleLarge.copyWith(color: song.mood.color),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: GestureDetector(
                  onTap: () async {
                    try {
                      await audioPlayer.play(
                        AssetSource('audio/$chordName.mp3'),
                      );
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'No se pudo reproducir el audio de $chordName',
                            ),
                          ),
                        );
                      }
                    }
                  },
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      Image.asset(
                        imagePath,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.music_note,
                                  size: 80,
                                  color: AppStyles.primary,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Gráfico del acorde $chordName',
                                  style: AppStyles.subtitle,
                                ),
                                Text(
                                  '(Añade la imagen en $imagePath)',
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.6),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.play_arrow_rounded,
                          color: song.mood.color,
                          size: 40,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(bottom: 24.0, top: 12.0),
                child: Text(
                  'Toca para escuchar el acorde',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
