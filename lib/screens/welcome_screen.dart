import 'package:flutter/material.dart';
import 'package:guitar_mood/data/mock_songs.dart';
import 'package:guitar_mood/models/song.dart';
import 'package:guitar_mood/screens/login_screen.dart';
import 'package:guitar_mood/screens/main_screen.dart';
import 'package:guitar_mood/styles/app_styles.dart';
import 'package:guitar_mood/widgets/app_header.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  int _getSongCount(Mood mood) {
    return mockSongs.where((song) => song.mood == mood).length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 16.0,
            ),
            child: Column(
              children: [
                // 1. HEADER
                const AppHeader(sectionTitle: 'EMOTIONAL CHORDS'),
                AppStyles.bigSeparator,
                const SizedBox(height: 40),

                // 2. GRÁFICO CENTRAL
                Container(
                  height: 340,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppStyles.surface,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: AppStyles.primary.withValues(alpha: 0.3),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Chips de Ánimos
                      Positioned(
                        top: 20,
                        left: 20,
                        child: _buildMoodChip(
                          'Amor',
                          '${_getSongCount(Mood.amor)} temas',
                          Icons.favorite,
                          AppStyles.amorColor,
                        ),
                      ),
                      Positioned(
                        top: 20,
                        right: 20,
                        child: _buildMoodChip(
                          'Desamor',
                          '${_getSongCount(Mood.desamor)} temas',
                          Icons.heart_broken,
                          AppStyles.desamorColor,
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        left: 20,
                        child: _buildMoodChip(
                          'Pasión',
                          '${_getSongCount(Mood.pasion)} temas',
                          Icons.local_fire_department,
                          AppStyles.pasionColor,
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        right: 20,
                        child: _buildMoodChip(
                          'Calma',
                          '${_getSongCount(Mood.calma)} temas',
                          Icons.spa,
                          AppStyles.calmaColor,
                        ),
                      ),

                      // Círculo Central con el Logo
                      Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppStyles.background,
                          border: Border.all(
                            color: AppStyles.primary,
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppStyles.primary.withValues(alpha: 0.2),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: Image.asset(
                              'assets/images/logo/logo_guitarmood.png',
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Icon(
                                    Icons.music_note,
                                    color: AppStyles.primary,
                                    size: 50,
                                  ),
                            ),
                          ),
                        ),
                      ),

                      // Badge "Vibra en tu tono"
                      // Positioned(
                      //   bottom: 80,
                      //   child: Container(
                      //     padding: const EdgeInsets.symmetric(
                      //       horizontal: 16,
                      //       vertical: 6,
                      //     ),
                      //     decoration: BoxDecoration(
                      //       color: AppStyles.background,
                      //       borderRadius: BorderRadius.circular(20),
                      //       border: Border.all(
                      //         color: AppStyles.primary.withValues(alpha: 0.5),
                      //       ),
                      //     ),
                      //     child: Row(
                      //       mainAxisSize: MainAxisSize.min,
                      //       children: [
                      //         Container(
                      //           width: 8,
                      //           height: 8,
                      //           decoration: const BoxDecoration(
                      //             color: Colors.greenAccent,
                      //             shape: BoxShape.circle,
                      //           ),
                      //         ),
                      //         const SizedBox(width: 8),
                      //         Text(
                      //           'Vibra en tu tono',
                      //           style: AppStyles.subtitle.copyWith(
                      //             color: AppStyles.textStrong,
                      //           ),
                      //         ),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                ),

                AppStyles.bigSeparator,
                const SizedBox(height: 20),

                // 3. TEXTOS PRINCIPALES (El eslogan)
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.2,
                    ),
                    children: [
                      const TextSpan(
                        text: 'Tu guitarra conectada\ncon lo que ',
                      ),
                      TextSpan(
                        text: 'sientes',
                        style: TextStyle(color: AppStyles.primary),
                      ),
                    ],
                  ),
                ),
                AppStyles.bigSeparator,

                // 4. BOTONES
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppStyles.primary,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Comenzar a Tocar',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MainScreen(),
                      ),
                    );
                  },
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(
                        color: AppStyles.textRegular,
                        fontSize: 12,
                      ),
                      children: [
                        const TextSpan(text: 'Explorar catálogo como '),
                        const TextSpan(
                          text: 'invitado',
                          style: TextStyle(
                            decoration: TextDecoration.underline, // Subrayado
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ========================================================
  // FUNCIÓN AUXILIAR PARA LOS CHIPS
  // ========================================================
  Widget _buildMoodChip(
    String title,
    String count,
    IconData icon,
    Color color,
  ) {
    return Container(
      width: 120,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppStyles.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 14),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppStyles.titleMedium.copyWith(fontSize: 16)),
              Text(count, style: AppStyles.subtitle.copyWith(fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}
