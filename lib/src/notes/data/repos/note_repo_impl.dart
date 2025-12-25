import 'package:dartz/dartz.dart';
import 'package:note_craft/core/errors/failure.dart';
import 'package:note_craft/core/utils/typedefs.dart';
import 'package:note_craft/src/notes/data/data_sources/note_remote_data_source.dart';
import 'package:note_craft/src/notes/data/models/note_model.dart';
import 'package:note_craft/src/notes/domain/entities/note.dart';
import 'package:note_craft/src/notes/domain/repos/note_repo.dart';

class NoteRepoImpl implements NoteRepo {
  NoteRepoImpl(this._dataSource);
  final NoteRemoteDataSource _dataSource;

  @override
  ResultFuture<Note> addNote({required String uid, required Note note}) async {
    try {
      final noteModel = NoteModel(
        id: note.id,
        title: note.title,
        content: note.content,
        createdAt: note.createdAt,
        updatedAt: note.updatedAt,
      );
      final addedNote = await _dataSource.addNote(uid: uid, note: noteModel);
      return Right(addedNote);
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), statusCode: '500'));
    }
  }

  @override
  ResultStream<List<Note>> getNotes({required String uid}) async* {
    try {
      await for (final models in _dataSource.getNotes(uid: uid)) {
        yield Right<Failure, List<Note>>(models);
      }
    } catch (e) {
      yield Left(ServerFailure(message: e.toString(), statusCode: '500'));
    }
  }

  @override
  ResultFuture<Note> updateNote({
    required String uid,
    required Note note,
  }) async {
    try {
      final noteModel = NoteModel(
        id: note.id,
        title: note.title,
        content: note.content,
        isPinned: note.isPinned,
        createdAt: note.createdAt,
        updatedAt: note.updatedAt,
      );
      final updatedNote = await _dataSource.updateNote(
        uid: uid,
        note: noteModel,
      );
      return Right(updatedNote);
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), statusCode: '500'));
    }
  }

  @override
  ResultFuture<void> deleteNote({
    required String uid,
    required String noteId,
  }) async {
    try {
      await _dataSource.deleteNote(uid: uid, noteId: noteId);
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(message: e.toString(), statusCode: '500'));
    }
  }
}
