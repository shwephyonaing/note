import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchNotesScreen extends StatefulWidget {
  final List<Map<String, String>> notes;

  const SearchNotesScreen({super.key, required this.notes});

  @override
  State<SearchNotesScreen> createState() => _SearchNotesScreenState();
}

class _SearchNotesScreenState extends State<SearchNotesScreen> {
  String searchText = "";

  @override
  Widget build(BuildContext context) {
    final filteredNotes = widget.notes.where((note) {
      final title = note["title"]?.toLowerCase() ?? "";
      return title.contains(searchText.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF252525),
      appBar: AppBar(
        backgroundColor: const Color(0xFF252525),
        elevation: 0,
        leading: Container(
          width: 50,
          height: 50,
          margin: const EdgeInsets.only(left: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: const Color(0xFF3B3B3B),
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: TextField(
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: "Search by title...",
            hintStyle: TextStyle(color: Colors.white38),
            border: InputBorder.none,
          ),
          onChanged: (value) {
            setState(() {
              searchText = value;
            });
          },
        ),
      ),
      body: searchText.isEmpty
          // Show SVG when search field is empty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 350,
                    height: 280,
                    child: SvgPicture.asset(
                      "assets/images/search.svg",
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Type something to search",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white38,
                      fontFamily: "Nunito",
                    ),
                  ),
                ],
              ),
            )
          // Show filtered notes when typing
          : filteredNotes.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 350,
                    height: 280,
                    child: SvgPicture.asset(
                      "assets/images/search.svg",
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "File not found. Try Searching Again.",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white38,
                      fontFamily: "Nunito",
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredNotes.length,
              itemBuilder: (context, index) {
                final note = filteredNotes[index];
                return Container(
                  padding: const EdgeInsets.all(20),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    note["title"] ?? "",
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),
    );
  }
}
