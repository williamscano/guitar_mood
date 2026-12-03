import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:guitar_mood/data/mock_songs.dart';
import 'package:guitar_mood/data/navigation_manager.dart';
import 'package:guitar_mood/models/song.dart';
import 'package:guitar_mood/styles/app_styles.dart';
import 'package:guitar_mood/widgets/app_header.dart';
import 'package:guitar_mood/widgets/mood_card.dart';
import 'package:guitar_mood/widgets/tuner_card.dart';

class MoodSelectionScreen extends StatefulWidget {
  const MoodSelectionScreen({super.key});

  @override
  State<MoodSelectionScreen> createState() => _MoodSelectionScreenState();
}

class _MoodSelectionScreenState extends State<MoodSelectionScreen> {
  final TextEditingController _searchController = TextEditingController();

  // Función auxiliar para contar canciones por ánimo
  int _getSongCount(Mood mood) {
    return mockSongs.where((song) => song.mood == mood).length;
  }

  // Lista de consejos
  final List<String> _tips = [
    'Usa el pulgar para hacer el acorde de Do más rápido.',
    'Mantén las uñas de la mano derecha más largas para un buen sonido.',
    'Antes de tocar una canción, calienta los dedos unos 2 minutos.',
    'La presión debe ser justo detrás del traste, no encima.',
    'Si te duele la yema de los dedos, es normal al principio.',
    'Prueba a tocar la canción a un ritmo más lento del original.',
    'Asegúrate de que tu guitarra esté afinada antes de cada práctica.',
  ];

  // Variable para guardar el consejo aleatorio del día
  late String _tipOfTheDay;

  @override
  void initState() {
    super.initState();
    // Seleccionamos un consejo aleatorio al iniciar la pantalla
    _tipOfTheDay = _tips[Random().nextInt(_tips.length)];

    currentTabIndex.addListener(_clearSearchOnTabChange);
  }

  void _clearSearchOnTabChange() {
    if (currentTabIndex.value == 0) {
      _searchController.clear();
    }
  }

  @override
  void dispose() {
    currentTabIndex.removeListener(_clearSearchOnTabChange);
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Obtenemos el usuario actual de Firebase
    final user = FirebaseAuth.instance.currentUser;
    // Extraemos el nombre
    final String userName = user?.email?.split('@').first ?? 'Usuario';

    return Container(
      color: AppStyles.background,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: AppStyles.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. HEADER INTEGRADO
              const AppHeader(sectionTitle: 'ÁNIMOS'),

              AppStyles.smallSeparator,

              // 2. SALUDO CON BOTÓN DE AFINADOR
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Textos del saludo
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Hola, $userName 👋', style: AppStyles.titleLarge),
                        AppStyles.smallSeparator,
                        Text(
                          '¿Cómo vibra tu guitarra hoy?',
                          style: AppStyles.bodyText,
                        ),
                      ],
                    ),
                  ),
                  // BOTÓN AFINADOR
                  ElevatedButton.icon(
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        backgroundColor: Colors.transparent,
                        isScrollControlled: true,
                        builder: (context) {
                          return const Padding(
                            padding: EdgeInsets.only(
                              bottom: 20.0,
                              left: 16,
                              right: 16,
                            ),
                            child: TunerCard(),
                          );
                        },
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppStyles.surface,
                      foregroundColor: AppStyles.primary,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: AppStyles.primary.withValues(alpha: 0.3),
                        ),
                      ),
                    ),
                    icon: const Icon(
                      Icons.tune,
                      size: 18,
                      color: AppStyles.calmaColor,
                    ),
                    label: const Text(
                      'Afinador',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppStyles.calmaColor,
                      ),
                    ),
                  ),
                ],
              ),

              AppStyles.smallSeparator,

              // 3. BUSCADOR
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppStyles.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: _searchController,
                  style: const TextStyle(color: Colors.white),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    icon: GestureDetector(
                      onTap: () {
                        _searchController.clear();
                        currentTabIndex.value = 1;
                      },
                      child: const Icon(
                        Icons.search,
                        color: AppStyles.textLight,
                      ),
                    ),
                    hintText: 'Buscar por tema o artista...',
                    hintStyle: AppStyles.subtitle,
                    border: InputBorder.none,
                  ),
                  onSubmitted: (value) {
                    if (value.isNotEmpty) {
                      searchQuery.value = value;
                      currentTabIndex.value = 1;
                      _searchController.clear();
                    }
                  },
                ),
              ),
              AppStyles.mediumSeparator,

              // 4. TÍTULO DE SECCIÓN
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.music_note,
                        color: AppStyles.primary,
                        size: 20,
                      ),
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
                      count: '${_getSongCount(Mood.amor)} temas',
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
                      count: '${_getSongCount(Mood.desamor)} temas',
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
                      count: '${_getSongCount(Mood.pasion)} temas',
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
                      count: '${_getSongCount(Mood.calma)} temas',
                      color: AppStyles.calmaColor,
                      icon: Icons.spa,
                      mood: Mood.calma,
                    ),
                  ),
                ],
              ),

              AppStyles.mediumSeparator,
              // 7. CONSEJO DEL DÍA
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppStyles.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppStyles.primary.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.lightbulb_outline,
                      color: AppStyles.primary,
                      size: 28,
                    ),
                    AppStyles.mediumSeparator,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Consejo del día',
                            style: AppStyles.titleMedium.copyWith(
                              color: AppStyles.primary,
                              fontSize: 14,
                            ),
                          ),
                          AppStyles.smallSeparator,
                          Text(
                            _tipOfTheDay, // <-- Aquí se muestra el consejo aleatorio
                            style: AppStyles.bodyText.copyWith(
                              fontSize: 13,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
