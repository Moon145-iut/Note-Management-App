# Notes Management App

A Flutter application that performs Create, Read, Update, and Delete (CRUD) operations using Cloud Firestore.

## Assignment Requirements Implemented

- **Create Note:** Add a note with a title and description.
- **View Notes:** Display all Firestore notes in a real-time list.
- **Update Note:** Open an existing note and edit its content.
- **Delete Note:** Delete a note after a confirmation dialog.
- **Notes List Screen:** Displays all notes ordered by the most recently updated.
- **Add/Edit Note Screen:** Uses one validated form for both creating and editing.

## Firestore Data Structure

Collection: `notes`

Each document contains:

```text
title: String
description: String
createdAt: Timestamp
updatedAt: Timestamp
```

The assignment-required fields are `title` and `description`. Timestamps are included only to keep the note list ordered consistently.

## Project Setup

### 1. Generate Flutter platform folders

This submission contains all handwritten application code. From the project root, run:

```bash
flutter create . --platforms=android,ios,web
```

### 2. Install packages

```bash
flutter pub get
```

### 3. Install Firebase tools

Install the Firebase CLI, sign in, and install FlutterFire CLI:

```bash
firebase login
dart pub global activate flutterfire_cli
```

### 4. Connect the Flutter app to Firebase

Create or select a Firebase project and run:

```bash
flutterfire configure
```

Select the platforms you plan to run. This command replaces the placeholder `lib/firebase_options.dart` with the correct Firebase configuration.

### 5. Create the Firestore database

In Firebase Console:

1. Open **Build > Firestore Database**.
2. Click **Create database**.
3. Select a location.
4. Start in test mode for initial classroom testing.

### 6. Apply Firestore rules

For this unauthenticated classroom CRUD app, `firestore.rules` permits access only to the `notes` collection and validates the note fields.

You can paste the rules into **Firestore Database > Rules**, or deploy them with Firebase CLI:

```bash
firebase init firestore
firebase deploy --only firestore:rules
```

> These rules intentionally allow public access for the assignment because authentication was not requested. A production app should add Firebase Authentication and user-specific rules.

### 7. Run the app

```bash
flutter run
```

## Useful Validation Commands

```bash
flutter format lib
flutter analyze
```

## GitHub Submission

Create a public repository named `notes-management-app`, then run:

```bash
git init
git add .
git commit -m "Complete Flutter Firestore notes management app"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/notes-management-app.git
git push -u origin main
```

Submit the public repository URL:

```text
https://github.com/YOUR_USERNAME/notes-management-app
```
