# GuitarMood 🎸

**GuitarMood** es una aplicación móvil diseñada para guitarristas principiantes. La app soluciona el bloqueo de no saber qué tocar permitiendo al usuario elegir su estado de ánimo (Amor, Desamor, Pasión o Calma) y recomendándole canciones que utilizan exclusivamente acordes sencillos y abiertos. Además, muestra la letra con los acordes intercalados y guarda las canciones favoritas para practicar más tarde. Incluye un sistema de seguimiento de progreso, modo offline, notificaciones push y un reproductor de pistas de acompañamiento(Modo Premium).

---

## 🚀 Estado del Proyecto

El proyecto se encuentra en fase MVP (Producto Mínimo Viable) finalizada. Todas las funcionalidades core han sido implementadas, probadas y migradas a la nube.

### ✅ Funcionalidades Implementadas (Completadas)

Autenticación de Usuarios: Login y registro con Firebase Auth (email/contraseña). Incluye Modo Invitado (solo lectura del catálogo).

Base de Datos en Tiempo Real: Catálogo de canciones migrado de datos estáticos a Cloud Firestore. Los cambios en la base de datos se reflejan instantáneamente en la app (StreamBuilder).

Sistema de Favoritos y Progreso (Multi-usuario): Sincronización en la nube. Cada usuario tiene su propia subcolección en Firestore (users/{uid}/favorites) con sus canciones guardadas y su porcentaje de práctica (0-100%).

Detalle de la Canción (La joya de la app):

Renderizado dinámico de la letra con acordes intercalados (usando RegExp y Wrap).

Gráficos interactivos de acordes en un BottomSheet.

Audio: Reproducción de notas individuales de acordes (audioplayers).

Pista de Acompañamiento: Reproductor de audio integrado con barra de progreso y control de Play/Pause (con aviso de "Premium").

Generación de PDF: Exportación de la letra y acordes a un archivo PDF descargable mediante el paquete pdf.

Notificaciones Push: Integración de Firebase Cloud Messaging (FCM) para enviar notificaciones cuando se añade una nueva canción. Incluye manejo de Deep Linking (al tocar la notificación, la app navega directamente a la canción correspondiente).

Diseño y UX/UI:

Design System centralizado en AppStyles (tema oscuro, colores personalizados).

Tipografías de Google Fonts (Manrope y JetBrains Mono)

Splash Screen nativo generado con flutter_native_splash.

Icono de app personalizado.

---

## 🛠️ Stack Tecnológico

Framework: Flutter (Dart)

Backend as a Service (BaaS): Firebase

Firebase Auth: Gestión de identidad.

Cloud Firestore: Base de datos NoSQL en tiempo real.

Cloud Messaging (FCM): Notificaciones Push.

Gestión de Audio: audioplayers

Generación de Documentos: pdf y printing

Utilidades: share_plus (compartir), url_launcher (enlaces externos), google_fonts.

Arquitectura: Separación de responsabilidades (models, services, screens, widgets, styles).

---

## 📂 Estructura de Carpetas

El proyecto sigue una estructura limpia para facilitar su escalabilidad:

```text
lib/
 ├── data/       # Diccionario de acordes, managers locales
 ├── models/     # Clases de datos (Song, Mood)
 ├── screens/    # Pantallas (Auth, Main, MoodSelection, SongList, SongDetail, Profile)
 ├── services/   # Lógica de negocio (AuthService, SongService, PdfService)
 ├── styles/     # Guía de estilo centralizada (AppStyles)
 └── widgets/    # Componentes reutilizables (MoodCard, SongCard, AppHeader)
assets/
 ├── fonts/      # Tipografías (Manrope, JetBrains Mono)
 ├── images/     # Imágenes de acordes, logo y UI
 └── audio/      # Archivos de sonido de acordes y pistas guía



⚙️ Configuración del Entorno (Para desarrolladores)
Si clonas este repositorio, necesitarás:

Tener Flutter instalado.

Configurar un proyecto en Firebase (Firestore, Auth y Messaging).

Ejecutar flutter pub get.

Añadir tu propio archivo google-services.json en android/app/.

Ejecutar flutter run.



💡 Reflexión Personal y Aprendizajes
Este proyecto ha sido un gran reto de evolución. Empecé con un diseño en Stitch AI muy ambicioso y, poco a poco, lo he transformado en una aplicación funcional y conectada a la nube.

Los mayores desafíos:

El renderizado de la letra con acordes: Fue un quebradero de cabeza. Al principio intenté usar WidgetSpan y RichText, pero el texto se desalineaba. La solución llegó usando un Wrap con Columns y expresiones regulares (RegExp). Aprendí muchísimo sobre cómo funciona el árbol de widgets de Flutter.

La migración a Cloud Firestore: Pasar de datos estáticos (mock) a una base de datos en tiempo real requirió repensar toda la arquitectura. Implementar las reglas de seguridad, gestionar los streams y asegurar que los favoritos de un usuario no se mezclaran con los de otro fue todo un máster en gestión de estado asíncrono.

Notificaciones Push: Configurar FCM y entender cómo funcionan los tres estados de la app (abierta, en segundo plano y cerrada) para que al tocar la notificación se abriera la canción correcta fue un reto de arquitectura de navegación.

Lo que más orgulloso me hace sentir:
Ver cómo la pantalla de detalle cobraba vida: la interactividad de los acordes, el audio, la generación de PDF y el reproductor de pista de acompañamiento(A futuro a implementar con Firestore Storage). También la sensación de tener una app real con usuarios, seguridad y notificaciones. Es un proyecto que ha pasado de ser una maqueta estática a una aplicación robusta.



🚀 Roadmap / Trabajo Futuro (Próximos Pasos)
El proyecto tiene una arquitectura sólida preparada para escalar. Las siguientes mejoras están identificadas como la evolución natural de la aplicación:

Almacenamiento de Pistas de Acompañamiento en la Nube (Firebase Storage): Actualmente, el reproductor de pista de acompañamiento utiliza un archivo de audio genérico empaquetado en los assets de la app para la demostración. La arquitectura está preparada para que, en un entorno de producción, cada canción descargue su propia pista de acompañamiento desde Firebase Storage a través de una URL dinámica guardada en Firestore.

Pasarela de Pago (Premium): El reproductor incluye un aviso de "Pásate a Premium". El siguiente paso sería integrar una pasarela de pago (como Stripe ) para gestionar suscripciones y desbloquear la funcionalidad.

Estadísticas Reales: Implementar un registro de timestamps (fechas y horas de práctica) para calcular las rachas y horas totales de forma real, en lugar de las estimaciones actuales.
```
