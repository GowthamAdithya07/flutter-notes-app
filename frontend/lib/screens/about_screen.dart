import 'package:flutter/material.dart';

/// Page 4: static about page — part of the multipage navigation.
class AboutScreen extends StatelessWidget {
  static const route = '/about';

  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          Icon(Icons.sticky_note_2_outlined, size: 64, color: Colors.indigo),
          SizedBox(height: 16),
          Text(
            'Notes App',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'A full-stack demo application.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          Divider(height: 40),
          ListTile(
            leading: Icon(Icons.flutter_dash),
            title: Text('Frontend'),
            subtitle: Text('Flutter with named-route multipage navigation'),
          ),
          ListTile(
            leading: Icon(Icons.dns_outlined),
            title: Text('Backend'),
            subtitle: Text('Node.js + Express REST API on port 3001'),
          ),
          ListTile(
            leading: Icon(Icons.storage_outlined),
            title: Text('Database'),
            subtitle: Text('SQLite (via node:sqlite)'),
          ),
          ListTile(
            leading: Icon(Icons.sync_alt),
            title: Text('CRUD operations'),
            subtitle: Text(
                'POST /api/notes · GET /api/notes · PUT /api/notes/:id · DELETE /api/notes/:id'),
          ),
        ],
      ),
    );
  }
}
