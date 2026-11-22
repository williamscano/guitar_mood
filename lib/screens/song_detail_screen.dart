import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:guitar_mood/data/chord_images.dart';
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
          IconButton(
            onPressed: () {}, // Aquí irá la lógica de favoritos
            icon: const Icon(Icons.favorite_border, color: Colors.white),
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
                    color: AppStyles.primary.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    song.mood.name.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 10,
                      color: AppStyles.primary,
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

            // 2. Los Chips de Acordes
            Text('ACORDES DE LA CANCIÓN', style: AppStyles.subtitle),
            AppStyles.smallSeparator,
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: song.chords.map((chord) {
                return GestureDetector(
                  onTap: () => _showChordImage(context, chord),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: AppStyles.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppStyles.primary.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Text(
                      chord,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppStyles.primary,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            AppStyles.bigSeparator,

            // 3. LA LETRA CON ACORDES
            Row(
              children: [
                const Icon(
                  Icons.queue_music,
                  color: AppStyles.primary,
                  size: 20,
                ),
                AppStyles.smallSeparator,
                Text('LETRA Y ACORDES', style: AppStyles.subtitle),
              ],
            ),
            AppStyles.mediumSeparator,

            // Llamada a la función mágica
            _buildLyrics(context, song.lyrics),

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
                        color: AppStyles.primary.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        match.group(1)!,
                        style: const TextStyle(
                          color: AppStyles.primary,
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
              // Indicador visual
              Container(
                margin: const EdgeInsets.only(top: 12, bottom: 20),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppStyles.textLight,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              // Título
              Text(
                'Acorde: $chordName',
                style: AppStyles.titleLarge.copyWith(color: AppStyles.primary),
              ),
              const SizedBox(height: 20),

              // LA IMAGEN INTERACTIVA CON ICONO DE PLAY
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
                      // La imagen del acorde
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
                      // El icono de Play flotante
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.6), 
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.play_arrow_rounded,
                          color: AppStyles.primary,
                          size: 40,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // TEXTO INDICATIVO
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