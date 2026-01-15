import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/note.dart';

class NoteService {
  static const String _keyNotes = 'notes';

  // Ambil semua catatan
  Future<List<Note>> getNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final notesJson = prefs.getString(_keyNotes);
    
    if (notesJson == null) {
      return [];
    }
    
    final List<dynamic> notesList = json.decode(notesJson);
    return notesList.map((noteMap) => Note.fromMap(noteMap)).toList();
  }

  // Simpan catatan
  Future<void> saveNotes(List<Note> notes) async {
    final prefs = await SharedPreferences.getInstance();
    final notesJson = json.encode(notes.map((note) => note.toMap()).toList());
    await prefs.setString(_keyNotes, notesJson);
  }

  // Tambah catatan
  Future<void> addNote(Note note) async {
    final notes = await getNotes();
    notes.add(note);
    await saveNotes(notes);
  }

  // Update catatan
  Future<void> updateNote(Note updatedNote) async {
    final notes = await getNotes();
    final index = notes.indexWhere((note) => note.id == updatedNote.id);
    
    if (index != -1) {
      notes[index] = updatedNote;
      await saveNotes(notes);
    }
  }

  // Hapus catatan
  Future<void> deleteNote(String noteId) async {
    final notes = await getNotes();
    notes.removeWhere((note) => note.id == noteId);
    await saveNotes(notes);
  }
}