# Telemedicine App

A Flutter-based Telemedicine application built with Feature-First Clean Architecture, Provider, Firebase, and Agora.

## Tech Stack
- **Framework:** Flutter
- **Architecture:** Feature-First Clean Architecture
- **State Management:** Provider
- **Backend:** Firebase (Auth, Firestore, Storage)
- **Video/Audio:** Agora SDK

## Project Structure
- `lib/core`: Core utilities, shared components, and error handling.
- `lib/features`: Contains all application features.
    - `lib/features/[feature_name]/data`: Data layer (Models, Repositories implementations, Data sources).
    - `lib/features/[feature_name]/domain`: Domain layer (Entities, Use cases, Repository interfaces).
    - `lib/features/[feature_name]/presentation`: Presentation layer (Pages, Providers, Widgets).

## Getting Started
1. Clone the repository.
2. Run `flutter pub get`.
3. Configure Firebase for Android and iOS.
4. Add Agora App ID in the configuration.
5. Run the app using `flutter run`.
