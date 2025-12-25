import 'package:equatable/equatable.dart';
import 'package:note_craft/core/use_case/use_case.dart';
import 'package:note_craft/core/utils/typedefs.dart';
import 'package:note_craft/src/notes/domain/repos/note_repo.dart';

class DeleteNote extends UseCaseWithParams<void, DeleteNoteParams> {
  const DeleteNote(this._noteRepo);
  final NoteRepo _noteRepo;

  @override
  ResultFuture<void> call(DeleteNoteParams params) async =>
      _noteRepo.deleteNote(uid: params.uid, noteId: params.noteId);
}

class DeleteNoteParams extends Equatable {
  const DeleteNoteParams({required this.uid, required this.noteId});

  const DeleteNoteParams.empty() : this(uid: '', noteId: '');

  final String uid;
  final String noteId;

  @override
  List<String?> get props => [uid, noteId];
}
