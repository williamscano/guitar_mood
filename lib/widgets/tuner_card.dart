import 'package:flutter/material.dart';
import 'package:guitar_mood/styles/app_styles.dart';
import 'package:audioplayers/audioplayers.dart';

class TunerCard extends StatefulWidget {
  const TunerCard({super.key});

  @override
  State<TunerCard> createState() => _TunerCardState();
}

class _TunerCardState extends State<TunerCard> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  // Función para reproducir la nota
  Future<void> _playNote(String note) async {
    try {
      await _audioPlayer.play(AssetSource('audio/$note.mp3'));
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No se encontró el audio de $note')),
        );
      }
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose(); // Liberamos el reproductor
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppStyles.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        children: [
          // 1. ICONO IZQUIERDA
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppStyles.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.graphic_eq,
              color: AppStyles.primary,
              size: 24,
            ),
          ),
          
          const SizedBox(width: 12),

          // 2. TEXTOS CENTRALES
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Afinador Estándar',
                      style: AppStyles.titleMedium.copyWith(fontSize: 14),
                    ),
                    const SizedBox(width: 8),
                    // Chip de 440Hz
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppStyles.background,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '440Hz',
                        style: AppStyles.subtitle.copyWith(
                          color: AppStyles.primary,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                
                // CUERDAS INTERACTIVAS
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildStringButton('E', 'E_low'), // 6ª cuerda
                    _buildStringButton('A', 'A'),
                    _buildStringButton('D', 'D'),
                    _buildStringButton('G', 'G'),
                    _buildStringButton('B', 'B'),
                    _buildStringButton('E', 'E_high'), // 1ª cuerda
                  ],
                ),
              ],
            ),
          ),

          // 3. BOTÓN DERECHA (decorativo de momento)
          ElevatedButton(
            onPressed: () {
              // para luego poner funcion de afinador completo, por ahora solo muestra un mensaje
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Pulsa una cuerda para escuchar su nota')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppStyles.primary,
              foregroundColor: AppStyles.background,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Row(
              children: [
                Text(
                  'AFINAR',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
                ),
                SizedBox(width: 2),
                Icon(Icons.arrow_forward, size: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget auxiliar para cada cuerda
  Widget _buildStringButton(String label, String audioFile) {
    return GestureDetector(
      onTap: () => _playNote(audioFile),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          label,
          style: AppStyles.subtitle.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppStyles.textLight,
          ),
        ),
      ),
    );
  }
}