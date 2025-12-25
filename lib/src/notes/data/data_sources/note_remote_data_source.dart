import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:note_craft/core/utils/typedefs.dart';
import 'package:note_craft/src/notes/data/models/note_model.dart';

abstract class NoteRemoteDataSource {
  Future<NoteModel> addNote({required String uid, required NoteModel note});

  Stream<List<NoteModel>> getNotes({required String uid});

  Future<NoteModel> updateNote({required String uid, required NoteModel note});

  Future<void> deleteNote({required String uid, required String noteId});
}

class NoteRemoteDataSourceImpl implements NoteRemoteDataSource {
  NoteRemoteDataSourceImpl(this._firestore);
  final FirebaseFirestore _firestore;

  CollectionReference<Msd> _noteRef(String uid) {
    return _firestore.collection('users').doc(uid).collection('notes');
  }

  @override
  Future<NoteModel> addNote({
    required String uid,
    required NoteModel note,
  }) async {
    try {
      final docRef = _noteRef(uid).doc();
      final id = docRef.id;
      final toSave = note.copyWith(
        id: id,
        updatedAt: DateTime.now(),
        createdAt: DateTime.now(),
      );
      await docRef.set(toSave.toMap());
      return toSave;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Stream<List<NoteModel>> getNotes({required String uid}) {
    try {
      return _noteRef(uid)
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map(
            (snapshot) => snapshot.docs
                .map((doc) => NoteModel.fromMap(doc.data()))
                .toList(),
          );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<NoteModel> updateNote({
    required String uid,
    required NoteModel note,
  }) async {
    try {
      final docRef = _noteRef(uid).doc(note.id);
      final toUpdate = note.copyWith(updatedAt: DateTime.now());
      await docRef.update(toUpdate.toMap());
      return toUpdate;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> deleteNote({required String uid, required String noteId}) async {
    try {
      await _noteRef(uid).doc(noteId).delete();
    } catch (e) {
      rethrow;
    }
  }
}
