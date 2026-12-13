import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:guitar_mood/screens/auth_gate.dart';
import 'package:guitar_mood/styles/app_styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initApp(); 
  }

  //Función asíncrona para pedir permisos y token
  Future<void> _initApp() async {
    // Pedir permisos
    await FirebaseMessaging.instance.requestPermission();

    // Obtener el token y mostrarlo en la consola
    final token = await FirebaseMessaging.instance.getToken();
    debugPrint('====================================');
    debugPrint('TOKEN FCM PARA PRUEBAS: $token');
    debugPrint('====================================');

  // Iniciar el temporizador para la pantalla de splash
    _startSplashTimer();
  }

  void _startSplashTimer() {
    Future.delayed(const Duration(milliseconds: 2000), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const AuthGate()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo o Icono de la app
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppStyles.surface,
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
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.music_note,
                      color: AppStyles.primary,
                      size: 50,
                    ),
                  ),
                ),
              ),
            ),
            AppStyles.bigSeparator,

            // Nombre de la app
            Text(
              'GuitarMood',
              style: AppStyles.titleLarge.copyWith(
                fontSize: 32,
                letterSpacing: 1.5,
              ),
            ),
            AppStyles.smallSeparator,
            Text(
              'Encuentra tu vibra musical',
              style: AppStyles.subtitle.copyWith(fontSize: 14),
            ),

            AppStyles.bigSeparator,
            AppStyles.bigSeparator,

            // Indicador de carga
            const CircularProgressIndicator(
              color: AppStyles.primary,
              strokeWidth: 3,
            ),
          ],
        ),
      ),
    );
  }
}