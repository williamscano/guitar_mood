import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:guitar_mood/models/song.dart';

class FavoritesManager extends ChangeNotifier {
  // ========================================================
  // ESTADO EN MEMORIA (lo que leen las pantallas)
  // ========================================================
  final List<Song> _favoriteSongs = [];
  List<Song> get favoriteSongs => List.unmodifiable(_favoriteSongs);

  final Map<String, int> _progressMap = {};
  Map<String, int> get progressMap => Map.unmodifiable(_progressMap);

  // ========================================================
  // FIRESTORE + AUTH
  // ========================================================
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _sub;
  String? _currentUid;

  // ========================================================
  // BIND AL USUARIO ACTUAL
  // Llamar al arrancar la app y cada vez que cambie el usuario
  // ========================================================
  void bindToCurrentUser() {
    final uid = _auth.currentUser?.uid;

    // Si ya está bindeado al mismo usuario, no hacemos nada
    if (uid == _currentUid) return;

    _sub?.cancel();
    _sub = null;
    _currentUid = uid;

    // Limpiamos el estado anterior (importante al cambiar de cuenta)
    _favoriteSongs.clear();
    _progressMap.clear();
    notifyListeners();

    // Sin usuario logueado → no hay favoritos que cargar
    if (uid == null) return;

    // Escuchamos en tiempo real la subcolección del usuario
    _sub = _db
        .collection('users')
        .doc(uid)
        .collection('favorites')
        .snapshots()
        .listen((snapshot) {
          _favoriteSongs.clear();
          _progressMap.clear();

          for (final doc in snapshot.docs) {
            final data = doc.data();
            final song = Song(
              id: doc.id,
              title: data['title'] ?? '',
              artist: data['artist'] ?? '',
              chords: List<String>.from(data['chords'] ?? []),
              mood: Mood.values.firstWhere(
                (m) => m.name == data['mood'],
                orElse: () => Mood.amor,
              ),
              imageUrl: data['imageUrl'] ?? '',
              lyrics: data['lyrics'] ?? '',
              level: data['level'] ?? 'Principiante',
              progressPercentage: (data['progress'] as num?)?.toInt() ?? 0,
            );

            _favoriteSongs.add(song);
            _progressMap[doc.id] = song.progressPercentage;
          }

          notifyListeners();
        });
  }

  /// Limpieza manual (opcional, al hacer logout)
  void unbind() {
    _sub?.cancel();
    _sub = null;
    _currentUid = null;
    _favoriteSongs.clear();
    _progressMap.clear();
    notifyListeners();
  }

  // ========================================================
  // API PÚBLICA
  // ========================================================

  bool isFavorite(Song song) {
    return _favoriteSongs.any((s) => s.id == song.id);
  }

  int getProgress(Song song) {
    return _progressMap[song.id] ?? 0;
  }

  // ========================================================
  // Colección del usuario actual
  // ========================================================
  CollectionReference<Map<String, dynamic>>? get _userFavs {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return null;
    return _db.collection('users').doc(uid).collection('favorites');
  }

  // ========================================================
  // AÑADIR / QUITAR FAVORITO
  // ========================================================
  Future<void> toggleFavorite(Song song) async {
    final favs = _userFavs;
    if (favs == null) {
      debugPrint('⚠️ No hay usuario logueado, no se puede guardar favorito');
      return;
    }
    if (song.id.isEmpty) {
      debugPrint('⚠️ Song sin id, no se puede guardar en Firestore');
      return;
    }

    final ref = favs.doc(song.id);
    final exists = _favoriteSongs.any((s) => s.id == song.id);

    if (exists) {
      await ref.delete();
    } else {
      await ref.set({
        'title': song.title,
        'artist': song.artist,
        'chords': song.chords,
        'mood': song.mood.name,
        'imageUrl': song.imageUrl,
        'lyrics': song.lyrics,
        'level': song.level,
        'progress': 0,
        'savedAt': FieldValue.serverTimestamp(),
      });
    }
    // No hace falta notifyListeners: el stream lo hará solo.
  }

  // ========================================================
  // ACTUALIZAR PROGRESO
  // Usa set(merge: true) para que funcione aunque la canción
  // no sea favorita todavía: crea el progreso y lo añade a favorios (de momento la lógica así)
  // ========================================================
  Future<void> updateProgress(Song song, int newProgress) async {
    final favs = _userFavs;
    if (favs == null) {
      debugPrint('⚠️ No hay usuario logueado, no se puede guardar progreso');
      return;
    }
    if (song.id.isEmpty) {
      debugPrint('⚠️ Song sin id, no se puede guardar progreso');
      return;
    }

    final clamped = newProgress.clamp(0, 100);
    final ref = favs.doc(song.id);

    await ref.set({
      'title': song.title,
      'artist': song.artist,
      'chords': song.chords,
      'mood': song.mood.name,
      'imageUrl': song.imageUrl,
      'lyrics': song.lyrics,
      'level': song.level,
      'progress': clamped,
      'savedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    // También actualizamos el objeto en memoria por si acaso
    song.progressPercentage = clamped;
  }
}

// Instancia global (igual como la tenía antes)
final FavoritesManager favoritesManager = FavoritesManager();
