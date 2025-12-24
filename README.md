# Student & Staff Companion

A Flutter application for managing academic activities for both students and staff members.

## Features

### Student Features
- **Login**: Secure authentication with user type selection
- **Dashboard**: View academic overview, stats, and recent activity
- **Courses**: Browse and manage enrolled courses
- **Settings**: Manage profile and preferences

### Staff Features
- **Dashboard**: Comprehensive overview with statistics and quick actions
- **Students**: Manage student information (responsive table/list view)
- **Courses**: Create and manage courses
- **Settings**: Profile and course management settings

## Tech Stack

- **Framework**: Flutter
- **State Management**: Riverpod
- **Routing**: Go Router
- **Backend**: Firebase
  - Firebase Authentication
  - Cloud Firestore
- **Architecture**: Clean Architecture (Domain, Data, Presentation layers)

## Getting Started

### Prerequisites

- Flutter SDK (3.10.0 or higher)
- Dart SDK
- Firebase account
- Android Studio / Xcode (for mobile development)
- VS Code or Android Studio (for development)

### Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd student_and_staff_companion
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Set up Firebase:
   - Follow the instructions in [FIREBASE_SETUP.md](FIREBASE_SETUP.md)
   - Run `flutterfire configure` to generate Firebase configuration

4. Run the app:
   ```bash
   flutter run
   ```

## Firebase Setup

This project requires Firebase to be configured. Please refer to [FIREBASE_SETUP.md](FIREBASE_SETUP.md) for detailed setup instructions.

Quick setup:
1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Run `flutterfire configure` to link your project
3. Enable Email/Password authentication in Firebase Console
4. Create a Firestore database

## Project Structure

```
lib/
├── core/                 # Core utilities and configurations
│   ├── constants/       # App constants
│   ├── firebase/         # Firebase configuration
│   └── theme/           # App theme and styling
├── data/                 # Data layer
│   └── repositories/    # Data repositories
├── domain/               # Domain layer
│   └── models/          # Domain models
└── presentation/        # Presentation layer
    ├── providers/       # Riverpod providers
    ├── routes/          # App routing
    └── screens/         # UI screens
        ├── student/     # Student screens
        └── staff/       # Staff screens
```

## Architecture

The project follows Clean Architecture principles:

- **Domain Layer**: Contains business logic and entities
- **Data Layer**: Handles data sources (Firebase, APIs, etc.)
- **Presentation Layer**: UI components, state management, and routing

## Development

### Running on Different Platforms

- **Mobile (Android/iOS)**: `flutter run`
- **Web**: `flutter run -d chrome`
- **Desktop**: `flutter run -d macos` or `flutter run -d windows`

### Building

- **Android APK**: `flutter build apk`
- **iOS**: `flutter build ios`
- **Web**: `flutter build web`

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License.
# staff-student-companion
