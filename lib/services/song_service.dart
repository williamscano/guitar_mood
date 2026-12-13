import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:guitar_mood/models/song.dart';

class SongService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ========================================================
  // STREAM PRINCIPAL: canciones en tiempo real
  // ========================================================
  Stream<List<Song>> getSongsStream() {
    return _db.collection('songs').snapshots(includeMetadataChanges: true).map((
      snapshot,
    ) {
      return snapshot.docs.map((doc) {
        // Usamos el factory, que ya rellena id, level y progressPercentage
        return Song.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  // ========================================================
  // OPCIONAL: obtener una canción por ID (útil para deep links)
  // ========================================================
  Future<Song?> getSongById(String id) async {
    final doc = await _db.collection('songs').doc(id).get();
    if (!doc.exists) return null;
    return Song.fromMap(doc.data()!, doc.id);
  }

  // ========================================================
  // OPCIONAL: conteo de canciones (para el Profile)
  // ========================================================
  Stream<int> getSongCountStream() {
    return _db.collection('songs').snapshots().map((s) => s.docs.length);
  }

  // ========================================================
  // OPCIONAL: obtener una canción por título (para notificaciones)
  // ========================================================
  Future<Song?> getSongByTitle(String title) async {
    final snapshot = await _db
        .collection('songs')
        .where('title', isEqualTo: title)
        .limit(1)
        .get();

    if (snapshot.docs.isNotEmpty) {
      return Song.fromMap(snapshot.docs.first.data(), snapshot.docs.first.id);
    }
    return null;
  }
}
