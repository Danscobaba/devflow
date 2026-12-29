# DevFlow

**Tasks · Diary · Proof**

DevFlow is a mobile companion for developers to track sprint tasks, document scope changes, and keep code notes alongside their schedule.

## Core Pillars

- **Task Queue** — Organize pending tasks by client repository with one-tap play/pause timers and subtask checklists.
- **Change Diary** — Track scope changes with timestamped Before/After spec diffs and offline ZIP proof backups.
- **Notes & Schedule** — Turn Markdown scratchpads and pinned code snippets into tasks and protect deep-work focus blocks.

## Project Structure

```text
devflow/
├── frontend/                  # Flutter mobile app (Android / iOS)
│   ├── assets/
│   │   ├── fonts/             # Bundled Inter & JetBrains Mono fonts
│   │   ├── icons/
│   │   └── images/
│   ├── lib/
│   │   ├── core/
│   │   │   ├── constants/     # AppAssets, AppColors, AppStrings, AppTypography
│   │   │   ├── network/
│   │   │   ├── router/
│   │   │   ├── services/
│   │   │   ├── theme/         # Light & Dark Material 3 themes
│   │   │   └── widgets/
│   │   ├── features/
│   │   │   └── auth/          # Splash & onboarding screens
│   │   ├── app.dart
│   │   └── main.dart
│   └── test/
└── backend/                   # Backend service (in progress)
```

## Getting Started

### Prerequisites

- Flutter SDK (`>= 3.47`) and Dart (`>= 3.13`)
- Android Studio / Xcode or a connected device/emulator

### Run the App

```bash
cd frontend
flutter pub get
flutter run
```

### Analyze & Test

```bash
cd frontend
flutter analyze
flutter test
```
