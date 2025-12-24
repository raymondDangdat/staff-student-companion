# Firebase Authentication Setup - Fix CONFIGURATION_NOT_FOUND Error

The error "CONFIGURATION_NOT_FOUND" means Firebase Authentication is not enabled in your Firebase Console. Follow these steps to fix it:

## Step 1: Enable Email/Password Authentication

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your project: **staff-and-student-companion**
3. Navigate to **Authentication** in the left sidebar
4. Click **Get started** (if you haven't set up Authentication yet)
5. Go to the **Sign-in method** tab
6. Click on **Email/Password**
7. **Enable** the first toggle (Email/Password)
8. Optionally enable "Email link (passwordless sign-in)" if you want
9. Click **Save**

## Step 2: Verify iOS App Configuration

1. In Firebase Console, go to **Project Settings** (gear icon)
2. Scroll down to **Your apps** section
3. Find your iOS app: `com.student.staff.companion.studentAndStaffCompanion`
4. Verify the bundle ID matches exactly with your Xcode project

## Step 3: Verify Bundle ID in Xcode

1. Open `ios/Runner.xcworkspace` in Xcode
2. Select the **Runner** target
3. Go to **General** tab
4. Check that **Bundle Identifier** is: `com.student.staff.companion.studentAndStaffCompanion`
5. If it's different, either:
   - Update it in Xcode to match Firebase, OR
   - Add a new iOS app in Firebase Console with the correct bundle ID

## Step 4: Re-download GoogleService-Info.plist (if needed)

If you made changes in Firebase Console:

1. Go to Firebase Console → Project Settings
2. Scroll to your iOS app
3. Click **Download GoogleService-Info.plist**
4. Replace the file at `ios/Runner/GoogleService-Info.plist`

## Step 5: Clean and Rebuild

```bash
flutter clean
flutter pub get
cd ios
pod install
cd ..
flutter run
```

## Common Issues

### Issue: Bundle ID Mismatch
**Solution**: Make sure the bundle ID in Xcode matches exactly with Firebase Console (case-sensitive)

### Issue: Authentication Still Not Working
**Solution**: 
- Wait a few minutes after enabling Authentication (it can take time to propagate)
- Make sure you're testing with a valid email format
- Check Firebase Console → Authentication → Users to see if users are being created

### Issue: Still Getting CONFIGURATION_NOT_FOUND
**Solution**:
1. Double-check that Email/Password is enabled in Firebase Console
2. Verify you're using the correct Firebase project
3. Try running `flutterfire configure` again to regenerate config files

## Testing

After enabling Authentication:

1. Run the app: `flutter run`
2. Try to sign up with a new email/password
3. Check Firebase Console → Authentication → Users to see if the user was created
4. Try signing in with the created account

## Need Help?

If the error persists:
1. Check Firebase Console → Authentication → Settings for any configuration issues
2. Verify your Firebase project has billing enabled (if required)
3. Check the Firebase status page for any service outages

