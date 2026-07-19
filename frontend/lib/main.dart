import 'package:flutter/material.dart';

import 'models/note.dart';
import 'screens/about_screen.dart';
import 'screens/note_detail_screen.dart';
import 'screens/note_edit_screen.dart';
import 'screens/notes_list_screen.dart';

void main() {
  runApp(const NotesApp());
}

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      // Multipage navigation via named routes.
      initialRoute: NotesListScreen.route,
      routes: {
        NotesListScreen.route: (_) => const NotesListScreen(),
        AboutScreen.route: (_) => const AboutScreen(),
      },
      onGenerateRoute: (settings) {
        // Routes that need arguments.
        switch (settings.name) {
          case NoteDetailScreen.route:
            final noteId = settings.arguments as int;
            return MaterialPageRoute(
              builder: (_) => NoteDetailScreen(noteId: noteId),
            );
          case NoteEditScreen.route:
            final note = settings.arguments as Note?;
            return MaterialPageRoute(
              builder: (_) => NoteEditScreen(existing: note),
            );
        }
        return null;
      },
    );
  }
}
