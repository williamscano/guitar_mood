import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_mood/models/song.dart';
import 'package:guitar_mood/screens/song_detail_screen.dart';


void main() {
  testWidgets('renders each lyric chord above its following lyrics', (
    tester,
  ) async {
    final song = Song(
      title: 'Test song',
      artist: 'Test artist',
      chords: const ['G', 'D'],
      mood: Mood.amor,
      imageUrl: '',
      lyrics: 'Palabras [G]con cambio [D]aquí\nLínea sin acorde',
    );

    await tester.pumpWidget(MaterialApp(home: SongDetailScreen(song: song)));

    final gChord = find.text('G').last;
    final firstLyrics = find.text('con cambio ');
    final dChord = find.text('D').last;
    final secondLyrics = find.text('aquí');

    expect(
      tester.getTopLeft(gChord).dy,
      lessThan(tester.getTopLeft(firstLyrics).dy),
    );
    expect(
      tester.getTopLeft(dChord).dy,
      lessThan(tester.getTopLeft(secondLyrics).dy),
    );
    expect(find.text('Línea sin acorde'), findsOneWidget);
  });
}
