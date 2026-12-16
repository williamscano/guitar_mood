import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:guitar_mood/data/navigation_manager.dart';
import 'package:guitar_mood/screens/auth_gate.dart';
import 'package:guitar_mood/styles/app_styles.dart';
import 'package:guitar_mood/widgets/tuner_card.dart';
import 'package:url_launcher/url_launcher.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final String email = user?.email ?? 'invitado@guitarmood.com';
    final String userName = email.split('@').first;
    final String displayName = userName.isNotEmpty
        ? userName[0].toUpperCase() + userName.substring(1)
        : 'Invitado';
    final String initials = userName.length >= 2
        ? userName.substring(0, 2).toUpperCase()
        : userName.toUpperCase();

    return Drawer(
      width: 280,
      backgroundColor: AppStyles.background,
      child: SafeArea(
        child: Column(
          children: [
            // 1. CABECERA DEL DRAWER (Perfil del usuario)
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Colors.white.withValues(alpha: 0.1),
                  ),
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: AppStyles.primary,
                    child: Text(
                      initials,
                      style: const TextStyle(
                        color: AppStyles.background,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  AppStyles.mediumSeparator,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          displayName,
                          style: AppStyles.titleMedium.copyWith(fontSize: 16),
                        ),
                        Text(
                          email,
                          style: AppStyles.subtitle.copyWith(fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 2. LISTA DE OPCIONES
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: [
                  _buildSectionTitle('PRINCIPAL'),
                  _buildDrawerItem(Icons.star_border, 'Ánimos', 0, context),
                  _buildDrawerItem(Icons.search, 'Explorar', 1, context),
                  _buildDrawerItem(
                    Icons.favorite_border,
                    'Favoritos',
                    2,
                    context,
                  ),
                  _buildDrawerItem(
                    Icons.person_outline,
                    'Mi Perfil',
                    3,
                    context,
                  ),

                  const SizedBox(height: 16),
                  _buildSectionTitle('HERRAMIENTAS'),

                  // AFINADOR
                  ListTile(
                    leading: const Icon(
                      Icons.tune,
                      color: AppStyles.calmaColor,
                    ),
                    title: Text(
                      'Afinador',
                      style: AppStyles.bodyText.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: Text('Standard 440', style: AppStyles.subtitle),
                    onTap: () {
                      Navigator.pop(context);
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
                  ),

                  // VER TUTORIAL
                  ListTile(
                    leading: const Icon(
                      Icons.play_circle_outline,
                      color: AppStyles.amorColor,
                    ),
                    title: Text(
                      'Ver Tutorial',
                      style: AppStyles.bodyText.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(
                      'Aprende a tocar',
                      style: AppStyles.subtitle,
                    ),
                    onTap: () async {
                      Navigator.pop(context);
                      final Uri url = Uri.parse(
                        'https://www.youtube.com/watch?v=9n8jC2fNq6A',
                      );
                      if (!await launchUrl(url)) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('No se pudo abrir el enlace'),
                            ),
                          );
                        }
                      }
                    },
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 8.0,
                    ),
                    child: Divider(color: Colors.white12, thickness: 1),
                  ),

                  //BOTÓN PARA CAMBIAR EL IDIOMA
                  _buildSectionTitle('AJUSTES'),
                  ValueListenableBuilder<Locale>(
                    valueListenable: appLocale,
                    builder: (context, currentLocale, child) {
                      final isSpanish = currentLocale.languageCode == 'es';
                      return ListTile(
                        leading: const Icon(
                          Icons.language,
                          color: AppStyles.primary,
                        ),
                        title: Text(
                          'Idioma',
                          style: AppStyles.bodyText.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        subtitle: Text(
                          isSpanish ? 'Español' : 'Català',
                          style: AppStyles.subtitle,
                        ),
                        trailing: const Icon(
                          Icons.chevron_right,
                          color: AppStyles.textLight,
                        ),
                        onTap: () {
                          // Cambia entre 'es' y 'ca'
                          appLocale.value = isSpanish
                              ? const Locale('ca')
                              : const Locale('es');
                        },
                      );
                    },
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 8.0,
                    ),
                    child: Divider(color: Colors.white12, thickness: 1),
                  ),

                  // 3. BOTÓN DE CERRAR SESIÓN
                  ListTile(
                    leading: const Icon(Icons.logout, color: Colors.redAccent),
                    title: Text(
                      'Cerrar sesión de $displayName',
                      style: const TextStyle(
                        color: Colors.redAccent,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    onTap: () async {
                      Navigator.pop(context);
                      await FirebaseAuth.instance.signOut();
                      if (context.mounted) {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (context) => const AuthGate(),
                          ),
                          (route) => false,
                        );
                      }
                    },
                  ),
                ],
              ),
            ),

            // 4. FOOTER
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Center(
                child: Text(
                  'GuitarMood v1.0',
                  style: AppStyles.subtitle.copyWith(fontSize: 10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 16, bottom: 8),
      child: Text(
        title,
        style: AppStyles.subtitle.copyWith(
          color: AppStyles.textLight,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.0,
        ),
      ),
    );
  }

  Widget _buildDrawerItem(
    IconData icon,
    String title,
    int? tabIndex,
    BuildContext context, {
    String? subtitle,
    Color? iconColor,
  }) {
    return ListTile(
      leading: Icon(icon, color: iconColor ?? AppStyles.textLight),
      title: Text(
        title,
        style: AppStyles.bodyText.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: subtitle != null
          ? Text(subtitle, style: AppStyles.subtitle)
          : null,
      trailing: subtitle == null
          ? const Icon(
              Icons.chevron_right,
              color: AppStyles.textLight,
              size: 18,
            )
          : null,
      onTap: () {
        if (tabIndex != null) {
          currentTabIndex.value = tabIndex;
          Navigator.pop(context);
        } else {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('La herramienta "$title" estará disponible pronto'),
            ),
          );
        }
      },
    );
  }
}
