const express = require('express');
const cors = require('cors');
const db = require('./db');

const app = express();
const PORT = process.env.PORT || 3001;

app.use(cors());
app.use(express.json());

// Health check
app.get('/api/health', (req, res) => {
  res.json({ status: 'ok' });
});

// READ all notes (newest first)
app.get('/api/notes', (req, res) => {
  const notes = db
    .prepare('SELECT * FROM notes ORDER BY updated_at DESC, id DESC')
    .all();
  res.json(notes);
});

// READ one note
app.get('/api/notes/:id', (req, res) => {
  const note = db.prepare('SELECT * FROM notes WHERE id = ?').get(req.params.id);
  if (!note) return res.status(404).json({ error: 'Note not found' });
  res.json(note);
});

// CREATE a note
app.post('/api/notes', (req, res) => {
  const { title, content = '' } = req.body || {};
  if (!title || !title.trim()) {
    return res.status(400).json({ error: 'Title is required' });
  }
  const result = db
    .prepare('INSERT INTO notes (title, content) VALUES (?, ?)')
    .run(title.trim(), content);
  const note = db
    .prepare('SELECT * FROM notes WHERE id = ?')
    .get(result.lastInsertRowid);
  res.status(201).json(note);
});

// UPDATE a note
app.put('/api/notes/:id', (req, res) => {
  const existing = db.prepare('SELECT * FROM notes WHERE id = ?').get(req.params.id);
  if (!existing) return res.status(404).json({ error: 'Note not found' });

  const { title = existing.title, content = existing.content } = req.body || {};
  if (!title || !title.trim()) {
    return res.status(400).json({ error: 'Title is required' });
  }
  db.prepare(
    "UPDATE notes SET title = ?, content = ?, updated_at = datetime('now') WHERE id = ?"
  ).run(title.trim(), content, req.params.id);

  const note = db.prepare('SELECT * FROM notes WHERE id = ?').get(req.params.id);
  res.json(note);
});

// DELETE a note
app.delete('/api/notes/:id', (req, res) => {
  const result = db.prepare('DELETE FROM notes WHERE id = ?').run(req.params.id);
  if (result.changes === 0) return res.status(404).json({ error: 'Note not found' });
  res.status(204).end();
});

app.listen(PORT, () => {
  console.log(`Notes API running on http://localhost:${PORT}`);
});
