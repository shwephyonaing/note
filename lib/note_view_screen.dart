import 'package:flutter/material.dart';
import 'package:note/note_editor.dart';

class NoteViewScreen extends StatelessWidget {
  final Map<String, String> note;

  const NoteViewScreen({super.key, required this.note});

  void _editNote(BuildContext context) async {
    final updatedNote = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => NoteEditorScreen(
          initialTitle: note["title"] ?? "",
          initialContent: note["content"] ?? "",
        ),
      ),
    );

    if (updatedNote != null) {
      Navigator.pop(context, updatedNote); // send updated note back to list
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.white),
                  onPressed: () => _editNote(context),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              note["title"] ?? "",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              note["content"] ?? "",
              style: const TextStyle(fontSize: 16, color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
