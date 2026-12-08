import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:guitar_mood/styles/app_styles.dart';

class AppHeader extends StatelessWidget {
  final String sectionTitle;

  const AppHeader({super.key, required this.sectionTitle});

  @override
  Widget build(BuildContext context) {
    // 1. Obtenemos el usuario actual
    final user = FirebaseAuth.instance.currentUser;

    // 2. Lógica para las iniciales
    final String email = user?.email ?? '';
    final String userName = email.split('@').first;
    final String initials = userName.length >= 2
        ? userName.substring(0, 2).toUpperCase()
        : userName.toUpperCase();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // LOGO - BOTÓN
        Builder(
          builder: (context) => GestureDetector(
            onTap: () {
              Scaffold.of(context).openDrawer();
            },
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/logo/logo_guitarmood.png',
                    width: 50,
                    height: 50,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.music_note,
                      color: AppStyles.primary,
                      size: 50,
                    ),
                  ),
                  AppStyles.smallSeparator,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'GuitarMood',
                        style: AppStyles.titleLarge.copyWith(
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

        // 2. Chip + Avatar
        Row(
          children: [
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

            // 3. AVATAR DINÁMICO
            CircleAvatar(
              backgroundColor: AppStyles.surface,
              // Si hay usuario logueado, mostramos iniciales sino icono
              child: user != null
                  ? Text(
                      initials,
                      style: const TextStyle(
                        color: AppStyles.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    )
                  : const Icon(Icons.person, color: AppStyles.primary),
            ),
          ],
        ),
      ],
    );
  }
}
