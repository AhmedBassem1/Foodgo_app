# FoodGo App

A mobile application built with Flutter, following Clean Architecture principles to keep the codebase scalable, testable, and maintainable.  
The app is currently in active development, with core modules being implemented and refined.

## Project Status

**Under Development**  
This project is not feature-complete yet. Current functionality is focused on foundational flows and architecture setup, while additional features are planned for upcoming iterations.

## Features

### Current

- Structured project based on Clean Architecture
- State management using Cubit (Bloc)
- API layer integration using Dio
- Reusable and modular code organization

### Planned

- User authentication and session management
- Expanded API-driven screens and business flows
- Improved error handling and offline support
- Unit, widget, and integration test coverage
- Performance and UX refinements

## Tech Stack

- **Flutter** - Cross-platform UI toolkit
- **Cubit (Bloc)** - Predictable state management
- **Dio** - HTTP client for API communication
- **Clean Architecture** - Layered architecture for separation of concerns

## Architecture Overview

This project follows a layered Clean Architecture approach:

- **Presentation Layer**
  - Contains UI components, pages, Cubits, and state classes
  - Handles user interaction and renders state updates
- **Domain Layer**
  - Contains business logic, entities, and use cases
  - Defines contracts (repositories) independent of external frameworks
- **Data Layer**
  - Contains repository implementations, remote/local data sources, and models
  - Handles API communication and data mapping

This separation ensures that business logic remains independent from UI and external dependencies.

## Folder Structure

Example structure (may evolve as the project grows):

```bash
lib/
  core/
    error/
    network/
    utils/
  features/
    feature_name/
      presentation/
        cubit/
        pages/
        widgets/
      domain/
        entities/
        repositories/
        usecases/
      data/
        datasources/
        models/
        repositories/
  injection_container.dart
  main.dart
```

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- Dart SDK (included with Flutter)
- Android Studio or VS Code with Flutter extensions
- A connected device or emulator

### Installation

```bash
git clone <your-repository-url>
cd foodgo_app
flutter pub get
```

### Run the App

```bash
flutter run
```

### Build (Optional)

```bash
flutter build apk --release
```

## Future Improvements

- Finalize remaining core feature modules
- Add comprehensive testing strategy across layers
- Introduce CI/CD pipeline for automated checks and deployments
- Improve app observability (logging, monitoring, crash reporting)
- Enhance UI consistency and accessibility

## Screenshots

> Add screenshots as features are completed.

| Screen | Preview |
|--------|---------|
| Home | _Coming Soon_ |
| Feature Flow | _Coming Soon_ |
| Detail Screen | _Coming Soon_ |

## Contributing

Contributions, suggestions, and feedback are welcome.

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/your-feature-name`)
3. Commit your changes (`git commit -m "Add your message"`)
4. Push to your branch (`git push origin feature/your-feature-name`)
5. Open a Pull Request

Please keep changes aligned with the project's architecture and coding conventions.

## License

This project is currently unlicensed.  
You can add a license (for example, MIT) once the project is ready for public distribution.
