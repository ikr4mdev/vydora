# VYDORA

**Your privacy. Your space.**

VYDORA is a privacy-focused mobile vault application built with Flutter for Android and iOS. It aims to provide a private and organized space for managing personal files, including photos, videos, and other content, alongside a private in-app browsing experience.

The application is currently under development, with its core interface, biometric authentication flow, media browsing interfaces, and private browser being built incrementally.

## Features

- **Biometric Authentication:** Biometric authentication flow.
- **PIN Security:** PIN creation and setup flow (still under development).
- **Photo Gallery:** Photo browsing interface with timeline grouping, selection, and full-screen viewing.
- **Video Gallery:** Video listing, sorting, selection, and playback controls.
- **Private Browser:** In-app web browsing with tab management and navigation.
- **Bookmarks:** Bookmark management interface.
- **Home Dashboard:** Storage overview and recent files interface.

> **Development Note:** Features currently use mock data for development and UI testing. Database persistence, API integration, and actual media import and storage are not yet implemented. PIN functionality is still being refined and has not yet been tested on a physical device.

## Tech Stack

- **Framework:** Flutter
- **Language:** Dart
- **Platforms:** Android and iOS
- **Architecture:** Clean Architecture principles
- **State Management:** BLoC / Cubit
- **Dependency Injection:** GetIt
- **Local Database:** Drift / SQLite (initial setup)
- **Authentication:** Local Auth
- **WebView:** Flutter InAppWebView
- **Video Playback:** Video Player
- **UI & Icons:** Material UI, Phosphor Icons
- **Image Handling:** Cached Network Image, Flutter SVG
- **Testing:** Flutter Test, Mocktail

## Project Structure

```text
lib/
├── app/
│   ├── config/
│   ├── di/
│   └── theme/
│
├── core/
│   ├── database/
│   ├── usecases/
│   ├── utils/
│   └── widgets/
│
└── features/
    ├── browser/
    ├── home/
    ├── onboarding/
    ├── photos/
    ├── splash/
    └── videos/

test/
```

The project follows a feature-based structure with Clean Architecture principles, using BLoC/Cubit for state management and GetIt for dependency injection.

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or Xcode
- An Android or iOS device/emulator

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/ikr4mdev/vydora.git
   ```

2. Navigate to the project directory:

   ```bash
   cd vydora
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Run the application:

   ```bash
   flutter run
   ```

## License

All rights reserved.
