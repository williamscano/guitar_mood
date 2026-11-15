import 'package:flutter/material.dart';
import 'package:guitar_mood/screens/mood_selection_screen.dart';
import 'package:guitar_mood/styles/app_styles.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // Aquí irán las pantallas. Por ahora solo tenemos la de Ánimos.
  // (Las demás las pondremos cuando las creemos)
  final List<Widget> _screens = [
    const MoodSelectionScreen(), // Ánimos
    const Center(child: Text('Explorar - Próximamente', style: AppStyles.titleMedium)),
    const Center(child: Text('Favoritos - Próximamente', style: AppStyles.titleMedium)),
    const Center(child: Text('Perfil - Próximamente', style: AppStyles.titleMedium)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: AppStyles.surface,
        indicatorColor: AppStyles.primary.withOpacity(0.2),
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.star_border), selectedIcon: Icon(Icons.star, color: AppStyles.primary), label: 'Ánimos'),
          NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore, color: AppStyles.primary), label: 'Explorar'),
          NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite, color: AppStyles.primary), label: 'Favoritos'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person, color: AppStyles.primary), label: 'Perfil'),
        ],
      ),
    );
  }
}