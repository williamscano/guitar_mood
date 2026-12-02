import 'package:flutter/material.dart';
import 'package:guitar_mood/widgets/tuner_card.dart';
import 'package:guitar_mood/styles/app_styles.dart';

class TunerScreen extends StatelessWidget {
  const TunerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text('Afinador', style: AppStyles.titleMedium),
        centerTitle: true,
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: TunerCard(), // Reutilizamos el widget que ya tienes
        ),
      ),
    );
  }
}