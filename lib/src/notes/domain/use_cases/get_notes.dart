import 'package:equatable/equatable.dart';
import 'package:note_craft/core/use_case/use_case.dart';
import 'package:note_craft/core/utils/typedefs.dart';
import 'package:note_craft/src/notes/domain/entities/note.dart';
import 'package:note_craft/src/notes/domain/repos/note_repo.dart';

class GetNotes extends StreamUseCaseWithParams<List<Note>, GetNotesParams> {
  const GetNotes(this._noteRepo);
  final NoteRepo _noteRepo;

  @override
  ResultStream<List<Note>> call(GetNotesParams params) =>
      _noteRepo.getNotes(uid: params.uid);
}

class GetNotesParams extends Equatable {
  const GetNotesParams({required this.uid});
  const GetNotesParams.empty() : this(uid: '');
  final String uid;

  @override
  List<String?> get props => [uid];
}
