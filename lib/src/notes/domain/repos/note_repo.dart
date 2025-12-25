import 'package:note_craft/core/utils/typedefs.dart';
import 'package:note_craft/src/notes/domain/entities/note.dart';

abstract class NoteRepo {
  ResultFuture<Note> addNote({required String uid, required Note note});

  ResultStream<List<Note>> getNotes({required String uid});

  ResultFuture<Note> updateNote({required String uid, required Note note});

  ResultFuture<void> deleteNote({required String uid, required String noteId});
}
