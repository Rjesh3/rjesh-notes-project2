# Firebase Setup Instructions for Rjesh Notes

## Step-by-Step Guide

### 1. Create Firebase Project

1. Open [Firebase Console](https://console.firebase.google.com/)
2. Click **"Add Project"** or **"Create a Project"**
3. Enter Project Name: **Rjesh Notes** (or any name you prefer)
4. Click **Continue**
5. Disable Google Analytics (optional for this project)
6. Click **Create Project**
7. Wait for project creation, then click **Continue**

---

### 2. Enable Email/Password Authentication

1. In your Firebase project dashboard, click **Authentication** in the left sidebar
2. Click **Get Started** button
3. Go to **Sign-in method** tab
4. Find **Email/Password** in the list
5. Click on it
6. Toggle **Enable** to ON
7. Click **Save**

**✅ Authentication is now configured!**

---

### 3. Create Firestore Database

1. In the left sidebar, click **Firestore Database**
2. Click **Create Database** button
3. Choose **Start in production mode** (we'll add custom rules next)
4. Click **Next**
5. Select a database location (choose closest to your region)
   - Example: `asia-south1` for India
   - Example: `us-central` for USA
6. Click **Enable**
7. Wait for database creation

**✅ Firestore Database is now created!**

---

### 4. Configure Firestore Security Rules

1. In Firestore Database, go to **Rules** tab
2. You'll see default rules
3. **Delete all existing rules** and replace with:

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

4. Click **Publish** button
5. Confirm by clicking **Publish** again

**✅ Security rules are now configured!**

---

### 5. Add Android App to Firebase

1. In Firebase Console, click on **Project Overview** (home icon)
2. Click on **Android icon** (</>) to add Android app
3. Fill in the form:
   - **Android package name**: `com.example.note`
   - **App nickname**: Rjesh Notes (optional)
   - **Debug signing certificate**: Leave blank (not needed for development)
4. Click **Register App**
5. **Download google-services.json** file
6. Click **Next** (skip SDK setup instructions, we already have them)
7. Click **Next** again
8. Click **Continue to Console**

**✅ Android app is registered!**

---

### 6. Add google-services.json to Project

1. Locate the downloaded `google-services.json` file
2. Copy it to your project directory:
   ```
   android/app/google-services.json
   ```
3. Make sure the file is in the correct location:
   ```
   note/
   └── android/
       └── app/
           └── google-services.json  ← Must be here
   ```

**✅ Firebase configuration file is in place!**

---

### 7. Verify Setup

**Check that you have completed all steps:**

- ✅ Firebase project created
- ✅ Email/Password authentication enabled
- ✅ Firestore database created
- ✅ Security rules configured
- ✅ Android app registered
- ✅ google-services.json placed in android/app/

---

### 8. Test the App

1. Open terminal in project directory
2. Run:
   ```bash
   flutter pub get
   ```
3. Connect Android device or start emulator
4. Run:
   ```bash
   flutter run
   ```

**The app should now:**
- Launch successfully
- Show login screen
- Allow you to sign up
- Create and manage notes
- Work offline

---

## Troubleshooting

### Problem: "Firebase not initialized" error

**Solution:**
- Make sure `google-services.json` is in `android/app/` directory
- Run `flutter clean`
- Run `flutter pub get`
- Rebuild the app

### Problem: Authentication fails

**Solution:**
- Check Firebase Console → Authentication
- Verify Email/Password provider is **enabled**
- Check internet connection

### Problem: Cannot read/write notes

**Solution:**
- Go to Firestore Database → Rules
- Verify security rules match the ones provided above
- Make sure rules are **published**

### Problem: Build fails

**Solution:**
- Run: `flutter clean`
- Delete `build` folder
- Run: `flutter pub get`
- Try building again

---

## Important Notes

⚠️ **Keep google-services.json secure** - Do not commit it to public repositories

⚠️ **Security Rules are critical** - Without proper rules, your data is not protected

⚠️ **Firebase Free Tier Limits:**
- Authentication: Unlimited
- Firestore: 1 GB storage, 50K reads/day, 20K writes/day
- This is sufficient for academic project testing

---

## Firebase Console Quick Links

- **Project Dashboard**: https://console.firebase.google.com/
- **Authentication**: Project → Authentication
- **Firestore**: Project → Firestore Database
- **Settings**: Project → Project Settings (gear icon)

---

## Need Help?

If you encounter any issues:

1. Check Firebase status: https://status.firebase.google.com/
2. Review Firebase documentation: https://firebase.google.com/docs
3. Check Flutter Firebase packages: https://firebase.flutter.dev/

---

**Setup Complete! 🎉**

You're now ready to run and test Rjesh Notes!
