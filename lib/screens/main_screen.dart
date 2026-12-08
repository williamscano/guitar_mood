import 'package:flutter/material.dart';
import 'package:guitar_mood/data/navigation_manager.dart';
import 'package:guitar_mood/screens/app_drawer.dart';
import 'package:guitar_mood/screens/explore_screen.dart';
import 'package:guitar_mood/screens/favorites_screen.dart';
import 'package:guitar_mood/screens/mood_selection_screen.dart';
import 'package:guitar_mood/screens/profile_screen.dart';
import 'package:guitar_mood/styles/app_styles.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // Las pantallas que se van a mostrar
  final List<Widget> _screens = [
    const MoodSelectionScreen(), // Ânimos
    const ExploreScreen(), // Explorar
    const FavoritesScreen(), // Favoritos
    const ProfileScreen(), // Perfil
  ];

  @override
  Widget build(BuildContext context) {
    // ValueListenableBuilder escucha los cambios de currentTabIndex
    return ValueListenableBuilder<int>(
      valueListenable: currentTabIndex,
      builder: (context, currentIndex, child) {
        return Scaffold(
          drawer: const AppDrawer(),
          body: IndexedStack(index: currentIndex, children: _screens),
          bottomNavigationBar: NavigationBar(
            backgroundColor: AppStyles.surface,
            indicatorColor: AppStyles.primary.withValues(alpha: 0.2),
            selectedIndex: currentIndex,
            onDestinationSelected: (newIndex) {
              // Actualizamos notificador para cambiar la pantalla
              currentTabIndex.value = newIndex;
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.star_border),
                selectedIcon: Icon(Icons.star, color: AppStyles.primary),
                label: 'Ánimos',
              ),
              NavigationDestination(
                icon: Icon(Icons.search_outlined),
                selectedIcon: Icon(
                  Icons.manage_search,
                  color: AppStyles.primary,
                ),
                label: 'Explorar',
              ),
              NavigationDestination(
                icon: Icon(Icons.favorite_border),
                selectedIcon: Icon(Icons.favorite, color: AppStyles.primary),
                label: 'Favoritos',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person, color: AppStyles.primary),
                label: 'Perfil',
              ),
            ],
          ),
        );
      },
    );
  }
}
