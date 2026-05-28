# Wallpaper App

A production-quality wallpaper application built with Flutter.

## Architecture

This project follows Clean Architecture principles:

```
lib/
├── config/           # App configuration, constants, theme
├── core/             # Core utilities, extensions, network
├── data/             # Data layer (models, repositories, sources)
├── domain/           # Domain layer (entities, repositories, usecases)
├── presentation/     # UI layer (widgets, navigation, bloc, state)
├── di/               # Dependency injection
└── main.dart         # App entry point
```

## Features

- 🔥 Firebase integration (Auth, Firestore, Storage, Analytics)
- 🎨 Material 3 theming with dark/light mode
- 📱 GoRouter navigation setup
- 🔄 BLoC state management
- 💉 GetIt dependency injection
- 🌐 Dio HTTP client with interceptors
- 💾 Local storage (SharedPreferences + Hive)
- 🧱 Clean Architecture

## Getting Started

### Prerequisites

- Flutter SDK >= 3.0.0
- Dart >= 3.0.0

### Installation

1. Clone the repository
2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Configure Firebase:
   - Update `lib/core/network/firebase/firebase_options.dart` with your Firebase credentials

4. Run code generation:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

5. Run the app:
   ```bash
   flutter run
   ```

## Dependencies

See `pubspec.yaml` for full list of dependencies.

## Project Structure

### Config Layer
- `constants/` - App-wide constants
- `theme/` - Theme configuration (colors, text styles, themes)

### Core Layer
- `network/` - Network clients (Dio, Firebase)
- `utils/` - Utility classes (logger, failure, usecase)
- `extensions/` - Dart extensions

### Data Layer
- `models/` - Data models
- `repositories/` - Repository implementations
- `sources/` - Data sources (local, remote)

### Domain Layer
- `entities/` - Business entities
- `repositories/` - Repository interfaces
- `usecases/` - Business logic use cases

### Presentation Layer
- `widgets/` - Reusable widgets
- `navigation/` - Router configuration
- `bloc/` - BLoC state management
- `state/` - App state definitions

## License

MIT License
