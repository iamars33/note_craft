import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:note_craft/core/errors/failure.dart';
import 'package:note_craft/src/notes/domain/entities/note.dart';
import 'package:note_craft/src/notes/domain/use_cases/add_note.dart';
import 'package:note_craft/src/notes/domain/use_cases/delete_note.dart';
import 'package:note_craft/src/notes/domain/use_cases/get_notes.dart';
import 'package:note_craft/src/notes/domain/use_cases/update_note.dart';

part 'note_event.dart';
part 'note_state.dart';

class NoteBloc extends Bloc<NotesEvent, NotesState> {
  NoteBloc({
    required AddNote addNote,
    required UpdateNote updateNote,
    required DeleteNote deleteNote,
    required GetNotes getNotes,
  }) : _addNote = addNote,
       _updateNote = updateNote,
       _deleteNote = deleteNote,
       _getNotes = getNotes,
       super(NotesInitial()) {
    on<NotesEvent>((event, emit) {
      emit(NotesLoading());
    });
    on<NotesWatchStarted>(_getNotesHandler);
    on<NoteAdded>(_addNoteHandler);
    on<NoteUpdated>(_updateNoteHandler);
    on<NoteDeleted>(_deleteNoteHandler);
    on<NotePinToggled>(_pinToggleHandler);
  }

  final AddNote _addNote;
  final UpdateNote _updateNote;
  final DeleteNote _deleteNote;
  final GetNotes _getNotes;

  Future<void> _getNotesHandler(
    NotesWatchStarted event,
    Emitter<NotesState> emit,
  ) async {
    emit(NotesLoading());
    await emit.forEach<Either<Failure, List<Note>>>(
      _getNotes(GetNotesParams(uid: event.uid)),
      onData: (either) => either.fold(
        (failure) => NotesError(failure.message),
        (notes) => NotesLoaded(notes),
      ),
    );
  }

  Future<void> _addNoteHandler(
    NoteAdded event,
    Emitter<NotesState> emit,
  ) async {
    await _addNote(AddNoteParams(uid: event.uid, note: event.note));
    // No manual emit; watchNotes stream will push updated list.
  }

  Future<void> _updateNoteHandler(
    NoteUpdated event,
    Emitter<NotesState> emit,
  ) async {
    await _updateNote(UpdateNoteParams(uid: event.uid, note: event.note));
    // No manual emit; watchNotes stream will push updated list.
  }

  Future<void> _deleteNoteHandler(
    NoteDeleted event,
    Emitter<NotesState> emit,
  ) async {
    await _deleteNote(DeleteNoteParams(uid: event.uid, noteId: event.noteId));
    // No manual emit; watchNotes stream will push updated list.
  }

  Future<void> _pinToggleHandler(
    NotePinToggled event,
    Emitter<NotesState> emit,
  ) async {
    final toggled = event.note.copyWith(
      isPinned: !event.note.isPinned,
      updatedAt: DateTime.now(),
    );
    await _updateNote(UpdateNoteParams(uid: event.uid, note: toggled));
    // Stream will emit updated list.
  }
}
