import 'package:flutter/material.dart';
import 'package:guitar_mood/models/song.dart';
import 'package:guitar_mood/screens/song_list_screen.dart';
import 'package:guitar_mood/styles/app_styles.dart';

class MoodCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String count;
  final Color color;
  final IconData icon;
  final Mood mood;

  const MoodCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.count,
    required this.color,
    required this.icon,
    required this.mood,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SongListScreen(mood: mood)),
        );
      },
      child: Container(
        height: 160,
        padding: const EdgeInsets.all(12), 
        decoration: BoxDecoration(
          color: AppStyles.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.3), width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                Flexible( // Si el texto(superior derecha) es largo
                  child: Text(
                    count, 
                    style: AppStyles.subtitle,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const Spacer(), // Empuja el texto hacia abajo
            Text(
              title, 
              style: AppStyles.titleMedium,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            AppStyles.smallSeparator,
            Flexible( // Evita que el subtítulo rompa la tarjeta
              child: Text(
                subtitle,
                style: AppStyles.subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}