import 'package:flutter/material.dart';
import 'package:note/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF252525),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.black54,
        ),
      ),
      home: const NotesScreen(),
    );
  }
}
