import 'package:flutter/material.dart';
import '../services/notes_service.dart';

class NotesScreen extends StatefulWidget {
  final String? initialNote;

  const NotesScreen({Key? key, this.initialNote}) : super(key: key);

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {

  TextEditingController _controller = TextEditingController();
  List<String> _notes = [];

  @override
  void initState() {
    super.initState();
    _loadNotes();

    if (widget.initialNote != null && widget.initialNote!.isNotEmpty) {
      _controller.text = widget.initialNote!;
    }
  }

  Future<void> _loadNotes() async {
    _notes = await NotesService.loadNotes();
    setState(() {});
  }

  Future<void> _saveNote() async {
    if (_controller.text.isEmpty) return;

    await NotesService.addNote(_controller.text);
    _controller.clear();
    _loadNotes();
  }

  Future<void> _deleteNote(int index) async {
    await NotesService.deleteNote(index);
    _loadNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Smart Notes")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Enter note",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: _saveNote,
              child: const Text("Save Note"),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: _notes.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(_notes[index]),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => _deleteNote(index),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
