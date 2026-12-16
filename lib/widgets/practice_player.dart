import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:guitar_mood/models/song.dart';
import 'package:guitar_mood/styles/app_styles.dart';

class PracticePlayer extends StatefulWidget {
  final Song song;
  const PracticePlayer({super.key, required this.song});

  @override
  State<PracticePlayer> createState() => _PracticePlayerState();
}

class _PracticePlayerState extends State<PracticePlayer> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool isPlaying = false;
  Duration currentPosition = Duration.zero;
  Duration totalDuration = Duration.zero;

  @override
  void initState() {
    super.initState();
    _audioPlayer.onPositionChanged.listen((position) {
      if (mounted) setState(() => currentPosition = position);
    });
    _audioPlayer.onDurationChanged.listen((duration) {
      if (mounted) setState(() => totalDuration = duration);
    });
    _audioPlayer.onPlayerStateChanged.listen((state) {
      if (mounted) setState(() => isPlaying = state == PlayerState.playing);
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppStyles.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: widget.song.mood.color.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          IconButton(
            iconSize: 40,
            color: widget.song.mood.color,
            icon: Icon(
              isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled,
            ),
            onPressed: () async {
              if (!isPlaying) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('⭐ ¡Pásate a Premium y desbloquea las pistas!'),
                    backgroundColor: widget.song.mood.color,
                    duration: const Duration(seconds: 4),
                  ),
                );
              }
              if (isPlaying) {
                await _audioPlayer.pause();
              } else {
                await _audioPlayer.play(AssetSource('audio/pista_generica.mp3'));
              }
            },
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Pista de acompañamiento', style: AppStyles.subtitle),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: totalDuration.inSeconds > 0
                        ? currentPosition.inSeconds / totalDuration.inSeconds
                        : 0,
                    backgroundColor: AppStyles.background,
                    color: widget.song.mood.color,
                    minHeight: 6,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '${_formatDuration(currentPosition)} / ${_formatDuration(totalDuration)}',
            style: AppStyles.subtitle.copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }
}