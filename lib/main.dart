import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:guitar_mood/data/favorites_manager.dart';
import 'package:guitar_mood/screens/splash_screen.dart';
import 'package:guitar_mood/screens/song_detail_screen.dart'; 
import 'package:guitar_mood/services/song_service.dart'; 
import 'package:guitar_mood/styles/app_styles.dart';

import 'firebase_options.dart';

// 1. Clave global
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

// 2. Manejador de segundo plano (obligatorio para Firebase)
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  debugPrint("Mensaje en segundo plano: ${message.messageId}");
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // 3. Registrar el manejador de segundo plano
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  runApp(const GuitarMoodApp());
}

class GuitarMoodApp extends StatefulWidget {
  const GuitarMoodApp({super.key});

  @override
  State<GuitarMoodApp> createState() => _GuitarMoodAppState();
}

class _GuitarMoodAppState extends State<GuitarMoodApp> {
  StreamSubscription<User?>? _authSub;

  @override
  void initState() {
    super.initState();

    // --- Lógica de Favoritos ---
    favoritesManager.bindToCurrentUser();
    _authSub = FirebaseAuth.instance.authStateChanges().listen((user) {
      favoritesManager.bindToCurrentUser();
    });

    // --- Lógica de Notificaciones ---
    _setupFCMListeners();
  }

  // 4. Configuración de los 3 estados de la app
  void _setupFCMListeners() {
    // App en SEGUNDO PLANO (Minimizada)
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _handleNotificationTap(message);
    });

    // App CERRADA (Terminada)
    FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) {
      if (message != null) {
        // Pequeño retraso para que el Navigator esté montado y el Splash termine
        Future.delayed(const Duration(milliseconds: 2500), () {
          _handleNotificationTap(message);
        });
      }
    });
  }

  // 5. Función que procesa el clic y navega
  void _handleNotificationTap(RemoteMessage message) {
    final songTitle = message.data['song_title'];
    debugPrint('====================================');
    debugPrint('NOTIFICACIÓN TOCADA. Canción: $songTitle');
    
    if (songTitle != null) {
      SongService().getSongByTitle(songTitle).then((song) {
        if (song != null && navigatorKey.currentState != null) {
          debugPrint('Canción encontrada. Navegando a detalle...');
          navigatorKey.currentState!.push(
            MaterialPageRoute(builder: (_) => SongDetailScreen(song: song)),
          );
        } else {
          debugPrint('ERROR: Canción no encontrada en Firestore o Navigator nulo');
        }
      });
    } else {
      debugPrint('ERROR: No se recibió el dato song_title');
    }
    debugPrint('====================================');
  }

  @override
  void dispose() {
    _authSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GuitarMood',
      navigatorKey: navigatorKey, // Clave global para navegación desde notificaciones
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppStyles.background,
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}