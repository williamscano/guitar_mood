import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:guitar_mood/data/navigation_manager.dart';
import 'package:guitar_mood/screens/app_drawer.dart';
import 'package:guitar_mood/screens/explore_screen.dart';
import 'package:guitar_mood/screens/favorites_screen.dart';
import 'package:guitar_mood/screens/mood_selection_screen.dart';
import 'package:guitar_mood/screens/profile_screen.dart';
import 'package:guitar_mood/screens/welcome_screen.dart';
import 'package:guitar_mood/styles/app_styles.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final List<Widget> _screens = [
    const MoodSelectionScreen(),
    const ExploreScreen(),
    const FavoritesScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final bool isGuest = FirebaseAuth.instance.currentUser == null;

    return ValueListenableBuilder<int>(
      valueListenable: currentTabIndex,
      builder: (context, currentIndex, child) {
        // ========================================================
        // MODO INVITADO: solo pantalla de Ánimos
        // ========================================================
        if (isGuest) {
          return Scaffold(
            backgroundColor: AppStyles.background,
            appBar: AppBar(
              backgroundColor: AppStyles.background,
              elevation: 0,
              title: const Text('Modo invitado'),
              actions: [
                TextButton.icon(
                  onPressed: () {
                    currentTabIndex.value = 0; // Reset a Ânimos
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                      (route) => false,
                    );
                  },
                  icon: const Icon(Icons.logout, color: Colors.redAccent),
                  label: const Text(
                    'Salir',
                    style: TextStyle(color: Colors.redAccent),
                  ),
                ),
              ],
            ),
            body: const MoodSelectionScreen(),
          );
        }

        // ========================================================
        // MODO LOGUEADO:
        // ========================================================
        return Scaffold(
          drawer: const AppDrawer(),
          body: IndexedStack(index: currentIndex, children: _screens),
          bottomNavigationBar: NavigationBar(
            backgroundColor: AppStyles.surface,
            indicatorColor: AppStyles.primary.withValues(alpha: 0.2),
            selectedIndex: currentIndex,
            onDestinationSelected: (newIndex) {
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
