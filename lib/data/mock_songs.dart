import 'package:guitar_mood/models/song.dart';

final List<Song> mockSongs = [
  // ==========================================
  // ❤️ AMOR (Románticas y Baladas)
  // ==========================================
  Song(
    title: 'Bésame Mucho',
    artist: 'Los Panchos',
    chords: ['Em', 'Am', 'B7'],
    mood: Mood.amor,
    imageUrl: 'assets/images/songs/besame.png',
    lyrics: '''
[Em]Bésame, bésame[Am]mucho,
como si fuera esta[B7]noche
la última[Em]vez.
[Em]Bésame, bésame[Am]mucho,
que tengo miedo a [B7]perderte,
perderte[Em]después.''',
  ),

  Song(
    title: 'Perfect',
    artist: 'Ed Sheeran',
    chords: ['G', 'E7', 'C', 'D'],
    mood: Mood.amor,
    imageUrl: 'assets/images/songs/perfect.png',
    lyrics: '''
​I found a[G]love for[Em7]me
Darling, just [C]dive right in
And follow my[D]lead
Well, I found a[G]girl
Beautiful and [E7]sweet
​Oh, I never [C]knew you were the someone
​Waiting for[D]me''',
  ),
  Song(
    title: 'Tarde o Temprano',
    artist: 'Camilo & Guitarra Acústica',
    chords: ['G', 'E7', 'C', 'D'],
    mood: Mood.amor,
    imageUrl: 'assets/images/songs/tarde.png',
    lyrics: '''[G] Sé que volverás una tarde de abril
[E7] con la misma sonrisa que me hizo temblar...
[C] Y afinando las cuerdas para sentir
[D] que el amor nunca deja de sonar...
[G] Tarde o temprano, cada acorde vuelve al mar,
[Em] cada silencio sabe lo que vas a cantar.''',
  ),
  Song(
    title: 'Ojos Noche',
    artist: 'Elsa y Elmar',
    chords: ['C', 'A7', 'F7', 'G'],
    mood: Mood.amor,
    imageUrl: 'assets/images/songs/ojos.png',
    lyrics: '''[C] Tienes ojos de noche, de ciudad sin luz,
[A7] de esos que brillan cuando no hay luna.
[F7] Y en la penumbra de tu habitación,
[G] me pierdo buscando la salida.''',
  ),
  Song(
    title: 'Te quiero',
    artist: 'Hombres G',
    chords: ['C', 'G', 'Am', 'G'],
    mood: Mood.amor,
    imageUrl: 'assets/images/songs/tequiero.png',
    lyrics: '''[C] Te quiero, [G]te quiero,
[Am] te quiero, [F]te quiero,
[C] y no sé [G]qué hacer,
[Am] si no estás [F]conmigo.''',
  ),

  // ==========================================
  // 💔 DESAMOR (Melancolía y Adiós)
  // ==========================================
  Song(
    title: 'Tears in Heaven',
    artist: 'Eric Clapton',
    chords: ['A', 'Em', 'Fm'],
    mood: Mood.desamor,
    imageUrl: 'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?q=80&w=200&auto=format&fit=crop',
    lyrics: '''[A] Would you know my name
[Em] If I saw you in heaven?
[Fm] Would it be the same
[Em] If I saw you in heaven?''',
  ),
  Song(
    title: 'Someone Like You',
    artist: 'Adele',
    chords: ['C', 'G', 'Am', 'F'],
    mood: Mood.desamor,
    imageUrl: 'https://images.unsplash.com/photo-1575395372205-8951fc17c2fb?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
    lyrics: '''[C] I heard that you're settled down
[G] That you found a girl and you're married now
[Am] I heard that your dreams came true
[F] Guess she gave you things I didn't give to you''',
  ),
  Song(
    title: 'La Incondicional',
    artist: 'Luis Miguel',
    chords: ['C', 'Am', 'F', 'G'],
    mood: Mood.desamor,
    imageUrl: 'https://images.unsplash.com/photo-1780580940878-248a6ad4b626?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
    lyrics: '''[C] Tú, la misma de ayer,
[Am] la incondicional, la que no espera nada,
[F] la que se queda en silencio,
[G] cuando el amor se acaba.''',
  ),
  Song(
    title: 'Creep',
    artist: 'Radiohead',
    chords: ['G', 'B', 'C', 'Cm'],
    mood: Mood.desamor,
    imageUrl: 'https://images.unsplash.com/photo-1520694478166-daaaaec95b69?q=80&w=200&auto=format&fit=crop',
    lyrics: '''[G] When you were here before,
[B] Couldn't look you in the eye.
[C] You're just like an angel,
[Cm] Your skin makes me cry.''',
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
    lyrics: '''[G] Rayando el sol, me voy acercando,
[D] y cada paso que doy es un latido.
[C] Siento que el viento me empuja,
[Em] y el fuego corre por mis venas.''',
  ),
  Song(
    title: 'De Música Ligera',
    artist: 'Soda Stereo',
    chords: ['Bm', 'G', 'D', 'A'],
    mood: Mood.pasion,
    imageUrl: 'https://images.unsplash.com/photo-1501386761578-eac5c94b800a?q=80&w=200&auto=format&fit=crop',
    lyrics: '''[Bm] Ella usó un vestido rojo,
[G] y el ritmo de la música ligera.
[D] Todos bailaban sin parar,
[A] en la oscuridad de la carretera.''',
  ),
  Song(
    title: 'La Bamba',
    artist: 'Ritchie Valens',
    chords: ['C', 'F', 'G'],
    mood: Mood.pasion,
    imageUrl: 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?q=80&w=200&auto=format&fit=crop',
    lyrics: '''[C] Para bailar la bamba,
[F] para bailar la bamba,
[G] se necesita una poca de gracia,
[C] una poca de gracia y otra cosita.''',
  ),
  Song(
    title: 'Wonderwall',
    artist: 'Oasis',
    chords: ['E7', 'G', 'D', 'A7'],
    mood: Mood.pasion,
    imageUrl: 'https://images.unsplash.com/photo-1461784121038-f088ca1e7714?q=80&w=200&auto=format&fit=crop',
    lyrics: '''[E7] Today is gonna be the day
[G] That they're gonna throw it back to you,
[D] By now you should've somehow
[A7] Realized what you gotta do.''',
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
    lyrics: '''[Am] I was scared of dentists and the dark,
[G] I was scared of pretty girls and starting conversations.
[C] Oh, all my friends are turning green,
[Am] You're the magician's assistant in their dreams.''',
  ),
  Song(
    title: 'Sunset Lover',
    artist: 'Petit Biscuit',
    chords: ['Em', 'C', 'G', 'D'],
    mood: Mood.calma,
    imageUrl: 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?q=80&w=200&auto=format&fit=crop',
    lyrics: '''[Em] (Instrumental)
[C] (Instrumental)
[G] (Instrumental)
[D] (Instrumental)
[Em] Siente el atardecer, deja que el viento te lleve.''',
  ),
  Song(
    title: 'Big Jet Plane',
    artist: 'Angus & Julia Stone',
    chords: ['C', 'G', 'Am', 'F'],
    mood: Mood.calma,
    imageUrl: 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?q=80&w=200&auto=format&fit=crop',
    lyrics: '''[C] She said, "Hello, mister, pleased to meet ya"
[G] I wanna hold her, I wanna kiss her
[Am] She smelled of daisies, she smelled of daisies
[F] She drive me crazy, she drive me crazy''',
  ),
  Song(
    title: 'Holocene',
    artist: 'Bon Iver',
    chords: ['C', 'Em', 'Am', 'G'],
    mood: Mood.calma,
    imageUrl: 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?q=80&w=200&auto=format&fit=crop',
    lyrics: '''[C] And at once I knew, I was not magnificent
[Em] Strayed above the highway aisle
[Am] Jagged vacance, thick with ice
[G] And I could see for miles, miles, miles''',
  ),
];
