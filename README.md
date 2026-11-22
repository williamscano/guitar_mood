# GuitarMood 🎸

**GuitarMood** es una aplicación móvil diseñada para guitarristas principiantes. La app soluciona el bloqueo de no saber qué tocar permitiendo al usuario elegir su estado de ánimo (Amor, Desamor, Pasión o Calma) y recomendándole canciones que utilizan exclusivamente acordes sencillos y abiertos. Además, muestra la letra con los acordes intercalados y guarda las canciones favoritas para practicar más tarde.

---

## 🚀 Estado del Proyecto

Actualmente, el proyecto se encuentra en fase de desarrollo (MVP). A continuación, se detalla el progreso:

### ✅ Funcionalidades Implementadas (Completadas)
*   **Navegación Principal:** Estructura de `BottomNavigationBar` con las pestañas de Ánimos, Explorar, Favoritos y Perfil.
*   **Pantalla de Ánimos:** Selección de estado emocional mediante tarjetas interactivas.
*   **Listado de Canciones:** Filtrado de canciones por emoción seleccionada, mostrando título, artista y los chips de los acordes.
*   **Detalle de la Canción (La joya de la app):** 
    *   Visualización de la letra de la canción con los acordes intercalados y pintados en color amarillo justo encima de las palabras (usando expresiones regulares y `Wrap`). 
    *   Gráfico interactivo de los acordes: Al pulsar un acorde (desde la letra o desde los chips superiores), se abre un `BottomSheet` con el diagrama de la guitarra.
    *   **Audio:** Implementación del paquete `audioplayers`. Al pulsar sobre el gráfico del acorde, suena la nota correspondiente para que el usuario aprenda de oído.
*   **Estilos y Diseño:** Implementación de un Design System centralizado en `AppStyles` (colores, tipografías y espaciados) con un tema oscuro.

### 🚧 Funcionalidades en Desarrollo (Próximos pasos)
*   **Sistema de Favoritos:** Poder guardar canciones con el icono del corazón y verlas en una pantalla dedicada.
*   **Pantalla de Perfil:** Mostrar estadísticas (canciones aprendidas, horas de práctica, racha) y ajustes.
*   **Buscador:** Filtro de canciones en tiempo real por nombre o artista.
*   **Persistencia de Datos:** Migración de los datos estáticos (`mock_songs.dart`) a una base de datos real (Firebase o SQLite).

---

## 🛠️ Stack Tecnológico

*   **Framework:** Flutter (Dart)
*   **Gestión de Audio:** `audioplayers`
*   **Arquitectura:** Separación de responsabilidades (screens, widgets, models, data, styles).
*   **Assets:** Imágenes locales (diagramas de acordes) y archivos de audio (.mp3).

---

## 📂 Estructura de Carpetas

El proyecto sigue una estructura limpia para facilitar su escalabilidad:

```text
lib/
 ├── data/       # Datos estáticos (canciones, diccionario de acordes)
 ├── models/     # Clases de datos (Song, Mood)
 ├── screens/    # Pantallas de la app (Main, MoodSelection, SongList, SongDetail)
 ├── styles/     # Guía de estilo centralizada (AppStyles)
 └── widgets/    # Componentes reutilizables (MoodCard, SongCard)
assets/
 ├── images/     # Imágenes de los acordes de guitarra
 └── audio/      # Archivos de sonido de los acordes (.mp3)



💡 Reflexión Personal
Este proyecto ha sido un gran reto. Empecé con un diseño en Stitch AI muy ambicioso y, poco a poco, lo he ido transformando en código funcional.

Lo que más me ha costado:

El renderizado de la letra con acordes: Fue un verdadero quebradero de cabeza. Al principio intenté usar WidgetSpan y RichText, pero el texto se desalineaba y el fondo amarillo se expandía. La solución llegó usando un Wrap con Columns, agrupando el acorde y su palabra correspondiente. Aprendí muchísimo sobre expresiones regulares (RegExp) y cómo funciona el árbol de widgets.

El BottomSheet: Añadir el panel deslizante con las imágenes y luego el audio me obligó a entender bien el ciclo de vida de los widgets y cómo manejar los estados de los paquetes externos.

Lo que más me ha gustado:

Ver cómo la pantalla de detalle cobraba vida. Poder pulsar un acorde y que suene la guitarra es la funcionalidad que más orgulloso me hace sentir.

