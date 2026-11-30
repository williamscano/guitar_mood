import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:guitar_mood/data/favorites_manager.dart';
import 'package:guitar_mood/data/mock_songs.dart';
import 'package:guitar_mood/screens/auth_gate.dart';
import 'package:guitar_mood/styles/app_styles.dart';
import 'package:guitar_mood/widgets/app_header.dart';
import 'package:guitar_mood/widgets/tuner_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    // Extraemos el nombre del correo (ej: "abi@gmail.com" -> "abi")
    final String userName = user?.email?.split('@').first ?? 'Usuario';
    // ignore: unused_local_variable
    const String userLevel = 'Principiante ⭐';

    return ListenableBuilder(
      listenable: favoritesManager,
      builder: (context, child) {
        // Estadísticas dinámicas
        final int totalSongs = mockSongs.length;
        final int totalHours =
            (favoritesManager.progressMap.values.fold(0, (a, b) => a + b) / 40)
                .round();

        return Container(
          color: AppStyles.background,
          child: SafeArea(
            child: SingleChildScrollView(
              padding: AppStyles.screenPadding,
              child: Column(
                children: [
                  // 1. Cabecera (Avatar, Nombre, Nivel)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: const AppHeader(sectionTitle: 'PERFIL'),
                  ),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 35,
                        backgroundColor: AppStyles.surface,
                        child: const Icon(
                          Icons.person,
                          size: 40,
                          color: AppStyles.primary,
                        ),
                      ),
                      AppStyles.mediumSeparator,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Mostramos el nombre de usuario real
                            Text(userName, style: AppStyles.titleLarge),
                            Text(
                              user?.email ?? 'Sin correo', // Mostramos el email completo debajo
                              style: AppStyles.subtitle.copyWith(
                                color: AppStyles.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.settings,
                          color: AppStyles.textLight,
                        ),
                      ),
                    ],
                  ),
                  AppStyles.bigSeparator,

                  // 2. Panel de Afinación
                  const TunerCard(),
                  AppStyles.bigSeparator,

                  // 3. Estadísticas (Tarjetas)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatCard(
                        '$totalSongs',
                        'CANCIONES',
                        Icons.library_music,
                      ),
                      _buildStatCard('${totalHours}h', 'TOCADAS', Icons.timer),
                      _buildStatCard(
                        '7d',
                        'RACHA ACTIVA',
                        Icons.local_fire_department,
                      ),
                    ],
                  ),
                  AppStyles.bigSeparator,

                  // 4. Herramientas y Ajustes
                  Container(
                    decoration: BoxDecoration(
                      color: AppStyles.surface,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        _buildSettingTile(
                          Icons.music_note,
                          'Calibrador de Afinador',
                          'Afinación de concierto',
                        ),
                        const Divider(height: 1, color: Colors.white12),
                        _buildSettingTile(
                          Icons.timer,
                          'Metrónomo',
                          'Sonido de madera vintage',
                        ),
                        const Divider(height: 1, color: Colors.white12),
                        _buildSettingTile(
                          Icons.dark_mode,
                          'Tema de Interfaz',
                          'Nocturno estudio (Recomendado)',
                        ),
                      ],
                    ),
                  ),
                  AppStyles.bigSeparator,

                  // 5. Botón de Cerrar Sesión
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        // Cerramos sesión en Firebase
                        await FirebaseAuth.instance.signOut();
                        // 2. Limpiamos la pila de navegación para volver a la raíz (AuthGate)

                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (context) => const AuthGate(),
                          ),
                          (route) =>
                              false, // Elimina todas las rutas anteriores
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.redAccent),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.logout, color: Colors.redAccent),
                      label: Text(
                        'Cerrar sesión de $userName',
                        style: const TextStyle(color: Colors.redAccent),
                      ),
                    ),
                  ),
                  AppStyles.bigSeparator,
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // Función auxiliar para las tarjetas de estadísticas
  Widget _buildStatCard(String value, String label, IconData icon) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppStyles.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppStyles.primary, size: 28),
            AppStyles.smallSeparator,
            Text(value, style: AppStyles.titleLarge),
            Text(label, style: AppStyles.subtitle.copyWith(fontSize: 10)),
          ],
        ),
      ),
    );
  }

  // Función auxiliar para las opciones de ajustes
  Widget _buildSettingTile(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Icon(icon, color: AppStyles.primary),
      title: Text(
        title,
        style: AppStyles.bodyText.copyWith(color: Colors.white),
      ),
      subtitle: Text(subtitle, style: AppStyles.subtitle),
      trailing: const Icon(Icons.chevron_right, color: AppStyles.textLight),
      onTap: () {},
    );
  }
}
