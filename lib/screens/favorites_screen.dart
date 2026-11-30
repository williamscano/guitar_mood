import 'package:flutter/material.dart';
import 'package:guitar_mood/data/favorites_manager.dart';
import 'package:guitar_mood/screens/song_detail_screen.dart';
import 'package:guitar_mood/styles/app_styles.dart';
import 'package:guitar_mood/widgets/practice_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ListenableBuilder se encarga de escuchar si el gestor avisa de un cambio (notifyListeners)
    return ListenableBuilder(
      listenable: favoritesManager,
      builder: (context, child) {
        final favoriteSongs = favoritesManager.favoriteSongs;

        return Container(
          color: AppStyles.background,
          child: SafeArea(
            child: favoriteSongs.isEmpty
                ? _buildEmptyState()
                : SingleChildScrollView(
                    padding: AppStyles.screenPadding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 1. Cabecera
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Mis Favoritas', style: AppStyles.titleLarge),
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
                        AppStyles.smallSeparator,
                        Text(
                          'Canciones guardadas para practicar a tu ritmo',
                          style: AppStyles.bodyText,
                        ),
                        AppStyles.bigSeparator,

                        // 2. Tarjeta de Racha (Simulada)
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppStyles.surface,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AppStyles.primary.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.local_fire_department,
                                    color: AppStyles.primary,
                                    size: 30,
                                  ),
                                  AppStyles.smallSeparator,
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Racha de 5 días',
                                          style: AppStyles.titleMedium,
                                        ),
                                        Text(
                                          'Meta: Practica 30 min hoy',
                                          style: AppStyles.subtitle,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Icon(
                                    Icons.timer,
                                    color: AppStyles.textLight,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 4),
                                  Text('22m', style: AppStyles.subtitle),
                                ],
                              ),
                              AppStyles.mediumSeparator,
                              ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: LinearProgressIndicator(
                                  value: 0.7,
                                  backgroundColor: AppStyles.background,
                                  color: AppStyles.primary,
                                  minHeight: 8,
                                ),
                              ),
                            ],
                          ),
                        ),
                        AppStyles.bigSeparator,

                        // 3. Lista de Práctica Activa
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Lista de Práctica Activa',
                              style: AppStyles.titleMedium,
                            ),
                            Text('ÚLTIMA PRÁCTICA', style: AppStyles.subtitle),
                          ],
                        ),
                        AppStyles.mediumSeparator,

                        // Mostramos las tarjetas
                        ...favoriteSongs.map((song) {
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
                        }),
                        AppStyles.bigSeparator,
                      ],
                    ),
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
