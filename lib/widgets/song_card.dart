import 'package:flutter/material.dart';
import 'package:guitar_mood/models/song.dart';
import 'package:guitar_mood/styles/app_styles.dart';

class SongCard extends StatelessWidget {
  final Song song;
  final VoidCallback onTap;

  const SongCard({super.key, required this.song, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppStyles.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            // Imagen
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                song.imageUrl, // Ahora es una ruta de assets
                width: 70,
                height: 70,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 70,
                    height: 70,
                    color: AppStyles.surface,
                    child: const Icon(
                      Icons.music_note,
                      color: AppStyles.primary,
                    ),
                  );
                },
              ),
            ),
            AppStyles.mediumSeparator,
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(song.title, style: AppStyles.titleMedium),
                  AppStyles.smallSeparator,
                  Text(song.artist, style: AppStyles.subtitle),
                  AppStyles.smallSeparator,
                  // Chips de acordes
                  Row(
                    children: song.chords.map((chord) {
                      return Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: song.mood.color.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          chord,
                          style: TextStyle(
                            color: song.mood.color,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
