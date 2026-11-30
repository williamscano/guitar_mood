import 'package:flutter/material.dart';
import 'package:guitar_mood/data/favorites_manager.dart';
import 'package:guitar_mood/models/song.dart';
import 'package:guitar_mood/styles/app_styles.dart';

class PracticeCard extends StatelessWidget {
  final Song song;
  final VoidCallback onTap;

  const PracticeCard({super.key, required this.song, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppStyles.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            // 1. Fila superior: Foto, Título y Etiquetas
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    song.imageUrl,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 60,
                        height: 60,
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
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(song.title, style: AppStyles.titleMedium),
                      Text(song.artist, style: AppStyles.subtitle),
                      AppStyles.smallSeparator,
                      // Etiquetas
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: song.mood.color.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              song.level,
                              style: TextStyle(
                                fontSize: 10,
                                color: song.mood.color,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            AppStyles.mediumSeparator,

            // 2. Barra de progreso
                       // 2. Barra de progreso
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Dominio de acordes', style: AppStyles.subtitle),
                    Text(
                      '${favoritesManager.getProgress(song)}% aprendida',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppStyles.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                AppStyles.smallSeparator,
                // La barra va FUERA del Row, ocupando todo el ancho
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: favoritesManager.getProgress(song) / 100,
                    backgroundColor: AppStyles.background,
                    color: song.mood.color, // Usa el color del ánimo aquí también
                    minHeight: 8,
                  ),
                ),
              ],
            ),
            AppStyles.mediumSeparator,

            // 3. Fila inferior: Acordes y Botón
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(song.chords.join(' · '), style: AppStyles.subtitle),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: song.mood.color,
                    foregroundColor: AppStyles.background,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: onTap, // Reutilizamos la misma acción
                  child: const Text(
                    'Tocar ahora',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
