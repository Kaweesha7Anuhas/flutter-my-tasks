# My Tasks

A lightweight, responsive personal task management application built with Flutter. 

## Project Objectives
- Create a cross-platform app (Android, iOS, Web) using a single Dart codebase.
- Implement local data persistence without relying on a backend server.
- Follow modern Material Design 3 guidelines.

## Features
- **Task Management**: Add, complete, and delete tasks.
- **Undo Delete**: Accidental deletions can be recovered via SnackBar.
- **Progress Tracking**: Visual progress bar and statistics (Total, Completed, Pending).
- **Local Persistence**: Tasks survive app restarts using `SharedPreferences`.
- **Responsive UI**: Adapts to mobile screens and desktop web browsers.
- **Input Validation**: Prevents empty tasks and limits title length.

## Technologies Used
- **Framework**: Flutter (Dart)
- **UI Design**: Material Design 3
- **State Management**: `StatefulWidget` and `setState()`
- **Storage**: `shared_preferences` (Local JSON persistence)

## Architecture
The project follows a clean, modular structure:
- `lib/models/`: Data classes (e.g., `Task`).
- `lib/screens/`: Full-page UI components (e.g., `HomeScreen`).
- `lib/services/`: Business logic and storage (e.g., `TaskStorageService`).
- `lib/widgets/`: Reusable UI components (e.g., `TaskInput`, `TaskTile`).

## How to Run

### Prerequisites
- Flutter SDK (3.50.1 or later)
- Android Studio (for Android Emulator) or Chrome (for Web)

### Installation
1. Clone this repository:
   ```bash
   git clone https://github.com/Kaweesha7Anuhas/flutter-my-tasks.git

   **Live Web App:** [https://my-tasks-flutter.vercel.app](https://my-tasks-flutter.vercel.app)