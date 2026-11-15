import 'package:flutter/material.dart';
import 'package:guitar_mood/models/song.dart';
import 'package:guitar_mood/styles/app_styles.dart';
import 'package:guitar_mood/widgets/mood_card.dart';

class MoodSelectionScreen extends StatelessWidget {
  const MoodSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppStyles.background,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: AppStyles.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. HEADER INTEGRADO
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.music_note, color: AppStyles.primary, size: 30),
                      AppStyles.smallSeparator,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('GuitarMood', style: AppStyles.titleMedium.copyWith(color: AppStyles.primary)),
                          const Text('ÁNIMOS', style: TextStyle(fontSize: 10, color: AppStyles.textStrong, letterSpacing: 1.2)),
                        ],
                      ),
                    ],
                  ),
                  CircleAvatar(
                    backgroundColor: AppStyles.surface,
                    child: const Icon(Icons.person, color: AppStyles.primary),
                  ),
                ],
              ),
              
              AppStyles.bigSeparator,

              // 2. SALUDO
              Text('Hola, Abi 👋', style: AppStyles.titleLarge),
              AppStyles.smallSeparator,
              Text('¿Cómo vibra tu guitarra hoy?', style: AppStyles.bodyText),
              AppStyles.mediumSeparator,

              // 3. BUSCADOR
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppStyles.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    icon: const Icon(Icons.search, color: AppStyles.textLight),
                    hintText: 'Buscar por emoción, género o artista...',
                    hintStyle: AppStyles.subtitle,
                    border: InputBorder.none,
                  ),
                ),
              ),
              AppStyles.bigSeparator,

              // 4. TÍTULO DE SECCIÓN
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.music_note, color: AppStyles.primary, size: 20),
                      AppStyles.smallSeparator,
                      Text('Vibra Emocional', style: AppStyles.titleMedium),
                    ],
                  ),
                  Text('4 DIMENSIONES', style: AppStyles.subtitle),
                ],
              ),
              AppStyles.mediumSeparator,

              // 5. TARJETAS (Fila 1)
              Row(
                children: [
                  Expanded(
                    child: MoodCard(
                      title: 'Amor ❤️',
                      subtitle: 'Románticas & Baladas',
                      count: '48 temas',
                      color: AppStyles.amorColor,
                      icon: Icons.favorite,
                      mood: Mood.amor,
                    ),
                  ),
                  AppStyles.mediumSeparator,
                  Expanded(
                    child: MoodCard(
                      title: 'Desamor 💔',
                      subtitle: 'Melancolía & Adiós',
                      count: '36 temas',
                      color: AppStyles.desamorColor,
                      icon: Icons.heart_broken,
                      mood: Mood.desamor,
                    ),
                  ),
                ],
              ),
              AppStyles.mediumSeparator,
              
              // 6. TARJETAS (Fila 2)
              Row(
                children: [
                  Expanded(
                    child: MoodCard(
                      title: 'Pasión 🔥',
                      subtitle: 'Fuerza, Rock & Ritmo',
                      count: '52 temas',
                      color: AppStyles.pasionColor,
                      icon: Icons.local_fire_department,
                      mood: Mood.pasion,
                    ),
                  ),
                  AppStyles.mediumSeparator,
                  Expanded(
                    child: MoodCard(
                      title: 'Calma 🧘',
                      subtitle: 'Paz, Folk & Acústico',
                      count: '40 temas',
                      color: AppStyles.calmaColor,
                      icon: Icons.spa,
                      mood: Mood.calma,
                    ),
                  ),
                ],
              ),
              AppStyles.bigSeparator, // Espacio final
            ],
          ),
        ),
      ),
    );
  }
}