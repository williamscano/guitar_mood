import 'package:flutter/material.dart';
import 'package:guitar_mood/data/mock_songs.dart';
import 'package:guitar_mood/models/song.dart';
import 'package:guitar_mood/screens/song_detail_screen.dart';
import 'package:guitar_mood/styles/app_styles.dart';
import 'package:guitar_mood/widgets/song_card.dart';

class SongListScreen extends StatelessWidget {
  final Mood mood;

  const SongListScreen({super.key, required this.mood});

  @override
  Widget build(BuildContext context) {
    // Filtramos las canciones que coincidan con el ánimo
    final songs = mockSongs.where((s) => s.mood == mood).toList();

    return Scaffold(
      backgroundColor: AppStyles.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(mood.displayName, style: AppStyles.titleLarge),
      ),
      body: ListView.builder(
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
      ),
    );
  }
}
