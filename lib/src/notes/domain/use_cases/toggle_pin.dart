import 'package:note_craft/core/utils/typedefs.dart';
import 'package:note_craft/src/notes/domain/entities/note.dart';
import 'package:note_craft/src/notes/domain/repos/note_repo.dart';

class TogglePin {
  const TogglePin(this.repo);
  final NoteRepo repo;

  ResultFuture<Note> call({required String uid, required Note note}) {
    final updated = Note(
      id: note.id,
      title: note.title,
      content: note.content,
      createdAt: note.createdAt,
      updatedAt: DateTime.now(),
      isPinned: !note.isPinned,
    );
    return repo.updateNote(uid: uid, note: updated);
  }
}
