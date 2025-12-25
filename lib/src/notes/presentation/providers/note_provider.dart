import 'package:flutter/material.dart';

class NoteProvider extends ChangeNotifier {
  NoteProvider({
    String? initialTitle,
    String? initialContent,
    bool initialPinned = false,
  }) : _title = initialTitle ?? '',
       _content = initialContent ?? '',
       _isPinned = initialPinned {
    _pushHistory(_content);
  }

  String _title;
  String _content;
  bool _isPinned;

  // simple undo/redo stacks
  final List<String> _undoStack = [];
  final List<String> _redoStack = [];

  String get title => _title;
  String get content => _content;
  bool get isPinned => _isPinned;

  bool get canUndo => _undoStack.length > 1; // current + previous
  bool get canRedo => _redoStack.isNotEmpty;

  void onTitleChanged(String value) {
    _title = value;
    notifyListeners();
  }

  void onContentChanged(String value) {
    _content = value;
    _pushHistory(value);
    notifyListeners();
  }

  void togglePin() {
    _isPinned = !_isPinned;
    notifyListeners();
  }

  void _pushHistory(String value) {
    if (_undoStack.isEmpty || _undoStack.last != value) {
      _undoStack.add(value);
      _redoStack.clear();
    }
  }

  void undo() {
    if (!canUndo) return;
    final last = _undoStack.removeLast();
    _redoStack.add(last);
    _content = _undoStack.last;
    notifyListeners();
  }

  void redo() {
    if (!canRedo) return;
    final next = _redoStack.removeLast();
    _undoStack.add(next);
    _content = next;
    notifyListeners();
  }

  Future<void> saveNote() async {
    // TODO: call repository to persist note
  }
}
