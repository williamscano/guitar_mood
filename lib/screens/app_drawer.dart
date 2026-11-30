import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:guitar_mood/data/navigation_manager.dart';
import 'package:guitar_mood/screens/auth_gate.dart';
import 'package:guitar_mood/styles/app_styles.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Obtenemos el usuario de Firebase
    final user = FirebaseAuth.instance.currentUser;

    // 2. Extraemos el nombre y las iniciales
    final String email = user?.email ?? 'invitado@guitarmood.com';
    final String userName = email.split('@').first;
    // Ponemos la primera letra en mayúscula para que quede bonito
    final String displayName = userName.isNotEmpty
        ? userName[0].toUpperCase() + userName.substring(1)
        : 'Invitado';
    // Iniciales para el avatar (ej: "abi" -> "AB")
    final String initials = userName.length >= 2
        ? userName.substring(0, 2).toUpperCase()
        : userName.toUpperCase();

    return Drawer(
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
                      initials, // <-- Iniciales dinámicas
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
                          displayName, // <-- Nombre dinámico
                          style: AppStyles.titleMedium.copyWith(fontSize: 16),
                        ),
                        Text(
                          email, // <-- Correo real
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
                  _buildDrawerItem(
                    Icons.explore_outlined,
                    'Explorar',
                    1,
                    context,
                  ),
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
                  _buildDrawerItem(
                    Icons.tune,
                    'Afinador',
                    null,
                    context,
                    subtitle: 'Standard 440',
                  ),
                  _buildDrawerItem(Icons.av_timer, 'Metrónomo', null, context),

                  const SizedBox(height: 16),
                  _buildSectionTitle('AJUSTES Y CUENTA'),
                  _buildDrawerItem(
                    Icons.settings,
                    'Preferencias',
                    null,
                    context,
                  ),
                  _buildDrawerItem(
                    Icons.dark_mode,
                    'Modo Oscuro Estudio',
                    null,
                    context,
                  ),

                  // 3. BOTÓN DE CERRAR SESIÓN
                  ListTile(
                    leading: const Icon(Icons.logout, color: Colors.redAccent),
                    title: const Text(
                      'Cerrar Sesión',
                      style: TextStyle(
                        color: Colors.redAccent,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    onTap: () async {
                      // Cerramos el Drawer
                      Navigator.pop(context);

                      // Cerramos sesión en Firebase
                      await FirebaseAuth.instance.signOut();

                      // Limpiamos la pila de navegación para volver al AuthGate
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

            // 4. FOOTER (Versión de la app)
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

  // Título de cada sección (PRINCIPAL, HERRAMIENTAS...)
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

  // Elemento de la lista genérico
  Widget _buildDrawerItem(
    IconData icon,
    String title,
    int? tabIndex,
    BuildContext context, {
    String? subtitle,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppStyles.textLight),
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
