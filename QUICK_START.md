# 🚀 Quick Start Guide - Rjesh Notes

Get your app running in **5 minutes**!

---

## ⚡ Step 1: Install Dependencies (30 seconds)

Open terminal in project directory and run:

```bash
flutter pub get
```

Wait for dependencies to download...

---

## 🔥 Step 2: Setup Firebase (3 minutes)

### A. Create Firebase Project
1. Go to: https://console.firebase.google.com/
2. Click "Add Project"
3. Name it "Rjesh Notes"
4. Disable Analytics (optional)
5. Click "Create Project"

### B. Enable Authentication
1. Click "Authentication" → "Get Started"
2. Go to "Sign-in method" tab
3. Enable "Email/Password"
4. Click "Save"

### C. Create Firestore Database
1. Click "Firestore Database" → "Create Database"
2. Select "Production mode"
3. Choose your location
4. Click "Enable"

### D. Add Security Rules
1. In Firestore, go to "Rules" tab
2. Replace with:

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

### E. Download Config File
1. Click Project Overview (home icon)
2. Click Android icon
3. Package name: `com.example.note`
4. Click "Register App"
5. **Download google-services.json**
6. **IMPORTANT**: Place it here:
   ```
   android/app/google-services.json
   ```

---

## 📱 Step 3: Run the App (1 minute)

### Connect Device/Emulator
- Connect Android phone via USB, OR
- Start Android emulator

### Run App
```bash
flutter run
```

---

## ✅ You're Done!

The app should launch and show the login screen.

### Test It:
1. Click "Sign Up"
2. Enter email and password
3. Create your first note
4. Try filtering by category
5. Toggle dark mode
6. Test offline (turn off internet)

---

## 🆘 Problems?

### "Cannot find google-services.json"
→ Make sure file is in `android/app/google-services.json`

### "Firebase not initialized"
→ Run `flutter clean` then `flutter pub get`

### Build fails
→ Delete `build` folder and rebuild

### Can't sign up
→ Check Email/Password is enabled in Firebase Console

---

## 📖 Need More Help?

- Full setup guide: `FIREBASE_SETUP.md`
- Project documentation: `README.md`
- Implementation details: `IMPLEMENTATION_SUMMARY.md`

---

**Happy Coding! 🎉**
