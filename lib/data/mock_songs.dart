import 'package:guitar_mood/models/song.dart';

final List<Song> mockSongs = [
  // ==========================================
  // ❤️ AMOR (Románticas y Baladas)
  // ==========================================
  Song(
    title: 'Tarde o Temprano',
    artist: 'Camilo & Guitarra Acústica',
    chords: ['G', 'Em', 'C', 'D'],
    mood: Mood.amor,
    imageUrl: 'https://images.unsplash.com/photo-1510915361894-db8b60106cb1?q=80&w=200&auto=format&fit=crop',
  ),
  Song(
    title: 'Ojos Noche',
    artist: 'Elsa y Elmar',
    chords: ['C', 'Am7', 'Fmaj7', 'G'],
    mood: Mood.amor,
    imageUrl: 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?q=80&w=200&auto=format&fit=crop',
  ),
  Song(
    title: 'Perfect',
    artist: 'Ed Sheeran',
    chords: ['G', 'Em', 'C', 'D'],
    mood: Mood.amor,
    imageUrl: 'https://plus.unsplash.com/premium_photo-1667126444822-94fb21279436?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
  ),
  Song(
    title: 'Bésame Mucho',
    artist: 'Consuelo Velázquez',
    chords: ['Am', 'Dm', 'E7', 'Am'],
    mood: Mood.amor,
    imageUrl: 'https://images.unsplash.com/photo-1518609878373-06d740f60d8b?q=80&w=200&auto=format&fit=crop',
  ),

  // ==========================================
  // 💔 DESAMOR (Melancolía y Adiós)
  // ==========================================
  Song(
    title: 'Tears in Heaven',
    artist: 'Eric Clapton',
    chords: ['A', 'E/G#', 'F#m'],
    mood: Mood.desamor,
    imageUrl: 'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?q=80&w=200&auto=format&fit=crop',
  ),
  Song(
    title: 'Someone Like You',
    artist: 'Adele',
    chords: ['C', 'G', 'Am', 'F'],
    mood: Mood.desamor,
    imageUrl: 'https://images.unsplash.com/photo-1575395372205-8951fc17c2fb?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
  ),
  Song(
    title: 'La Incondicional',
    artist: 'Luis Miguel',
    chords: ['C', 'Am', 'F', 'G'],
    mood: Mood.desamor,
    imageUrl: 'https://images.unsplash.com/photo-1780580940878-248a6ad4b626?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
  ),
  Song(
    title: 'Creep',
    artist: 'Radiohead',
    chords: ['G', 'B', 'C', 'Cm'],
    mood: Mood.desamor,
    imageUrl: 'https://images.unsplash.com/photo-1520694478166-daaaaec95b69?q=80&w=200&auto=format&fit=crop',
  ),

  // ==========================================
  // 🔥 PASIÓN (Fuerza, Rock y Ritmo)
  // ==========================================
  Song(
    title: 'Rayando el Sol',
    artist: 'Maná',
    chords: ['G', 'D', 'C', 'Em'],
    mood: Mood.pasion,
    imageUrl: 'https://images.unsplash.com/photo-1483513208063-7ae9315481fa?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
  ),
  Song(
    title: 'De Música Ligera',
    artist: 'Soda Stereo',
    chords: ['Bm', 'G', 'D', 'A'],
    mood: Mood.pasion,
    imageUrl: 'https://images.unsplash.com/photo-1501386761578-eac5c94b800a?q=80&w=200&auto=format&fit=crop',
  ),
  Song(
    title: 'La Bamba',
    artist: 'Ritchie Valens',
    chords: ['C', 'F', 'G'],
    mood: Mood.pasion,
    imageUrl: 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?q=80&w=200&auto=format&fit=crop',
  ),
  Song(
    title: 'Wonderwall',
    artist: 'Oasis',
    chords: ['Em7', 'G', 'Dsus4', 'A7sus4'],
    mood: Mood.pasion,
    imageUrl: 'https://images.unsplash.com/photo-1461784121038-f088ca1e7714?q=80&w=200&auto=format&fit=crop',
  ),

  // ==========================================
  // 🧘 CALMA (Paz, Folk y Acústico)
  // ==========================================
  Song(
    title: 'Riptide',
    artist: 'Vance Joy',
    chords: ['Am', 'G', 'C'],
    mood: Mood.calma,
    imageUrl: 'https://images.unsplash.com/photo-1470229722913-7c0e2dbbafd3?q=80&w=200&auto=format&fit=crop',
  ),
  Song(
    title: 'Sunset Lover',
    artist: 'Petit Biscuit',
    chords: ['Em', 'C', 'G', 'D'],
    mood: Mood.calma,
    imageUrl: 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?q=80&w=200&auto=format&fit=crop',
  ),
  Song(
    title: 'Big Jet Plane',
    artist: 'Angus & Julia Stone',
    chords: ['C', 'G', 'Am', 'F'],
    mood: Mood.calma,
    imageUrl: 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?q=80&w=200&auto=format&fit=crop',
  ),
  Song(
    title: 'Holocene',
    artist: 'Bon Iver',
    chords: ['C', 'Em', 'Am', 'G'],
    mood: Mood.calma,
    imageUrl: 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?q=80&w=200&auto=format&fit=crop',
  ),
];
