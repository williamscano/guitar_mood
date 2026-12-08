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
    lyrics: '''[Em] Bésame,[Am]bésame mucho,
[B7] como si fuera esta noche
la última[Em]vez.
[Em] Bésame,[Am]bésame mucho,
[B7] que tengo miedo a perderte,
perderte[Em]después.

[Em] Quiero tenerte muy [Am] cerca,
[B7] mirarme en tus ojos,
verte junto a [Em] mí.
[Em] Piensa que tal vez [Am] mañana,
[B7] yo ya estaré lejos,
muy lejos de [Em] aquí.

[Em] Bésame, [Am] bésame mucho,
[B7] como si fuera esta noche
la última [Em] vez.
[Em] Bésame, [Am] bésame mucho,
[B7] que tengo miedo a perderte,
perderte [Em] después.''',
  ),
  Song(
    title: 'Perfect',
    artist: 'Ed Sheeran',
    chords: ['G', 'Em', 'C', 'D'],
    mood: Mood.amor,
    imageUrl: 'assets/images/songs/perfect.png',
    lyrics: '''[G] I found a love for[Em]me
[C]Darling,
just dive right in and follow my[D]lead
[G]Well, I found a girl, beautiful and[Em]sweet
[C]I never knew you were
the someone waiting for[D]me
[G]Cause we were just kids
when we fell in[Em]love
[C]Not knowing what it was,
I will not give you[G]up this[D]time
[G]Darling, just kiss me slow,
your heart is all I[Em]own
[C]And in your eyes you're holding[D]mine
[Em]Baby,[C]I'm dancing in the[G]dark,
with you between my[D]arms
[Em]Barefoot on the[C]grass,
listening to our[G]favourite[D]song
[Em]When you said you looked a[C]mess,
I whispered underneath my[G]breath
[D]But you heard it,[Em]darling you look
[C]perfect[G]tonight''',
  ),
  Song(
    title: 'Tarde o Temprano',
    artist: 'Camilo Sesto',
    chords: ['D', 'Em', 'A7', 'G', 'B7'],
    mood: Mood.amor,
    imageUrl: 'assets/images/songs/tarde.png',
    lyrics: '''[D] Quien no busca un amor
[D7] cuando se enfrenta a la[G]soledad.
[B7] Quien no sueña despierto
[A7] y cierra sus ojos a la[D]realidad.
[D] Quien es del todo feliz
[D7] y no pasó alguna noche sin[G]dormir,
[Em] por algún amor, o alguna [A]ilusión.
[D] Tarde o temprano algún sueño se [Em] cumple
[A7] y pasan los días sin que el cielo se[D]nuble.
[D] Tarde o temprano hay [B7] alguna razón [Em] , 
[G] para abrir el [A7] corazón [D] . ''',
  ),
  Song(
    title: 'Ojos Noche',
    artist: 'Elsa y Elmar',
    chords: ['G', 'Em', 'C', 'D'],
    mood: Mood.amor,
    imageUrl: 'assets/images/songs/ojos.png',
    lyrics: '''[G] Él siempre me recogía
[Em] con su mirada de amante
[C] y me llevaba a lugares que yo no conocía
[G] cuando me recogía.
[G] Hablábamos de la vida
[Em] y de sus planes cambiantes
[C] hablábamos del presente, de ayudar a la gente
[G] de los tiempos de antes.
[C] Pero no lo vol-, no lo, lo volví a [G] ver
[C] Luego no lo vol-, no lo, lo volví a [D] ver.
[G] Si yo decía la verdad, entonces
[Em] sería obvio que él también lo hacía
[C] Él me miraba con sus ojos noche
[D] y yo le creía lo que me [G] decía.''',
  ),
  Song(
    title: 'Te quiero',
    artist: 'Hombres G',
    chords: ['D', 'Bm', 'G', 'A'],
    mood: Mood.amor,
    imageUrl: 'assets/images/songs/tequiero.png',
    lyrics: '''[D] No, ya no me [Bm] llores
[G] no me vayas a hacer llorar a [A] mi
[D] dame, dame tu [Bm] mano
[G] inténtalo mi niña, quiero verte [A] reír.
[Bm] Abrázame [D] fuerte
[Bm] ven corriendo a [D] mi
[G] te quiero, te quiero, te quiero
[A] y no hago otra cosa que pensar [D] en [Bm] ti. 
[G] te quiero, te quiero, te [A] quiero.''',
  ),
  Song(
    title: 'Can\'t Help Falling in Love',
    artist: 'Elvis Presley',
    chords: ['C', 'Em', 'Am', 'F', 'G'],
    mood: Mood.amor,
    imageUrl: 'assets/images/songs/falling.png',
    lyrics: '''[C] Wise men [Em] say only [Am] fools rush [F] in
[C] But [G] I can't [F] help [G] falling in [C] love with [G] you
[C] Shall I [Em] stay? Would it [Am] be a [F] sin
[C] If [G] I can't [F] help [G] falling in [C] love with [F] you.
[Em] Like a river [Am] flows
[Em] surely to the [Am] sea
[Em] Darling, so it [Am] goes
[Em] Some things are meant to [F] be.
[C] Take my [Em] hand, take my [Am] whole life [F] too
[C] For [G] I can't [F] help [G] falling in [C] love with [F] you.''',
  ),
  Song(
    title: 'Mariposa Traicionera',
    artist: 'Maná',
    chords: ['Em', 'D', 'C', 'G', 'B7'],
    mood: Mood.amor,
    imageUrl: 'assets/images/songs/mariposa.png',
    lyrics: '''[Em] Eres como una mariposa, [D] vuelas y te posas
[C] vas de boca en boca
[G] fácil y ligera de quien te provoca.
[Em] Yo soy ratón de tu [D]ratonera 
[C] trampa que no mata pero no libera
[G] vivo muriendo prisionero.
[C] Mariposa [D] traicionera[G],
[Em] todo se lo lleva el viento
[C] mariposa [D] no  [B7]regreso.
[E] Ay, mariposa de amor, mi mariposa de amor,
[B] ya no regreso contigo
[F#m] ay, mariposa de amor, mi mariposa de amor,
[B7] nunca jamás junto a [E] ti.''',
  ),

  // ==========================================
  // 💔 DESAMOR (Melancolía y Adiós)
  // ==========================================
  Song(
    title: 'La Incondicional',
    artist: 'Luis Miguel',
    chords: ['E', 'B', 'Fm', 'Cm', 'A'],
    mood: Mood.desamor,
    imageUrl: 'assets/images/songs/incondicional.png',
    lyrics: '''[E] Tú, la misma [B] siempre tú
[Fm] Amistad, ternura [Cm] que sé yo
[A] Tú, mi sombra [E] has sido tú
[Fm] La historia de un [B] amor que no fue nada
[E] Tú, mi eternamente [B] tú
[Fm] Un hotel, tu cuerpo [Cm] y un adiós
[A] Tú, mi oculta [E] amiga tú
[Fm] Un golpe de pasión, [B] amor de madrugada
[Cm] No existe un lazo [B] entre tú y yo
[A] Nada de amores, [B] nada de nada
[E] Tú, la misma de [B] ayer
[A] La incondicional, la que no [B] espera nada
[E] Tú, la misma de [B] ayer
[A] La que no supe amar, [B] no sé por qué.''',
  ),
  Song(
    title: 'Tears in Heaven',
    artist: 'Eric Clapton',
    chords: ['A', 'E7', 'Fm', 'D', 'G'],
    mood: Mood.desamor,
    imageUrl: 'assets/images/songs/tears.png',
    lyrics: '''[A] Would you know my [E7] name
[Fm] If I saw you in [D] heaven?
[A] Would it be the [E7] same
[Fm] If I saw you in [D] heaven?
[Fm] I must be [E7] strong
[D] And carry [A] on
[Fm] 'Cause I know I don't [D] belong
[A] Here in [E7] heaven.
[A] Would you hold my [E7] hand
[Fm] If I saw you in [D] heaven?
[A] Would you help me [E7] stand
[Fm] If I saw you in [D] heaven?
[Fm] I'll find my [E7] way
[D] Through night and [A] day
[Fm] 'Cause I know I just can't [D] stay
[A] Here in [E7] heaven.''',
  ),
  Song(
    title: 'Someone Like You',
    artist: 'Adele',
    chords: ['A', 'E', 'Fm', 'D'],
    mood: Mood.desamor,
    imageUrl: 'assets/images/songs/someone.png',
    lyrics: '''[A] I heard that you're [E] settled down
[Fm] That you found a girl and you're [D] married now
[A] I heard that your [E] dreams came true
[Fm] Guess she gave you things I [D] didn't give to you
[A] Old friend, why are you [E] so shy?
[Fm] Ain't like you to hold back [D] or hide from the light
[E] I hate to turn up out of the blue, uninvited
[Fm] But I couldn't stay away, I couldn't fight it
[D] I'd hoped you'd see my face and that you'd be reminded
[E] That for me, it isn't over
[A] Never mind, I'll find [E] someone like you
[Fm] I wish nothing but the [D] best for you, too
[A] Don't forget me, I [E] beg, I remember you [Fm] said
[D] Sometimes it lasts in love, but sometimes it hurts [A] instead
[E] Sometimes it lasts in love, but sometimes it [Fm] hurts [D] instead.''',
  ),

  Song(
    title: 'Creep',
    artist: 'Radiohead',
    chords: ['G', 'B', 'C', 'Cm'],
    mood: Mood.desamor,
    imageUrl: 'assets/images/songs/creep.png',
    lyrics: '''[G] When you were here before
[B] Couldn't look you in the eye
[C] You're just like an angel
[Cm] Your skin makes me cry
[G] You float like a feather
[B] In a beautiful world
[C] I wish I was special
[Cm] You're so fucking special
[G] But I'm a creep
[B] I'm a weirdo
[C] What the hell am I doing here?
[Cm] I don't belong here
[G] I don't care if it hurts
[B] I wanna have control
[C] I want a perfect body
[Cm] I want a perfect soul
[G] I want you to notice
[B] When I'm not around
[C] You're so fucking special
[Cm] I wish I was special
[G] But I'm a creep
[B] I'm a weirdo
[C] What the hell am I doing here?
[Cm] I don't belong here.''',
  ),
  Song(
    title: 'Fix You',
    artist: 'Coldplay',
    chords: ['C', 'Em', 'Am', 'G'],
    mood: Mood.desamor,
    imageUrl: 'assets/images/songs/fixyou.png',
    lyrics: '''[C] When you try your best but you [Em] don't succeed
[Am] When you get what you want but [G] not what you need
[C] When you feel so tired but you [Em] can't sleep
[Am] Stuck in [G] reverse
[C] When the tears come streaming [Em] down your face
[Am] When you lose something you can't [G] replace
[C] When you love someone but it [Em] goes to waste
[Am] Could it be [G] worse?
[F] Lights will guide you [C] home
[G] And ignite your [Am] bones
[F] And I will try to [C] fix [G] you
[C] And high up above or [Em] down below
[Am] When you're too in love to [G] let it go
[C] But if you never try then you'll [Em] never know
[Am] Just what you're [G] worth
[F] Lights will guide you [C] home
[G] And ignite your [Am] bones
[F] And I will try to [C] fix [G] you.''',
  ),
  Song(
    title: 'El Triste',
    artist: 'José José',
    chords: ['Am', 'Dm', 'G', 'C', 'E7'],
    mood: Mood.desamor,
    imageUrl: 'assets/images/songs/triste.png',
    lyrics: '''[Am] Qué triste fue decirnos [Dm] adiós
[G] Cuando nos adorábamos [C] más
[Am] Hasta la golondrina [Dm] emigró
[E7] Presagiando el [Am] final
[Am] Qué triste luce todo [Dm] sin ti
[G] Los mares de las playas se [C] van
[Am] Se tiñen los colores de [Dm] gris
[E7] Hoy todo es [Am] soledad
[Dm] Hoy quiero saborear mi [Am] dolor
[E7] No pido compasión ni [Am] piedad
[Dm] La historia de este amor se [Am] escribió
[E7] Para la eterni-[Am]dad
[Am] Qué triste todos dicen que [Dm] soy
[G] Que siempre estoy hablando de [C] ti
[Am] No saben que pensando en tu [Dm] amor, en tu amor
[E7] He podido ayudarme a [Am] vivir.''',
  ),
  Song(
    title: 'Hurt',
    artist: 'Johnny Cash',
    chords: ['Am', 'C', 'D', 'G'],
    mood: Mood.desamor,
    imageUrl: 'assets/images/songs/hurt.png',
    lyrics: '''[Am] I hurt myself today
[C] To see if I still [D] feel
[Am] I focus on the pain
[C] The only thing that's [D] real
[Am] The needle tears a hole
[C] The old familiar [D] sting
[Am] Try to kill it all away
[C] But I remember [D] everything
[G] What have I become?
[Am] My sweetest friend
[G] Everyone I know
[Am] Goes away in the end
[G] And you could have it all
[Am] My empire of dirt
[G] I will let you down
[Am] I will make you hurt.''',
  ),

  // ==========================================
  // 🔥 PASIÓN (Fuerza, Rock y Ritmo)
  // ==========================================
  Song(
    title: 'Rayando el Sol',
    artist: 'Maná',
    chords: ['G', 'D', 'Em', 'C', 'Bm'],
    mood: Mood.pasion,
    imageUrl: 'assets/images/songs/rayando.png',
    lyrics: '''[G] Rayando el sol, [C] rayando por ti
[D] esta pena me duele, [C] me quema sin tu amor
[Bm] No me has llamado, [C] estoy desesperado
[Bm] son muchas lunas, [C] las que te he llorado
[G] Rayando el sol, [D] oe oh
[Em] desesperación, [C] oe oh
[G] es más fácil llegar al sol, [Bm] que a tu corazón
[C] Que a tu corazón. [D]
[G] Me muero por ti, [D] oe oh
[Em] viviendo sin ti, [C] oe oh
[G] y no aguanto, me duele tanto, [Bm] estar así
[C] Rayando el [D] sol. ''',
  ),
  Song(
    title: 'De Música Ligera',
    artist: 'Soda Stereo',
    chords: ['Bm', 'G', 'D', 'A'],
    mood: Mood.pasion,
    imageUrl: 'assets/images/songs/musicaligera.png',
    lyrics: '''[Bm] Ella durmió [G] al calor de las [D] masas [A],
[Bm] Y yo desperté [G] queriendo [D]soñarla[A],
[Bm] Algún tiempo atrás [G] pensé en [D]escribirle[A],
[Bm] Que nunca sorteé [G] las trampas del [D]amor[A],
[Bm] De aquel amor [G] de música [D]ligera [A],
[Bm] Nada nos libra [G] nada más [D]queda [A],
[Bm] De aquel amor [G] de música [D]ligera [A],
[Bm] Nada nos libra [G] nada más [D]queda [A],
[Bm] No le enviaré [G] cenizas de [D] rosas [A],
[Bm] Ni pienso evitar [G] un roce [D]secreto [A].''',
  ),
  Song(
    title: 'La Bamba',
    artist: 'Ritchie Valens',
    chords: ['C', 'F', 'G'],
    mood: Mood.pasion,
    imageUrl: 'assets/images/songs/bamba.png',
    lyrics: '''[C] Para bailar la [F] Bamba [G],
[C] Para bailar la [F] Bamba se [G] necesita
[C] una poca de [F] gracia [G]
[C] una poca de [F] gracia pa' [G] mí, pa' ti
[C] ay arriba y a[F]rriba [G]
[C] ay arriba y a[F]rriba por [G] ti seré
[C] por ti seré, [F] por ti [G]seré
[C] Bamba, [F] bamba [G],
[C] Bamba, [F] bamba [G],
[C] Bamba, [F] bamba [G],
[C] Bamba, [F] bamba [G],
[C] Bamba, [F] bamba [G].''',
  ),
  Song(
    title: 'Wonderwall',
    artist: 'Oasis',
    chords: ['Em', 'G', 'D', 'A', 'C'],
    mood: Mood.pasion,
    imageUrl: 'assets/images/songs/wonderwall.png',
    lyrics: '''[Em] Today is gonna be the day
[G] That they're gonna throw it back to you
[D] By now you should've somehow
[A] Realized what you gotta do
[Em] I don't believe that anybody
[G] Feels the way I do about you [D] now [A],
[Em] Backbeat, the word was on the street
[G] That the fire in your heart is out
[D] I'm sure you've heard it all before
[A] But you never really had a doubt
[Em] I don't believe that anybody
[G] Feels the way I do about you [D] now [A],
[C] And all the roads we have to walk are [D] winding
[Em] And all the lights that lead us there are [C] blinding
[C] There are many things that I would
[D] Like to say to you but I [Em] don't know how
[C] Because maybe, [Em] you're gonna be the one that [G] saves me
[D] And after all, [A] you're my [Em] wonderwall''',
  ),
  Song(
    title: 'Livin\' on a Prayer',
    artist: 'Bon Jovi',
    chords: ['Em', 'C', 'D', 'G'],
    mood: Mood.pasion,
    imageUrl: 'assets/images/songs/prayer.png',
    lyrics: '''[Em] Once upon a time not so long ago
[Em] Tommy used to work on the docks
[C] The union's been on strike, [D] he's down on his luck
[Em] It's tough, so tough
[Em] Gina works the diner all day
[C] Workin' for her man, [D] she brings home her pay
[Em] For love, for love
[C] She says, we've gotta [D] hold on to what we've [Em] got
[C] It doesn't make a [D] difference if we make it or [Em] not
[C] We've got each other and [D] that's a lot for [Em] love
[C] We'll give it a [D] shot
[Em] Whoah, we're [C] half way there [D]
[G] Whooah, [C] livin' on a [D] prayer
[Em] Take my hand, [C] we'll make it I [D] swear
[G] Ohh ohh, [C] livin' on a [D] prayer''',
  ),
  Song(
    title: 'La Camisa Negra',
    artist: 'Juanes',
    chords: ['Em', 'B7', 'Am', 'E'],
    mood: Mood.pasion,
    imageUrl: 'assets/images/songs/camisa.png',
    lyrics: '''[Em] Tengo la camisa negra
[Em] hoy mi amor está de luto
[Am] hoy tengo en el alma una pena
[B7] y es por culpa de tu em[Em]brujo
[Em] Hoy sé que tú ya no me quieres
[Em] y eso es lo que más me hiere
[Am] que tengo la camisa negra
[B7] y una pena que me [Em] duele
[E] Por beber del veneno
[F#m] malévolo de tu a[G#m]mor
[A] yo quedé [E]moribundo
[F#m] y lleno de do[G#m]lor
[A] Respiré de ese humo [E]amargo de tu adiós
[F#m] y desde que tú te fuiste [G#m] yo solo
[Em] Tengo, tengo la camisa negra
[Em] Porque negra tengo el alma
[Am] Yo por ti perdí la calma
[B7] Y casi pierdo hasta mi [Em] cama''',
  ),
  Song(
    title: 'Smells Like Teen Spirit',
    artist: 'Nirvana',
    chords: ['Em', 'C', 'G', 'D'],
    mood: Mood.pasion,
    imageUrl: 'assets/images/songs/teenspirit.png',
    lyrics: '''[Em] Load up on guns, [C] bring your friends
[Em] It's fun to lose and [G] to pretend
[Em] She's over-bored and [C] self-assured
[Em] Oh no, I know a [G] dirty word
[C] Hello, hello, hello, [Em] how low
[G] Hello, hello, hello, [Em] how low
[C] Hello, hello, hello, [Em] how low
[C] Hello, hello, hello
[Em] With the lights out, it's [C] less dangerous
[Em] Here we are now, [G] entertain us
[Em] I feel stupid and [C] contagious
[Em] Here we are now, [G] entertain us
[Em] A mulatto, an [C] Albino
[Em] A mosquito, my [G] libido, yeah''',
  ),

  // ==========================================
  // 🧘 CALMA (Paz, Folk y Acústico)
  // ==========================================
  Song(
    title: 'El Sitio de Mi Recreo',
    artist: 'Antonio Vega',
    chords: ['G', 'Em', 'C', 'Am', 'D'],
    mood: Mood.calma,
    imageUrl: 'assets/images/songs/sitiorecreo.png',
    lyrics: '''[G] Donde nos llevó la imaginación,
[Em] donde con los ojos cerrados,
[C] se divisan infinitos [Am] campos[D]. 
[G] Donde se creó la primera luz,
[Em] junto a la semilla del cielo azul,
[C] volveré a ese lugar [Am] donde nací[D]. 
[C] De sol, espiga y [G] deseo,
[Am] son sus manos en mi [D] pelo,
[C] de nieve, huracán y [G] abismos,
[Am] el sitio de mi [D] recreo.
[G] Viento que en su murmullo parece hablar,
[Em] mueve el mundo con gracia, lo ves bailar,
[C] y con él el escenario [Am] de mi hogar [D].
[C] De sol, espiga y [G] deseo,
[Am] son sus manos en mi [D] pelo,
[C] de nieve, huracán y [G] abismos,
[Am] el sitio de mi [D] recreo.''',
  ),
  Song(
    title: 'La Flaca',
    artist: 'Jarabe de Palo',
    chords: ['Am', 'G', 'F', 'E7'],
    mood: Mood.calma,
    imageUrl: 'assets/images/songs/laflaca.png',
    lyrics: '''[Am] En la playa, [G] bajo el sol
[F] una flor de [E7] mar
[Am] y en tus ojos, [G] la marea
[F] de un amor [E7] sin final
[Am] La flaca, [G] la flaca
[F] se baila [E7] así
[Am] La flaca, [G] la flaca
[F] se baila [E7] así
[Am] Y si me dices [G] que no
[F] yo te digo [E7] que sí
[Am] La flaca, [G] la flaca
[F] se baila [E7] así''',
  ),
  Song(
    title: 'Mediterráneo',
    artist: 'Joan Manuel Serrat',
    chords: ['Am', 'G', 'F', 'E7'],
    mood: Mood.calma,
    imageUrl: 'assets/images/songs/mediterraneo.png',
    lyrics: '''[Am] Quizás porque mi niñez
[G] jugando entre las olas
[F] y el mar, [E7] aprendí
[Am] que la vida es un [G] sueño
[F] y el mar [E7] es su [Am] voz
[Am] Mediterráneo, [G] mediterráneo
[F] un mar de [E7] olivos
[Am] Mediterráneo, [G] mediterráneo
[F] un mar de [E7] amor
[Am] Que la tierra [G] no te falte
[F] y el cielo [E7] no te sobre
[Am] Mediterráneo, [G] mediterráneo
[F] mi [E7] corazón''',
  ),

  Song(
    title: 'Eres',
    artist: 'Café Tacvba',
    chords: ['C', 'G', 'Am', 'F'],
    mood: Mood.calma,
    imageUrl: 'assets/images/songs/eres.png',
    lyrics: '''[C] Eres, [G] eres lo que [Am] más quiero
[F] eres, [C] eres mi [G] sol
[C] Eres, [G] eres lo que [Am] más quiero
[F] eres, [C] eres mi [G] amor
[C] Y no me [G] importa
[Am] lo que diga la [F] gente
[C] porque yo te [G] quiero
[Am] y tú me quieres a [F] mí
[C] Eres, [G] eres lo que [Am] más quiero
[F] eres, [C] eres mi [G] sol''',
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
[Am] ni de [F] guerras ni de balas
[C] Sofía, [G] sueña con un mundo mejor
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
[F] And all the things you do, [Am] and it was called yellow
[C] So then I took my [G] turn
[F] Oh, what a thing to've [Am] done
[C] And it was all [G] yellow
[F] Your skin, oh yeah, your [Am] skin and bones
[F] Turn into something [Am] beautiful
[F] And you know, [Am] you know I love you so
[F] You know I love you [G] so''',
  ),
];
