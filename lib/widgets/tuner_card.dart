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
      // Ancho máximo para que no se estire en pantallas grandes
      constraints: const BoxConstraints(maxWidth: 450),
      width: double.infinity,
      // Padding para el modal
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppStyles.surface,
        // Bordes redondeados arriba (estilo modal) y abajo
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(24),
          bottom: Radius.circular(24),
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        // mainAxisSize.min hace que la columna ocupe solo lo que necesita
        mainAxisSize: MainAxisSize.min,
        children: [
          // 0. INDICADOR DE ARRASTRE (La rayita gris del modal)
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
                child: Text(
                  '440 Hz',
                  style: AppStyles.subtitle.copyWith(
                    color: AppStyles.primary,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16), // Espacio entre título y guitarra
          // 2. ZONA DEL AFINADOR (Altura fija para el Stack)
          SizedBox(
            height: 280, // Le damos una altura fija al Stack para posicionar bien los chips
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Imagen de la guitarra
                SizedBox(
                  width: 300,
                  height: 260,
                  child: Image.asset(
                    'assets/images/chords/guitar.webp',
                    fit: BoxFit.contain,
                  ),
                ),

                // Chips alineados con las clavijas
                // Lado Izquierdo
                Positioned(
                  left: 0,
                  top: 20,
                  child: _buildTunerButton("4ta. RE", "D", "147Hz", 'D', 3),
                ),
                Positioned(
                  left: 0,
                  top: 70,
                  child: _buildTunerButton("5ta. LA", "A", "110Hz", 'A', 4),
                ),
                Positioned(
                  left: 0,
                  bottom: 120,
                  child: _buildTunerButton("6ta. MI", "E", "82Hz", 'E_low', 5),
                ),

                // Lado Derecho
                Positioned(
                  right: 0,
                  top: 20,
                  child: _buildTunerButton("3ra. SOL", "G", "196Hz", 'G', 2),
                ),
                Positioned(
                  right: 0,
                  top: 70,
                  child: _buildTunerButton("2da. SI", "B", "247Hz", 'B', 1),
                ),
                Positioned(
                  right: 0,
                  bottom: 120,
                  child: _buildTunerButton(
                    "1ra. MI",
                    "E",
                    "330Hz",
                    'E_high',
                    0,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildTunerButton(
    String label,
    String note,
    String freq,
    String audioFile,
    int index,
  ) {
    final isActive = _selectedString == index;

    return GestureDetector(
      onTap: () => _playNote(audioFile, index),
      child: Container(
        width: 95, // Un poco más ancho para que quepa "4ta. RE"
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: isActive
              ? AppStyles.primary.withValues(alpha: 0.2)
              : AppStyles.background,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isActive ? AppStyles.primary : Colors.transparent,
            width: isActive ? 1 : 0,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: isActive ? AppStyles.primary : Colors.tealAccent,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '$note · $freq',
                    style: TextStyle(
                      color: isActive ? AppStyles.primary : Colors.white54,
                      fontSize: 9,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
