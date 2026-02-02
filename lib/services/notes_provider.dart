import 'package:flutter/material.dart';
import '../models/note_model.dart';
import 'database_helper.dart';

class NotesProvider with ChangeNotifier {
  List<Note> _notes = [];
  bool _isLoading = false;

  List<Note> get notes => _notes;
  bool get isLoading => _isLoading;

  Future<void> fetchNotes() async {
    _isLoading = true;
    notifyListeners();

    _notes = await DatabaseHelper.instance.readAllNotes();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addNote(String title, String content) async {
    if (title.isEmpty && content.isEmpty) return;
    final note = Note(title: title, content: content, date: DateTime.now());
    await DatabaseHelper.instance.create(note);
    await fetchNotes();
  }

  Future<void> updateNote(int id, String title, String content) async {
    final note = Note(
      id: id,
      title: title,
      content: content,
      date: DateTime.now(),
    );
    await DatabaseHelper.instance.update(note);
    await fetchNotes();
  }

  Future<void> deleteNote(int id) async {
    await DatabaseHelper.instance.delete(id);
    await fetchNotes();
  }

  Future<void> searchNotes(String query) async {
    if (query.isEmpty) {
      await fetchNotes();
    } else {
      _isLoading = true;
      notifyListeners();
      _notes = await DatabaseHelper.instance.searchNotes(query);
      _isLoading = false;
      notifyListeners();
    }
  }
}
