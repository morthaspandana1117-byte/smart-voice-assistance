import 'package:shared_preferences/shared_preferences.dart';

class NotesService {

  static const String _key = 'notes';

  static Future<List<String>> loadNotes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key) ?? [];
  }

  static Future<void> saveNotes(List<String> notes) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, notes);
  }

  static Future<void> addNote(String note) async {
    if (note.isEmpty) return;

    List<String> notes = await loadNotes();
    notes.add(note);
    await saveNotes(notes);
  }

  static Future<void> deleteNote(int index) async {
    List<String> notes = await loadNotes();
    notes.removeAt(index);
    await saveNotes(notes);
  }
}
