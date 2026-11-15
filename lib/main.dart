import 'package:flutter/material.dart';
import 'package:guitar_mood/screens/main_screen.dart';
import 'package:guitar_mood/styles/app_styles.dart';

void main() {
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
      home: const MainScreen(),
    );
  }
}
