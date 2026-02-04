# Rjesh Notes - Smart Notes Application

A minimal, stable, and evaluation-ready smart notes application built with Flutter for Academic Project 2.

## Features

- ✅ Email/Password Authentication
- ✅ Create, Read, Update, Delete (CRUD) Notes
- ✅ Category Management (Work, Personal, Study, Ideas)
- ✅ Category-based Filtering
- ✅ Offline Support with Automatic Sync
- ✅ Light/Dark Mode Toggle
- ✅ Timestamp Tracking
- ✅ Clean and Intuitive UI

## Tech Stack

- **Framework**: Flutter (latest stable)
- **Language**: Dart
- **Authentication**: Firebase Authentication
- **Database**: Cloud Firestore
- **State Management**: Provider
- **Platform**: Android (API 23+)

## Prerequisites

Before running this project, ensure you have:

1. Flutter SDK installed (3.0 or higher)
2. Android Studio or VS Code with Flutter extensions
3. Firebase project created and configured
4. Android device or emulator (API 23 or higher)

## Firebase Setup

### Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add Project"
3. Enter project name: "Rjesh Notes" (or your preferred name)
4. Follow the setup wizard

### Step 2: Enable Authentication

1. In Firebase Console, go to **Authentication**
2. Click "Get Started"
3. Go to **Sign-in method** tab
4. Enable **Email/Password** provider
5. Save changes

### Step 3: Create Firestore Database

1. In Firebase Console, go to **Firestore Database**
2. Click "Create Database"
3. Start in **Production mode** (we'll add security rules next)
4. Choose a location closest to you
5. Click "Enable"

### Step 4: Configure Firestore Security Rules

1. Go to **Firestore Database** → **Rules** tab
2. Replace the rules with:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId}/notes/{noteId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

3. Click "Publish"

### Step 5: Add Android App to Firebase

1. In Firebase Console, click on Android icon
2. Enter package name: `com.example.note`
3. Download `google-services.json`
4. Place it in `android/app/` directory

## Project Setup

### 1. Clone/Download Project

```bash
cd /path/to/project
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Configure Firebase

Make sure `google-services.json` is placed in:
```
android/app/google-services.json
```

### 4. Update Android Configuration

Ensure `android/app/build.gradle` has:

```gradle
dependencies {
    // ... other dependencies
    implementation platform('com.google.firebase:firebase-bom:32.7.0')
}
```

And `android/build.gradle` has:

```gradle
dependencies {
    classpath 'com.google.gms:google-services:4.4.0'
}
```

At the bottom of `android/app/build.gradle`:

```gradle
apply plugin: 'com.google.gms.google-services'
```

### 5. Run the App

```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/
│   └── note.dart                      # Note data model
├── services/
│   ├── auth_service.dart              # Authentication service
│   └── firestore_service.dart         # Firestore CRUD operations
├── screens/
│   ├── auth/
│   │   ├── login_screen.dart          # Login screen
│   │   └── signup_screen.dart         # Signup screen
│   ├── home/
│   │   └── home_screen.dart           # Notes list screen
│   └── note/
│       ├── create_note_screen.dart    # Create note screen
│       └── edit_note_screen.dart      # Edit note screen
├── widgets/
│   ├── note_card.dart                 # Note card widget
│   └── category_filter.dart           # Category filter chips
└── utils/
    ├── constants.dart                 # App constants
    ├── theme.dart                     # Theme configuration
    └── theme_provider.dart            # Theme state management
```

## Data Model

### Note Structure

```dart
{
  noteId: string (auto-generated)
  userId: string (owner)
  title: string (required, max 100 chars)
  body: string (required, max 10,000 chars)
  category: string (required: Work/Personal/Study/Ideas)
  createdAt: timestamp
  modifiedAt: timestamp
}
```

## Categories

The app includes 4 predefined categories:

- **Work**: Professional tasks, meetings, projects
- **Personal**: Daily life, errands, personal thoughts
- **Study**: Educational notes, research, learning
- **Ideas**: Creative thoughts, brainstorming, inspiration

## Offline Functionality

The app uses Firestore's built-in offline persistence:

- All notes are cached locally
- CRUD operations work offline
- Automatic sync when connection is restored
- Last-write-wins conflict resolution

## Building Release APK

To build a release APK for testing/submission:

```bash
flutter build apk --release
```

The APK will be located at:
```
build/app/outputs/flutter-apk/app-release.apk
```

## Testing Checklist

### Authentication
- [x] Sign up with valid email/password
- [x] Login with correct credentials
- [x] Error handling for wrong password
- [x] Error handling for existing email
- [x] Logout functionality
- [x] Auth state persistence

### Notes CRUD
- [x] Create note with title, body, category
- [x] View all notes
- [x] Edit existing note
- [x] Delete note with confirmation
- [x] Filter notes by category
- [x] Display timestamps

### Offline Mode
- [x] Create notes offline
- [x] Edit notes offline
- [x] Delete notes offline
- [x] View notes offline
- [x] Sync when back online

### UI/UX
- [x] Light/dark theme toggle
- [x] Loading states
- [x] Error messages
- [x] Empty states
- [x] Smooth navigation

## Known Limitations

- Android only (no iOS support)
- Email/password authentication only
- No password reset functionality
- Predefined categories only (no custom categories)
- Portrait mode only

## Troubleshooting

### Issue: Firebase not initialized
**Solution**: Ensure `google-services.json` is in `android/app/` and Firebase initialization runs before app starts.

### Issue: Build fails
**Solution**: Run `flutter clean` then `flutter pub get` and rebuild.

### Issue: Notes not syncing
**Solution**: Check internet connection and Firestore security rules.

### Issue: Can't login/signup
**Solution**: Verify Email/Password provider is enabled in Firebase Authentication.

## License

This is an academic project for educational purposes only.

## Contact

For evaluation queries or issues, contact the project author.

---

**Project Type**: Academic Project 2  
**Submission Date**: February 2026  
**Version**: 1.0.0
