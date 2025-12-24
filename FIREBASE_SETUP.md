# Firebase Setup Guide

This project uses Firebase for authentication and data storage. Follow these steps to set up Firebase for your project.

## Prerequisites

1. A Firebase account (create one at [firebase.google.com](https://firebase.google.com))
2. FlutterFire CLI installed globally:
   ```bash
   dart pub global activate flutterfire_cli
   ```

## Setup Steps

### 1. Create a Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project" or select an existing project
3. Follow the setup wizard to create your project

### 2. Add Firebase to Your Flutter App

#### For Android:

1. In Firebase Console, click "Add app" and select Android
2. Register your app with package name: `com.example.studentAndStaffCompanion` (or your actual package name)
3. Download the `google-services.json` file
4. Place it in `android/app/google-services.json`

#### For iOS:

1. In Firebase Console, click "Add app" and select iOS
2. Register your app with bundle ID: `com.example.studentAndStaffCompanion` (or your actual bundle ID)
3. Download the `GoogleService-Info.plist` file
4. Place it in `ios/Runner/GoogleService-Info.plist`
5. Open `ios/Runner.xcodeproj` in Xcode
6. Right-click on `Runner` folder and select "Add Files to Runner"
7. Select the `GoogleService-Info.plist` file

#### For Web:

1. In Firebase Console, click "Add app" and select Web
2. Register your app
3. Copy the Firebase configuration object

### 3. Configure Firebase using FlutterFire CLI

Run the following command in your project root:

```bash
flutterfire configure
```

This will:
- Detect your Firebase projects
- Allow you to select platforms (Android, iOS, Web, etc.)
- Generate the `firebase_options.dart` file with your configuration

### 4. Enable Firebase Authentication

1. Go to Firebase Console → Authentication
2. Click "Get started"
3. Enable "Email/Password" authentication method
4. Optionally enable other sign-in methods as needed

### 5. Set up Firestore Database

1. Go to Firebase Console → Firestore Database
2. Click "Create database"
3. Start in **test mode** for development (you can change security rules later)
4. Choose a location for your database

### 6. Firestore Security Rules (Recommended for Production)

Update your Firestore security rules in Firebase Console:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can read/write their own user document
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Add more rules for other collections as needed
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

### 7. Update Firebase Options

After running `flutterfire configure`, the `lib/core/firebase/firebase_options.dart` file will be automatically generated with your actual Firebase configuration. The placeholder values will be replaced.

## Testing the Setup

1. Run the app:
   ```bash
   flutter run
   ```

2. Try signing up with a new account:
   - Enter an email and password
   - Select user type (Student or Staff)
   - The app will create a user in Firebase Authentication and Firestore

3. Try signing in with the created account

## Troubleshooting

### Android Issues:

- Make sure `google-services.json` is in `android/app/` directory
- Check that `android/build.gradle` includes the Google services plugin
- Ensure `android/app/build.gradle` applies the plugin

### iOS Issues:

- Make sure `GoogleService-Info.plist` is added to Xcode project
- Check that the bundle ID matches in Firebase Console and Xcode
- Run `pod install` in the `ios` directory if needed

### Web Issues:

- Make sure Firebase configuration is properly set in `firebase_options.dart`
- Check browser console for any CORS or configuration errors

## Additional Resources

- [FlutterFire Documentation](https://firebase.flutter.dev/)
- [Firebase Authentication Guide](https://firebase.google.com/docs/auth)
- [Cloud Firestore Guide](https://firebase.google.com/docs/firestore)

