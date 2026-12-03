import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:guitar_mood/styles/app_styles.dart';

class TunerCard extends StatefulWidget {
  const TunerCard({super.key});

  @override
  State<TunerCard> createState() => _TunerCardState();
}

class _TunerCardState extends State<TunerCard> {
  late final AudioPlayer _audioPlayer = AudioPlayer();
  int? _selectedString;

  Future<void> _playNote(String note, int index) async {
    setState(() {
      _selectedString = index;
    });
    try {
      await _audioPlayer.play(AssetSource('audio/afinar/$note.mp3'));
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No se encontró el audio de $note')),
        );
      }
    }
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _selectedString = null);
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 450),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppStyles.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(24),
          bottom: Radius.circular(24),
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 0. INDICADOR DE ARRASTRE
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // 1. TÍTULO SUPERIOR
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'AFINADOR ESTÁNDAR',
                style: AppStyles.titleMedium.copyWith(
                  fontSize: 14,
                  letterSpacing: 1.2,
                  color: AppStyles.primary.withValues(alpha: 0.9),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppStyles.primary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.graphic_eq,
                      color: AppStyles.primary,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '440 Hz',
                      style: AppStyles.subtitle.copyWith(
                        color: AppStyles.primary,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // 2. ZONA DEL AFINADOR
          SizedBox(
            height: 280,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Imagen de la guitarra
                SizedBox(
                  width: 240,
                  height: 260,
                  child: Image.asset(
                    'assets/images/chords/guitar.webp',
                    fit: BoxFit.contain,
                  ),
                ),

                // Chips circulares alineados con las clavijas
                // Lado Izquierdo
                Positioned(
                  left: 10,
                  top: 20,
                  child: _buildTunerButton("D", 'D', 3),
                ),
                Positioned(
                  left: 10,
                  top: 70,
                  child: _buildTunerButton("A", 'A', 4),
                ),
                Positioned(
                  left: 10,
                  bottom: 115,
                  child: _buildTunerButton("E", 'E_low', 5),
                ),

                // Lado Derecho
                Positioned(
                  right: 10,
                  top: 20,
                  child: _buildTunerButton("G", 'G', 2),
                ),
                Positioned(
                  right: 10,
                  top: 70,
                  child: _buildTunerButton("B", 'B', 1),
                ),
                Positioned(
                  right: 10,
                  bottom: 115,
                  child: _buildTunerButton("E", 'E_high', 0),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Botón circular para cada cuerda
  Widget _buildTunerButton(String label, String audioFile, int index) {
    final isActive = _selectedString == index;

    return GestureDetector(
      onTap: () => _playNote(audioFile, index),
      child: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          color: isActive
              ? AppStyles.primary.withValues(alpha: 0.2)
              : AppStyles.background,
          shape: BoxShape.circle, // <-- CÍRCULO
          border: Border.all(
            color: isActive
                ? AppStyles.primary
                : AppStyles.primary.withValues(alpha: 0.5), // Borde primario
            width: isActive ? 2 : 1,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? AppStyles.primary : Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
