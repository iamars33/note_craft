import 'package:equatable/equatable.dart';
import 'package:note_craft/core/use_case/use_case.dart';
import 'package:note_craft/core/utils/typedefs.dart';
import 'package:note_craft/src/notes/domain/entities/note.dart';
import 'package:note_craft/src/notes/domain/repos/note_repo.dart';

class AddNote extends UseCaseWithParams<Note, AddNoteParams> {
  const AddNote(this._noteRepo);
  final NoteRepo _noteRepo;

  @override
  ResultFuture<Note> call(AddNoteParams params) async =>
      _noteRepo.addNote(uid: params.uid, note: params.note);
}

class AddNoteParams extends Equatable {
  const AddNoteParams({required this.uid, required this.note});

  AddNoteParams.empty() : this(uid: '', note: Note.empty());

  final String uid;
  final Note note;

  @override
  List<Object?> get props => [uid, note];
}
