import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
// import 'package:guitar_mood/screens/auth_gate.dart';
import 'package:guitar_mood/screens/splash_screen.dart';
import 'package:guitar_mood/styles/app_styles.dart';

import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const GuitarMoodApp());
}

class GuitarMoodApp extends StatelessWidget {
  const GuitarMoodApp({super.key});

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
