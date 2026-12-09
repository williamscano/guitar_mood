import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:guitar_mood/data/favorites_manager.dart';
import 'package:guitar_mood/models/song.dart';
import 'package:guitar_mood/screens/auth_gate.dart';
import 'package:guitar_mood/screens/song_detail_screen.dart';
import 'package:guitar_mood/services/song_service.dart';
import 'package:guitar_mood/styles/app_styles.dart';
import 'package:guitar_mood/widgets/app_header.dart';
import 'package:guitar_mood/widgets/practice_card.dart';
import 'package:guitar_mood/widgets/tuner_card.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final String rawUserName = user?.email?.split('@').first ?? 'Usuario';
    final String displayUser = rawUserName.isNotEmpty
        ? rawUserName[0].toUpperCase() + rawUserName.substring(1)
        : 'Usuario';
    final String initials = rawUserName.length >= 2
        ? rawUserName.substring(0, 2).toUpperCase()
        : rawUserName.toUpperCase();

    return ListenableBuilder(
      listenable: favoritesManager,
      builder: (context, child) {
        // ========================================================
        // MÉTRICAS DEL USUARIO
        // ========================================================
        final int practicedSongs = favoritesManager.progressMap.values
            .where((progress) => progress > 0)
            .length;

        // ⚠️ Heurística provisional: 1 hora = 40 puntos de progreso.
        // Sustituible por métricas reales (sesiones, timestamps) en el futuro.
        final int totalHours =
            (favoritesManager.progressMap.values.fold(0, (a, b) => a + b) / 40)
                .round();

        final favoriteSongs = favoritesManager.favoriteSongs;

        // ⚠️ Placeholder: racha inventada a partir del nº de favoritos.
        // Sustituible por cálculo real con fechas de práctica.
        final int rachaDays = 5 + (favoriteSongs.length ~/ 2);

        // ========================================================
        // TOP 3: solo favoritas con progreso > 0, ordenadas por progreso
        // ========================================================
        final List<Song> practicedList =
            favoritesManager.favoriteSongs
                .where((s) => favoritesManager.getProgress(s) > 0)
                .toList()
              ..sort(
                (a, b) => favoritesManager
                    .getProgress(b)
                    .compareTo(favoritesManager.getProgress(a)),
              );

        final List<Song> top3 = practicedList.take(3).toList();

        return Container(
          color: AppStyles.background,
          child: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: AppStyles.screenPadding,
                  child: Column(
                    children: [
                      const AppHeader(sectionTitle: 'PERFIL'),
                      AppStyles.mediumSeparator,
                      _buildUserProfile(user, displayUser, initials),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: AppStyles.screenPadding,
                    child: Column(
                      children: [
                        AppStyles.smallSeparator,

                        // 1. Estadísticas (totalSongs desde Firestore)
                        StreamBuilder<int>(
                          stream: SongService().getSongCountStream(),
                          builder: (context, snapshot) {
                            final totalSongs = snapshot.data ?? 0;
                            return _buildStatsRow(
                              totalSongs,
                              practicedSongs,
                              totalHours,
                            );
                          },
                        ),
                        AppStyles.bigSeparator,

                        // 2. Tarjeta de Racha
                        _buildStreakCard(rachaDays),
                        AppStyles.bigSeparator,

                        // 3. Top 3
                        _buildTop3Section(context, top3),
                        AppStyles.bigSeparator,

                        // 4. Herramientas y Ajustes
                        _buildToolsSection(context),
                        AppStyles.bigSeparator,

                        // 5. Botón de Cerrar Sesión
                        _buildLogoutButton(context, displayUser),
                        AppStyles.bigSeparator,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ========================================================
  // WIDGETS AUXILIARES
  // ========================================================

  Widget _buildUserProfile(User? user, String displayUser, String initials) {
    return Row(
      children: [
        CircleAvatar(
          radius: 35,
          backgroundColor: AppStyles.surface,
          child: Text(
            initials,
            style: const TextStyle(
              color: AppStyles.primary,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
        AppStyles.mediumSeparator,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(displayUser, style: AppStyles.titleLarge),
              Text(
                user?.email ?? 'Sin correo',
                style: AppStyles.subtitle.copyWith(color: AppStyles.primary),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.settings, color: AppStyles.textLight),
        ),
      ],
    );
  }

  Widget _buildStatsRow(int totalSongs, int practicedSongs, int totalHours) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildStatCard(
          '$totalSongs',
          'CANCIONES',
          Icons.library_music,
          AppStyles.amorColor,
        ),
        _buildStatCard(
          '$practicedSongs',
          'PRACTICADAS',
          Icons.check_circle_outline,
          AppStyles.desamorColor,
        ),
        _buildStatCard(
          '${totalHours}h',
          'TOCADAS',
          Icons.timer,
          AppStyles.calmaColor,
        ),
      ],
    );
  }

  Widget _buildStreakCard(int rachaDays) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppStyles.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppStyles.primary.withValues(alpha: 0.3)),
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Racha de $rachaDays días',
                      style: AppStyles.titleMedium,
                    ),
                    Text(
                      'Meta: Practica 30 min hoy',
                      style: AppStyles.subtitle,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.timer, color: AppStyles.textLight, size: 20),
              const SizedBox(width: 4),
              Text(
                '${(favoritesManager.progressMap.values.fold(0, (a, b) => a + b) / 40).round()}m',
                style: AppStyles.subtitle,
              ),
            ],
          ),
          AppStyles.mediumSeparator,
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value:
                  (favoritesManager.progressMap.values.fold(
                            0,
                            (a, b) => a + b,
                          ) /
                          400)
                      .clamp(0.0, 1.0),
              backgroundColor: AppStyles.background,
              color: AppStyles.primary,
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTop3Section(BuildContext context, List<Song> top3) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Top 3 "Las más tocadas"', style: AppStyles.titleMedium),
            Text('PROGRESO', style: AppStyles.subtitle),
          ],
        ),
        AppStyles.mediumSeparator,
        if (top3.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppStyles.surface,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.music_note,
                  size: 48,
                  color: AppStyles.textLight,
                ),
                AppStyles.smallSeparator,
                Text(
                  'Aún no has practicado ninguna canción',
                  style: AppStyles.bodyText,
                  textAlign: TextAlign.center,
                ),
                Text(
                  'Marca una como favorita y pulsa "He practicado"',
                  style: AppStyles.subtitle,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          )
        else
          ...top3.map((song) {
            return PracticeCard(
              song: song,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SongDetailScreen(song: song),
                  ),
                );
              },
            );
          }),
      ],
    );
  }

  Widget _buildToolsSection(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppStyles.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          // AFINADOR
          ListTile(
            leading: const Icon(Icons.tune, color: AppStyles.calmaColor),
            title: Text(
              'Afinador',
              style: AppStyles.bodyText.copyWith(color: Colors.white),
            ),
            subtitle: Text('Standard 440Hz', style: AppStyles.subtitle),
            trailing: const Icon(
              Icons.chevron_right,
              color: AppStyles.textLight,
            ),
            onTap: () {
              showModalBottomSheet(
                context: context,
                backgroundColor: Colors.transparent,
                isScrollControlled: true,
                builder: (context) {
                  return const Padding(
                    padding: EdgeInsets.only(bottom: 20.0, left: 16, right: 16),
                    child: TunerCard(),
                  );
                },
              );
            },
          ),
          const Divider(height: 1, color: Colors.white12),

          // DESCARGAS
          _buildSettingTile(
            Icons.download,
            'Descargas',
            'Canciones guardadas en PDF',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Descargas estará disponible pronto'),
                ),
              );
            },
          ),
          const Divider(height: 1, color: Colors.white12),

          // VER TUTORIAL
          ListTile(
            leading: const Icon(
              Icons.play_circle_outline,
              color: AppStyles.amorColor,
            ),
            title: Text(
              'Ver Tutorial',
              style: AppStyles.bodyText.copyWith(color: Colors.white),
            ),
            subtitle: Text(
              'Aprende a tocar con nosotros',
              style: AppStyles.subtitle,
            ),
            trailing: const Icon(
              Icons.chevron_right,
              color: AppStyles.textLight,
            ),
            onTap: () async {
              final Uri url = Uri.parse(
                'https://www.youtube.com/watch?v=9n8jC2fNq6A',
              );
              if (!await launchUrl(url)) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('No se pudo abrir el enlace')),
                  );
                }
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context, String displayUser) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: OutlinedButton.icon(
        onPressed: () async {
          await FirebaseAuth.instance.signOut();
          if (context.mounted) {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const AuthGate()),
              (route) => false,
            );
          }
        },
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Colors.redAccent),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        icon: const Icon(Icons.logout, color: Colors.redAccent),
        label: Text(
          'Cerrar sesión de $displayUser',
          style: const TextStyle(color: Colors.redAccent),
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String value,
    String label,
    IconData icon,
    Color iconColor,
  ) {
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
            Icon(icon, color: iconColor, size: 28),
            AppStyles.smallSeparator,
            Text(value, style: AppStyles.titleLarge),
            Text(label, style: AppStyles.subtitle.copyWith(fontSize: 10)),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingTile(
    IconData icon,
    String title,
    String subtitle, {
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppStyles.primary),
      title: Text(
        title,
        style: AppStyles.bodyText.copyWith(color: Colors.white),
      ),
      subtitle: Text(subtitle, style: AppStyles.subtitle),
      trailing: const Icon(Icons.chevron_right, color: AppStyles.textLight),
      onTap: onTap,
    );
  }
}
