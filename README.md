# My First App - Flutter MVVM Architecture

A Flutter application demonstrating the MVVM (Model-View-ViewModel) architectural pattern.

## Project Structure

```
lib/
├── models/           # Data models
│   ├── user.dart
│   └── product.dart
├── views/            # UI components (Widgets)
│   ├── home_view.dart
│   ├── user_list_view.dart
│   └── product_list_view.dart
├── viewmodels/       # Business logic and state management
│   ├── user_viewmodel.dart
│   └── product_viewmodel.dart
├── services/         # API and data services
│   └── api_service.dart
└── main.dart         # Application entry point
```

## Architecture Overview

### MVVM Pattern

- **Model**: Represents the data structure (User, Product)
- **View**: UI components that display data and handle user interactions
- **ViewModel**: Manages the state and business logic, acts as a bridge between Model and View

### Key Features

- State management using Provider
- Separation of concerns
- Clean architecture
- HTTP API integration
- Error handling
- Loading states
- Pull-to-refresh functionality

## Dependencies

- `provider: ^6.1.1` - State management
- `http: ^1.1.0` - HTTP client for API calls
- `flutter_lints: ^3.0.1` - Linting rules

## Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK

### Installation

1. Clone the repository
2. Run `flutter pub get` to install dependencies
3. Run `flutter run` to start the app

## Features

### Users Tab
- Fetches users from JSONPlaceholder API
- Displays user list with name, email, and phone
- Pull-to-refresh functionality
- Error handling with retry option

### Products Tab
- Displays mock product data
- Shows product title, description, and price
- Demonstrates MVVM pattern with local data

## MVVM Implementation

### Model Layer
Models are simple data classes with JSON serialization:
```dart
class User {
  final int id;
  final String name;
  final String email;
  // ...
}
```

### ViewModel Layer
ViewModels extend `ChangeNotifier` and manage state:
```dart
class UserViewModel extends ChangeNotifier {
  List<User> _users = [];
  bool _isLoading = false;

  Future<void> fetchUsers() async {
    // Business logic
    notifyListeners();
  }
}
```

### View Layer
Views use `Consumer` to react to ViewModel changes:
```dart
Consumer<UserViewModel>(
  builder: (context, viewModel, child) {
    // Build UI based on viewModel state
  },
)
```

## License

This project is licensed under the MIT License.
