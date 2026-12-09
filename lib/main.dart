import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:guitar_mood/data/favorites_manager.dart';
import 'package:guitar_mood/screens/splash_screen.dart';
import 'package:guitar_mood/styles/app_styles.dart';

import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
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

    // 1. Bind inicial:(usuario persistente),
    //    cargamos sus favoritos de Firestore.
    favoritesManager.bindToCurrentUser();

    // 2. Listener: cada vez que el usuario haga login, logout o cambie de cuenta,
    //    re-bindeamos el manager para que cargue los favoritos del usuario correcto.
    _authSub = FirebaseAuth.instance.authStateChanges().listen((user) {
      favoritesManager.bindToCurrentUser();
    });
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