import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:guitar_mood/data/favorites_manager.dart';
import 'package:guitar_mood/models/song.dart';
import 'package:guitar_mood/services/pdf_service.dart';
import 'package:guitar_mood/styles/app_styles.dart';
import 'package:guitar_mood/widgets/chord_bottom_sheet.dart';
import 'package:guitar_mood/widgets/practice_player.dart';
import 'package:share_plus/share_plus.dart';

class SongDetailScreen extends StatefulWidget {
  final Song song;
  const SongDetailScreen({super.key, required this.song});

  @override
  State<SongDetailScreen> createState() => _SongDetailScreenState();
}

class _SongDetailScreenState extends State<SongDetailScreen> {
  Future<void> _onPracticePressed(BuildContext context) async {
    if (FirebaseAuth.instance.currentUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Inicia sesión para guardar tu progreso')),
      );
      return;
    }

    final currentProgress = favoritesManager.getProgress(widget.song);

    if (currentProgress >= 100) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('¡Ya dominas esta canción al 100%!'),
          backgroundColor: widget.song.mood.color,
        ),
      );
      return;
    }

    final newProgress = (currentProgress + 20).clamp(0, 100);

    try {
      await favoritesManager.updateProgress(widget.song, newProgress);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('¡Progreso guardado! Ahora estás al $newProgress%'),
          backgroundColor: widget.song.mood.color,
        ),
      );
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('No se pudo guardar el progreso: $e'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  Future<void> _onDownloadPressed(BuildContext context) async {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Preparando PDF de "${widget.song.title}"...'),
        backgroundColor: widget.song.mood.color,
        duration: const Duration(seconds: 2),
      ),
    );

    try {
      await PdfService.downloadSongPdf(widget.song);
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('No se pudo generar el PDF: $e'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  void _showChordImage(BuildContext context, String chordName) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (modalContext) {
        return ChordBottomSheet(chordName: chordName, song: widget.song);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final song = widget.song;
    final bool isGuest = FirebaseAuth.instance.currentUser == null;

    return Scaffold(
      backgroundColor: AppStyles.background,
      appBar: AppBar(
        backgroundColor: AppStyles.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(song.title, style: AppStyles.titleMedium),
        actions: [
          IconButton(
            onPressed: () {
              if (isGuest) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Inicia sesión para compartir canciones'),
                  ),
                );
                return;
              }
              Share.share(
                '¡Mira esta canción en GuitarMood! 🎸\n'
                '${song.title} - ${song.artist}\n'
                'Acordes: ${song.chords.join(", ")}\n'
                'Ánimo: ${song.mood.displayName}',
                subject: 'Canción en GuitarMood',
              );
            },
            icon: Icon(Icons.share, color: song.mood.color),
          ),
          IconButton(
            onPressed: () {
              if (isGuest) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Inicia sesión para descargar canciones'),
                  ),
                );
                return;
              }
              _onDownloadPressed(context);
            },
            icon: Icon(Icons.download, color: song.mood.color),
          ),
          ListenableBuilder(
            listenable: favoritesManager,
            builder: (context, child) {
              final isFav = favoritesManager.isFavorite(song);
              return IconButton(
                onPressed: () {
                  if (isGuest) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Inicia sesión para guardar favoritos'),
                      ),
                    );
                    return;
                  }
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
            // Etiqueta de Ánimo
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

            // Chips de Acordes
            Text('ACORDES DE LA CANCIÓN', style: AppStyles.subtitle),
            AppStyles.smallSeparator,
            SizedBox(
              height: 110,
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

            AppStyles.smallSeparator,

            // REPRODUCTOR EXTRAÍDO
            PracticePlayer(song: song),

            AppStyles.mediumSeparator,

            // Letra y Acordes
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

            // Progreso
            ListenableBuilder(
              listenable: favoritesManager,
              builder: (context, child) {
                final progress = favoritesManager.getProgress(song);
                final isCompleted = progress >= 100;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('PROGRESO', style: AppStyles.subtitle),
                        Text(
                          '$progress%',
                          style: AppStyles.subtitle.copyWith(
                            color: song.mood.color,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    AppStyles.smallSeparator,
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: progress / 100,
                        minHeight: 10,
                        backgroundColor: AppStyles.surface,
                        valueColor: AlwaysStoppedAnimation(song.mood.color),
                      ),
                    ),
                    AppStyles.mediumSeparator,
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: () => _onPracticePressed(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: song.mood.color,
                          foregroundColor: AppStyles.textStrong,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: Icon(
                          isCompleted
                              ? Icons.emoji_events
                              : Icons.check_circle_outline,
                        ),
                        label: Text(
                          isCompleted ? '¡Dominada!' : 'He practicado',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            AppStyles.bigSeparator,
          ],
        ),
      ),
    );
  }

//FUNCIÓN PARA MOSTRAR LETRA Y ACORDES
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
            child: Text(line, style: AppStyles.titleMedium),
          );
        }
        final lineWidgets = <Widget>[];
        final leadingLyrics = line.substring(0, chordMatches.first.start);
        if (leadingLyrics.isNotEmpty) {
          lineWidgets.add(
            Padding(
              padding: const EdgeInsets.only(top: 16, right: 4),
              child: Text(leadingLyrics, style: AppStyles.titleMedium),
            ),
          );
        }
        for (var index = 0; index < chordMatches.length; index++) {
          final match = chordMatches[index];
          final lyricsEnd = index + 1 < chordMatches.length
              ? chordMatches[index + 1].start
              : line.length;
          final lyricsSegment = line.substring(match.end, lyricsEnd).trim();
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
                        color: widget.song.mood.color.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        match.group(1)!,
                        style: TextStyle(
                          color: widget.song.mood.color,
                          fontWeight: FontWeight.bold,
                          fontSize: AppStyles.bodyText.fontSize,
                        ),
                      ),
                    ),
                  ),
                  if (lyricsSegment.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(lyricsSegment, style: AppStyles.titleMedium),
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
}
