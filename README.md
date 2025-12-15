# MindPilot - Flutter App

A productivity task management app built with Flutter, following Clean Architecture principles and using MobX for state management.

## Features

- **Home Screen**: View tasks, progress tracking, and quick actions
- **Add Task**: Create new tasks with priority levels
- **AI Coach**: Chat interface with AI productivity coach
- **Focus Mode**: Pomodoro timer for focused work sessions
- **Planner**: AI-powered daily schedule planner

## Architecture

The app follows Clean Architecture with three main layers:

### Presentation Layer (`lib/presentation/`)
- **Screens**: UI screens for all features
- **Widgets**: Reusable UI components
- **Theme**: App theming and colors
- **Navigation**: Routing configuration

### Domain Layer (`lib/domain/`)
- **Entities**: Business models (Task, Message, Schedule, etc.)
- **Stores**: MobX stores for state management
  - `TaskStore`: Manages tasks and progress
  - `AuthStore`: Handles authentication
  - `CoachStore`: Manages chat messages
  - `FocusStore`: Timer state management
  - `PlannerStore`: Schedule management

### Data Layer (`lib/data/`)
- **Repositories**: Data access abstraction
- **Data Sources**: Local and remote data sources

## State Management

The app uses **MobX** for reactive state management. All stores are located in `lib/domain/stores/` and use the `@observable`, `@action`, and `@computed` annotations.

## Getting Started

### Prerequisites

- Flutter SDK (3.8.1 or higher)
- Dart SDK

### Installation

1. Install dependencies:
```bash
flutter pub get
```

2. Generate MobX code:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

3. **Setup Firebase SHA Keys (Required for Android)**:
   - Run the SHA key extraction script:
   ```bash
   chmod +x android/get_sha_keys.sh
   ./android/get_sha_keys.sh
   ```
   - Copy the SHA-1 and SHA-256 keys displayed
   - Go to [Firebase Console](https://console.firebase.google.com)
   - Select your project → Project Settings → Your Apps → Android App
   - Click "Add fingerprint" and paste both SHA-1 and SHA-256 keys
   - Download the updated `google-services.json` and replace the one in `android/app/`

4. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart
├── domain/
│   ├── entities/
│   │   ├── task.dart
│   │   ├── message.dart
│   │   ├── schedule_item.dart
│   │   └── auth.dart
│   └── stores/
│       ├── task_store.dart
│       ├── auth_store.dart
│       ├── coach_store.dart
│       ├── focus_store.dart
│       └── planner_store.dart
├── presentation/
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── add_task_screen.dart
│   │   ├── coach_screen.dart
│   │   ├── focus_screen.dart
│   │   └── planner_screen.dart
│   ├── widgets/
│   │   └── custom_icons.dart
│   ├── theme/
│   │   ├── app_theme.dart
│   │   └── app_colors.dart
│   └── navigation/
│       └── app_router.dart
└── data/
    ├── repositories/
    └── datasources/
```

## Dependencies

- **mobx**: State management
- **flutter_mobx**: MobX Flutter bindings
- **go_router**: Navigation routing
- **google_fonts**: Custom fonts (Inter)
- **flutter_secure_storage**: Secure storage for auth
- **intl**: Internationalization and date formatting

## UI Design

The app matches the original React Native design with:
- Primary color: `#5A8DEE` (Blue)
- Clean, modern interface
- Smooth animations
- Material Design 3 components

## Notes

- MobX code generation is required after modifying stores
- The app uses Google Fonts (Inter) for typography
- All colors and styling match the original React Native app
