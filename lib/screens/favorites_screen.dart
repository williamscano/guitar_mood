import 'package:flutter/material.dart';
import 'package:guitar_mood/data/favorites_manager.dart';
import 'package:guitar_mood/screens/song_detail_screen.dart';
import 'package:guitar_mood/styles/app_styles.dart';
import 'package:guitar_mood/widgets/app_header.dart';
import 'package:guitar_mood/widgets/practice_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: favoritesManager,
      builder: (context, child) {
        final favoriteSongs = favoritesManager.favoriteSongs;

        return Container(
          color: AppStyles.background,
          child: SafeArea(
            child: favoriteSongs.isEmpty
                ? _buildEmptyState()
                : Column(
                    children: [
                      // 1. CABECERA FIJA
                      Padding(
                        padding: AppStyles.screenPadding,
                        child: Column(
                          children: [
                            const AppHeader(sectionTitle: 'FAVORITOS'),
                            AppStyles.mediumSeparator,

                            // Título y Chip
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Envolvemos el texto en Expanded para que no desborde
                                Expanded(
                                  child: Text(
                                    'Lista de Canciones Favoritas',
                                    style: AppStyles.titleMedium,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(
                                  width: 8,
                                ), // Espacio entre texto y chip
                                // Chip de número de temas
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppStyles.surface,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    '${favoriteSongs.length} temas',
                                    style: AppStyles.subtitle,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      AppStyles.smallSeparator,

                      // 2. LISTA CON SCROLL
                      Expanded(
                        child: ListView.builder(
                          padding: AppStyles.screenPadding,
                          itemCount: favoriteSongs.length,
                          itemBuilder: (context, index) {
                            final song = favoriteSongs[index];
                            return PracticeCard(
                              song: song,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        SongDetailScreen(song: song),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite_border,
              size: 80,
              color: AppStyles.textLight.withValues(alpha: 0.5),
            ),
            AppStyles.mediumSeparator,
            Text(
              'Aún no tienes favoritos',
              style: AppStyles.titleLarge,
              textAlign: TextAlign.center,
            ),
            AppStyles.smallSeparator,
            Text(
              'Explora las canciones y toca el corazón para guardarlas.',
              style: AppStyles.bodyText,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
