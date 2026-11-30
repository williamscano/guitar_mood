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

  @override
  void initState() {
    super.initState();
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
    // Extraemos el nombre (lo que hay antes de la @)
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

              AppStyles.mediumSeparator,

              // 2. SALUDO CON NOMBRE REAL
              Text('Hola, $userName 👋', style: AppStyles.titleLarge),
              AppStyles.smallSeparator,
              Text('¿Cómo vibra tu guitarra hoy?', style: AppStyles.bodyText),
              AppStyles.mediumSeparator,

              // 3. BUSCADOR (CON CONTROLADOR)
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

              // 7. AFINADOR
              AppStyles.bigSeparator,
              const TunerCard(),
              AppStyles.bigSeparator,
            ],
          ),
        ),
      ),
    );
  }
}
