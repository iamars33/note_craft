import 'package:equatable/equatable.dart';
import 'package:note_craft/core/use_case/use_case.dart';
import 'package:note_craft/core/utils/typedefs.dart';
import 'package:note_craft/src/notes/domain/entities/note.dart';
import 'package:note_craft/src/notes/domain/repos/note_repo.dart';

class UpdateNote extends UseCaseWithParams<Note, UpdateNoteParams> {
  const UpdateNote(this._noteRepo);
  final NoteRepo _noteRepo;

  @override
  ResultFuture<Note> call(UpdateNoteParams params) async =>
      _noteRepo.updateNote(uid: params.uid, note: params.note);
}

class UpdateNoteParams extends Equatable {
  const UpdateNoteParams({required this.uid, required this.note});

  UpdateNoteParams.empty() : this(uid: '', note: Note.empty());

  final String uid;
  final Note note;

  @override
  List<Object?> get props => [uid, note];
}
