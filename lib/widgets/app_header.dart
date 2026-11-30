import 'package:flutter/material.dart';
import 'package:guitar_mood/styles/app_styles.dart';

class AppHeader extends StatelessWidget {
  final String sectionTitle; // "ÁNIMOS", "EXPLORAR", "FAVORITOS", "PERFIL"

  const AppHeader({super.key, required this.sectionTitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // 1. LOGO CONVERTIDO EN BOTÓN (SIN HAMBURGUESA VISIBLE)
        Builder(
          builder: (context) => GestureDetector(
            onTap: () {
              // Abre el menú lateral
              Scaffold.of(context).openDrawer();
            },
            // Usamos InkWell para que tenga un efecto visual al tocar
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              child: Row(
                children: [
                  const Icon(
                    Icons.music_note,
                    color: AppStyles.primary,
                    size: 30,
                  ),
                  AppStyles.smallSeparator,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'GuitarMood',
                        style: AppStyles.titleMedium.copyWith(
                          color: AppStyles.primary,
                        ),
                      ),
                      Text(
                        sectionTitle,
                        style: const TextStyle(
                          fontSize: 10,
                          color: AppStyles.textStrong,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),

        // 2. Chip de 440Hz + Avatar
        Row(
          children: [
            // El chip de 440 Hz
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppStyles.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppStyles.primary.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.graphic_eq,
                    color: AppStyles.primary,
                    size: 16,
                  ),
                  AppStyles.smallSeparator,
                  Text(
                    '440 Hz',
                    style: AppStyles.subtitle.copyWith(
                      color: AppStyles.primary,
                    ),
                  ),
                ],
              ),
            ),

            AppStyles.smallSeparator,
            CircleAvatar(
              backgroundColor: AppStyles.surface,
              child: const Icon(Icons.person, color: AppStyles.primary),
            ),
          ],
        ),
      ],
    );
  }
}
