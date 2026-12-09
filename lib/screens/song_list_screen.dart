import 'package:flutter/material.dart';
import 'package:guitar_mood/models/song.dart';
import 'package:guitar_mood/screens/song_detail_screen.dart';
import 'package:guitar_mood/services/song_service.dart';
import 'package:guitar_mood/styles/app_styles.dart';
import 'package:guitar_mood/widgets/song_card.dart';

class SongListScreen extends StatelessWidget {
  final Mood mood;

  const SongListScreen({super.key, required this.mood});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(mood.displayName, style: AppStyles.titleLarge),
      ),
      body: StreamBuilder<List<Song>>(
        stream: SongService().getSongsStream(),
        builder: (context, snapshot) {
          // 1. Mientras carga por primera vez
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }

          // 2. Si hay error (permisos, red, etc.)
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: AppStyles.screenPadding,
                child: Text(
                  'Error al cargar canciones:\n${snapshot.error}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70),
                ),
              ),
            );
          }

          // 3. Filtramos por ánimo
          final allSongs = snapshot.data ?? [];
          final songs = allSongs.where((s) => s.mood == mood).toList();

          // 4. Si no hay canciones para este ánimo
          if (songs.isEmpty) {
            return Center(
              child: Padding(
                padding: AppStyles.screenPadding,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.music_off,
                      size: 64,
                      color: mood.color.withValues(alpha: 0.5),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No hay canciones en este ánimo todavía',
                      textAlign: TextAlign.center,
                      style: AppStyles.bodyText,
                    ),
                  ],
                ),
              ),
            );
          }

          // 5. Lista normal
          return ListView.builder(
            padding: AppStyles.screenPadding,
            itemCount: songs.length,
            itemBuilder: (context, index) {
              final song = songs[index];
              return SongCard(
                song: song,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SongDetailScreen(song: song),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
