part of 'note_bloc.dart';

abstract class NotesEvent extends Equatable {
  const NotesEvent();
}

class NotesWatchStarted extends NotesEvent {
  const NotesWatchStarted(this.uid);
  final String uid;
  @override
  List<Object?> get props => [uid];
}

class NoteAdded extends NotesEvent {
  const NoteAdded(this.uid, this.note);
  final String uid;
  final Note note;
  @override
  List<Object?> get props => [uid, note];
}

class NoteUpdated extends NotesEvent {
  const NoteUpdated(this.uid, this.note);
  final String uid;
  final Note note;
  @override
  List<Object?> get props => [uid, note];
}

class NoteDeleted extends NotesEvent {
  const NoteDeleted(this.uid, this.noteId);
  final String uid;
  final String noteId;
  @override
  List<Object?> get props => [uid, noteId];
}

class NotePinToggled extends NotesEvent {
  const NotePinToggled(this.uid, this.note);
  final String uid;
  final Note note;

  @override
  List<Object?> get props => [uid, note];
}
