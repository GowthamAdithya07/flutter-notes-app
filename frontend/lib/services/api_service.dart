import 'dart:convert';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;

import '../models/note.dart';

/// Talks to the Node/Express notes API.
class ApiService {
  ApiService._();
  static final ApiService instance = ApiService._();

  /// Android emulators reach the host machine via 10.0.2.2;
  /// web, iOS simulator and desktop use localhost.
  static String get _baseUrl {
    if (!kIsWeb && Platform.isAndroid) {
      return 'http://10.0.2.2:3001/api';
    }
    return 'http://localhost:3001/api';
  }

  static const _headers = {'Content-Type': 'application/json'};

  // READ (all)
  Future<List<Note>> fetchNotes() async {
    final res = await http.get(Uri.parse('$_baseUrl/notes'));
    _ensureOk(res, 200);
    final data = jsonDecode(res.body) as List<dynamic>;
    return data
        .map((json) => Note.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  // READ (one)
  Future<Note> fetchNote(int id) async {
    final res = await http.get(Uri.parse('$_baseUrl/notes/$id'));
    _ensureOk(res, 200);
    return Note.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  // CREATE
  Future<Note> createNote(String title, String content) async {
    final res = await http.post(
      Uri.parse('$_baseUrl/notes'),
      headers: _headers,
      body: jsonEncode({'title': title, 'content': content}),
    );
    _ensureOk(res, 201);
    return Note.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  // UPDATE
  Future<Note> updateNote(int id, String title, String content) async {
    final res = await http.put(
      Uri.parse('$_baseUrl/notes/$id'),
      headers: _headers,
      body: jsonEncode({'title': title, 'content': content}),
    );
    _ensureOk(res, 200);
    return Note.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  // DELETE
  Future<void> deleteNote(int id) async {
    final res = await http.delete(Uri.parse('$_baseUrl/notes/$id'));
    _ensureOk(res, 204);
  }

  void _ensureOk(http.Response res, int expected) {
    if (res.statusCode != expected) {
      String message = 'Request failed (${res.statusCode})';
      try {
        final body = jsonDecode(res.body) as Map<String, dynamic>;
        if (body['error'] != null) message = body['error'] as String;
      } catch (_) {}
      throw ApiException(message);
    }
  }
}

class ApiException implements Exception {
  final String message;
  ApiException(this.message);

  @override
  String toString() => message;
}
