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
    lyrics: '''[Em]Bésame, bésame[Am]mucho,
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
  // NUEVAS DE AMOR
  Song(
    title: 'Can\'t Help Falling in Love',
    artist: 'Elvis Presley',
    chords: ['C', 'Em', 'Am', 'F', 'G'],
    mood: Mood.amor,
    imageUrl: 'assets/images/songs/falling.png',
    lyrics: '''[C] Wise men [Em] say only [Am] fools rush [F] in
[C] But [G] I can't [F] help [G] falling in [C] love with [G] you
[C] Shall I [Em] stay? Would it [Am] be a [F] sin
[C] If [G] I can't [F] help [G] falling in [C] love with [F] you''',
  ),
  Song(
    title: 'Mariposa Traicionera',
    artist: 'Maná',
    chords: ['Am', 'F', 'C', 'G'],
    mood: Mood.amor,
    imageUrl: 'assets/images/songs/mariposa.png',
    lyrics: '''[Am] Mariposa traicionera, [F] de alas negras,
[C] que te llevas mi amor, [G] y no lo devuelves.
[Am] Vuela, vuela, [F] no te detengas,
[C] pero llévame contigo [G] a donde quiera.''',
  ),

  // ==========================================
  // 💔 DESAMOR (Melancolía y Adiós)
  // ==========================================
  Song(
    title: 'Tears in Heaven',
    artist: 'Eric Clapton',
    chords: ['A', 'Em', 'Fm'],
    mood: Mood.desamor,
    imageUrl: 'assets/images/songs/tears.png',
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
    imageUrl: 'assets/images/songs/someone.png',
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
    imageUrl: 'assets/images/songs/incondicional.png',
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
    imageUrl: 'assets/images/songs/creep.png',
    lyrics: '''[G] When you were here before,
[B] Couldn't look you in the eye.
[C] You're just like an angel,
[Cm] Your skin makes me cry.''',
  ),
  // NUEVAS DE DESAMOR
  Song(
    title: 'Fix You',
    artist: 'Coldplay',
    chords: ['C', 'Em', 'Am', 'G'],
    mood: Mood.desamor,
    imageUrl: 'assets/images/songs/fixyou.png',
    lyrics: '''[C] When you try your best but you don't succeed
[Em] When you get what you want but not what you need
[Am] When you feel so tired but you can't sleep
[G] Stuck in reverse''',
  ),
  Song(
    title: 'El Triste',
    artist: 'José José',
    chords: ['Am', 'Dm', 'G', 'C'],
    mood: Mood.desamor,
    imageUrl: 'assets/images/songs/triste.png',
    lyrics: '''[Am] Qué triste fue decirnos adiós,
[Dm] cuando nos adorábamos más.
[G] Hasta la golondrina emigró,
[C] presagiando el final.''',
  ),
  Song(
    title: 'Hurt',
    artist: 'Johnny Cash',
    chords: ['Am', 'C', 'D', 'G'],
    mood: Mood.desamor,
    imageUrl: 'assets/images/songs/hurt.png',
    lyrics: '''[Am] I hurt myself today
[C] To see if I still feel
[D] I focus on the pain
[G] The only thing that's real''',
  ),

  // ==========================================
  // 🔥 PASIÓN (Fuerza, Rock y Ritmo)
  // ==========================================
  Song(
    title: 'Rayando el Sol',
    artist: 'Maná',
    chords: ['G', 'D', 'C', 'Em'],
    mood: Mood.pasion,
    imageUrl: 'assets/images/songs/rayando.png',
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
    imageUrl: 'assets/images/songs/musicaligera.png',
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
    imageUrl: 'assets/images/songs/bamba.png',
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
    imageUrl: 'assets/images/songs/wonderwall.png',
    lyrics: '''[E7] Today is gonna be the day
[G] That they're gonna throw it back to you,
[D] By now you should've somehow
[A7] Realized what you gotta do.''',
  ),
  // NUEVAS DE PASIÓN
  Song(
    title: 'Livin\' on a Prayer',
    artist: 'Bon Jovi',
    chords: ['Em', 'C', 'D', 'G'],
    mood: Mood.pasion,
    imageUrl: 'assets/images/songs/prayer.png',
    lyrics: '''[Em] Once upon a time not so long ago
[C] Tommy used to work on the docks
[D] Union's been on strike, he's down on his luck
[G] It's tough, so tough''',
  ),
  Song(
    title: 'La Camisa Negra',
    artist: 'Juanes',
    chords: ['Am', 'G', 'F', 'E7'],
    mood: Mood.pasion,
    imageUrl: 'assets/images/songs/camisa.png',
    lyrics: '''[Am] Tengo la camisa negra
[G] porque negra tengo el alma
[F] y no me importa la muerte
[E7] porque ahora tengo tu amor''',
  ),
  Song(
    title: 'Smells Like Teen Spirit',
    artist: 'Nirvana',
    chords: ['F', 'B', 'A', 'D'],
    mood: Mood.pasion,
    imageUrl: 'assets/images/songs/teenspirit.png',
    lyrics: '''[F] Load up on guns, bring your friends
[B] It's fun to lose and to pretend
[A] She's over-bored and self-assured
[D] Oh no, I know a dirty word''',
  ),

  // ==========================================
  // 🧘 CALMA (Paz, Folk y Acústico)
  // ==========================================
  Song(
    title: 'Riptide',
    artist: 'Vance Joy',
    chords: ['Am', 'G', 'C'],
    mood: Mood.calma,
    imageUrl: 'assets/images/songs/riptide.png',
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
    imageUrl: 'assets/images/songs/sunset.png',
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
    imageUrl: 'assets/images/songs/bigjet.png',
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
    imageUrl: 'assets/images/songs/holocene.png',
    lyrics: '''[C] And at once I knew, I was not magnificent
[Em] Strayed above the highway aisle
[Am] Jagged vacance, thick with ice
[G] And I could see for miles, miles, miles''',
  ),
  // NUEVAS DE CALMA
  Song(
    title: 'Bloom',
    artist: 'The Paper Kites',
    chords: ['C', 'G', 'Am', 'F'],
    mood: Mood.calma,
    imageUrl: 'assets/images/songs/bloom.png',
    lyrics: '''[C] In the morning when I wake
[G] And the sun is coming through
[Am] Oh, you fill my lungs with sweetness
[F] And you fill my head with you''',
  ),
  Song(
    title: 'Sofía',
    artist: 'Álvaro Soler',
    chords: ['C', 'G', 'Am', 'F'],
    mood: Mood.calma,
    imageUrl: 'assets/images/songs/sofia.png',
    lyrics: '''[C] Sofía, [G] sueña con un mundo mejor
[Am] Sofía, [F] quiere que la dejen en paz
[C] Y no [G] entiende de razones
[Am] ni de [F] guerras ni de balas''',
  ),
  Song(
    title: 'Yellow',
    artist: 'Coldplay',
    chords: ['C', 'G', 'F', 'Am'],
    mood: Mood.calma,
    imageUrl: 'assets/images/songs/yellow.png',
    lyrics: '''[C] Look at the stars, [G] look how they shine for you
[F] And everything you do, [Am] yeah, they were all yellow
[C] I came along, [G] I wrote a song for you
[F] And all the things you do, [Am] and it was called Yellow''',
  ),
];
