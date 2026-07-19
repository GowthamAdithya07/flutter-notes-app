# 📝 Flutter Notes App — Full Stack

A full-stack notes application with complete **CRUD** (Create, Read, Update, Delete) functionality.

| Layer    | Tech                                          |
|----------|-----------------------------------------------|
| Frontend | Flutter (multipage navigation via named routes) |
| Backend  | Node.js + Express REST API                    |
| Database | SQLite (built-in `node:sqlite`, zero setup)   |

## 📐 Workflow Diagram

![Workflow diagram](docs/workflow_diagram.png)

## 📁 Project Structure

```
flutter_notes_app/
├── backend/
│   ├── server.js            # Express server + CRUD routes
│   ├── db.js                # SQLite connection + schema
│   └── package.json
├── frontend/                # Flutter app (project name: notes_app)
│   ├── pubspec.yaml
│   └── lib/
│       ├── main.dart                     # App entry + route table
│       ├── models/note.dart              # Note model (JSON ⇄ Dart)
│       ├── services/api_service.dart     # HTTP client for the REST API
│       └── screens/
│           ├── notes_list_screen.dart    # Page 1 — list all notes (READ)
│           ├── note_detail_screen.dart   # Page 2 — view one note (READ)
│           ├── note_edit_screen.dart     # Page 3 — create/edit (CREATE/UPDATE)
│           └── about_screen.dart         # Page 4 — about page
└── docs/
    └── workflow_diagram.png
```

## 🔌 API Endpoints

| Method   | Endpoint         | Description    |
|----------|------------------|----------------|
| `POST`   | `/api/notes`     | Create a note  |
| `GET`    | `/api/notes`     | Read all notes |
| `GET`    | `/api/notes/:id` | Read one note  |
| `PUT`    | `/api/notes/:id` | Update a note  |
| `DELETE` | `/api/notes/:id` | Delete a note  |
| `GET`    | `/api/health`    | Health check   |

## 🚀 Running the App

### 1. Start the backend (Terminal 1)

Requires Node.js ≥ 22 (uses the built-in `node:sqlite` module).

```bash
cd backend
npm install
npm start          # → Notes API running on http://localhost:3001
```

Quick smoke test:

```bash
curl http://localhost:3001/api/health
curl -X POST http://localhost:3001/api/notes \
  -H 'Content-Type: application/json' \
  -d '{"title":"Hello","content":"My first note"}'
curl http://localhost:3001/api/notes
```

### 2. Run the Flutter app (Terminal 2)

```bash
cd frontend
flutter create . --project-name notes_app   # first time only: generates platform folders
flutter pub get
flutter run -d chrome        # or any connected device/emulator
```

> **Android emulator note:** the app automatically switches the API base URL to
> `http://10.0.2.2:3001` on Android, which is how the emulator reaches
> `localhost` on your machine.

## 🗺️ Multipage Navigation (Extra)

Navigation uses **named routes** (`Navigator.pushNamed`):

| Route    | Screen           | Purpose                          |
|----------|------------------|----------------------------------|
| `/`      | Notes List       | Home — all notes, delete, refresh |
| `/note`  | Note Detail      | Full view of a single note       |
| `/edit`  | Note Editor      | Create a new note or edit one    |
| `/about` | About            | App/stack information            |

Results are passed back on `Navigator.pop(context, true)` so the previous page
knows to refetch from the API.

## 🔄 CRUD Flow

1. A screen calls a method on `ApiService` (e.g. `createNote()`).
2. `ApiService` sends an HTTP request with a JSON body to the Express API.
3. Express validates the request and runs the SQL statement against SQLite.
4. The API responds with the note as JSON (or `204` for deletes).
5. The Flutter UI updates its state and re-renders.
