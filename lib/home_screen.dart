import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:note/note_editor.dart';
import 'package:note/note_search_screen.dart';
import 'package:note/note_view_screen.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  List<Map<String, String>> notes = [];

  final List<Color> cardColors = [
    Color(0xFF91F48F),
    Color(0xFF9EFFFF),
    Color(0xFFB69CFF),
    Color(0xFFFD99FF),
    Color(0xFFFF9E9E),
    Color(0xFFFFF599),
  ];

  void _addNote() async {
    final newNote = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => NoteEditorScreen()),
    );

    if (newNote != null) {
      setState(() {
        notes.add(newNote);
      });
    }
  }

  void _viewNote(Map<String, String> note) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(note["title"] ?? "")),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(note["content"] ?? ""),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF252525),
      appBar: AppBar(
        backgroundColor: const Color(0xFF252525),
        elevation: 0,
        title: const Text(
          "Notes",
          style: TextStyle(
            fontSize: 43,
            fontWeight: FontWeight.w600,
            fontFamily: "Nunito",
          ),
        ),
        actions: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: const Color(0xFF3B3B3B),
            ),
            child: IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SearchNotesScreen(notes: notes),
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 20),
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: const Color(0xFF3B3B3B),
            ),
            child: IconButton(
              icon: const Icon(Icons.info_outline),
              onPressed: () {},
            ),
          ),
          const SizedBox(width: 20),
        ],
      ),
      body: notes.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 350,
                    height: 280,
                    child: SvgPicture.asset(
                      "assets/images/nothing.svg",
                      fit: BoxFit.contain,
                    ),
                  ),

                  const Text(
                    "create your first note",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white38,
                      fontFamily: "Nunito",
                      fontWeight: FontWeight.w100,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                final color = cardColors[index % cardColors.length];

                return GestureDetector(
                  onTap: () async {
                    final updatedNote = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NoteViewScreen(note: note),
                      ),
                    );

                    if (updatedNote != null) {
                      setState(() {
                        notes[index] = updatedNote;
                      });
                    }
                  },
                  child: Container(
                    constraints: const BoxConstraints(
                      minHeight: 100,
                    ), // Minimum height
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.centerLeft,
                    child: Text(
                      note["title"] ?? "",
                      textAlign: TextAlign.left,
                      style: const TextStyle(
                        fontSize: 25,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: SizedBox(
        width: 70,
        height: 70,
        child: FloatingActionButton(
          shape: const CircleBorder(),
          onPressed: _addNote,
          child: const Icon(Icons.add, size: 30),
        ),
      ),
    );
  }
}
