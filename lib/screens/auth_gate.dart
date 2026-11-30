import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:guitar_mood/screens/main_screen.dart';
import 'package:guitar_mood/screens/welcome_screen.dart';
import 'package:guitar_mood/styles/app_styles.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // Mientras carga, mostramos un indicador
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: AppStyles.background,
            body: Center(
              child: CircularProgressIndicator(color: AppStyles.primary),
            ),
          );
        }

        // Si hay un usuario logueado, entramos a la app
        if (snapshot.hasData) {
          return const MainScreen();
        }

        // Si no hay usuario, mostramos la pantalla de bienvenida
        return const WelcomeScreen();
      },
    );
  }
}