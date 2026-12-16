import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:guitar_mood/data/chord_images.dart';
import 'package:guitar_mood/models/song.dart';
import 'package:guitar_mood/styles/app_styles.dart';

class ChordBottomSheet extends StatefulWidget {
  final String chordName;
  final Song song;
  const ChordBottomSheet({
    super.key,
    required this.chordName,
    required this.song,
  });

  @override
  State<ChordBottomSheet> createState() => _ChordBottomSheetState();
}

class _ChordBottomSheetState extends State<ChordBottomSheet> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isPlaying = false;

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final imagePath = chordImages[widget.chordName];

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        height: 300,
        width: 320,
        decoration: const BoxDecoration(
          color: AppStyles.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 12, bottom: 20),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppStyles.textLight,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Text(
              'Acorde: ${widget.chordName}',
              style: AppStyles.titleLarge.copyWith(
                color: widget.song.mood.color,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GestureDetector(
                onTap: () async {
                  setState(() => _isPlaying = true);

                  final navigator = Navigator.of(context);
                  final scaffoldMessenger = ScaffoldMessenger.of(context);

                  try {
                    await _audioPlayer.play(
                      AssetSource('audio/${widget.chordName}.mp3'),
                    );
                  } catch (e) {
                    navigator.pop();
                    scaffoldMessenger.showSnackBar(
                      SnackBar(
                        content: Text(
                          'No se pudo reproducir el acorde ${widget.chordName}',
                        ),
                        backgroundColor: widget.song.mood.color,
                        behavior: SnackBarBehavior.floating,
                        margin: const EdgeInsets.all(16),
                      ),
                    );
                    return;
                  }

                  Future.delayed(const Duration(milliseconds: 1500), () {
                    if (mounted) setState(() => _isPlaying = false);
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  decoration: BoxDecoration(
                    color: _isPlaying
                        ? widget.song.mood.color.withValues(alpha: 0.15)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      Image.asset(
                        imagePath!,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) => Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.music_note,
                                size: 80,
                                color: AppStyles.primary,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Gráfico del acorde ${widget.chordName}',
                                style: AppStyles.subtitle,
                              ),
                            ],
                          ),
                        ),
                      ),
                      AnimatedScale(
                        scale: _isPlaying ? 1.2 : 1.0,
                        duration: const Duration(milliseconds: 300),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: _isPlaying
                                ? widget.song.mood.color.withValues(alpha: 0.3)
                                : Colors.black.withValues(alpha: 0.6),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.play_arrow_rounded,
                            color: widget.song.mood.color,
                            size: 40,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(bottom: 24.0, top: 12.0),
              child: Text(
                'Toca para escuchar el acorde',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
