# Flutter Items App

A clean architecture Flutter application that displays a list of items with search functionality, favorites management, and persistent local storage.

## 🛠️ Technologies Used

- **Language**: Dart
- **Framework**: Flutter
- **State Management**: BLoC (flutter_bloc)
- **Architecture**: Clean Architecture
- **Dependency Injection**: GetIt
- **Local Storage**: SharedPreferences
- **HTTP Client**: http package
- **Utilities**: Equatable for value comparison

## 📱 Features

- ✅ Display list of items with title, favorite toggle, timestamp, and colored tags
- ✅ Search functionality to filter items by title
- ✅ Favorite system with persistent local storage
- ✅ Badge counter showing number of favorited items
- ✅ Pull-to-refresh functionality
- ✅ Clean Architecture with separation of concerns
- ✅ Dependency injection with GetIt
- ✅ Optimized list performance
- ✅ Modern Material Design 3 UI

## 🏗️ Architecture

This project follows Clean Architecture principles with three main layers:

```
├── Domain Layer (Business Logic)
│   ├── Entities
│   ├── Repositories (Contracts)
│   └── Use Cases
├── Data Layer (Data Management)
│   ├── Data Sources
│   ├── Models
│   └── Repository Implementations
└── Presentation Layer (UI)
    ├── BLoC (State Management)
    ├── Screens
    └── Widgets
```

## 🧠 Why BLoC for State Management?

BLoC (Business Logic Component) was chosen as the state management solution for several key reasons:

### ✅ **Separation of Business Logic**
- **Clean Architecture Alignment**: BLoC naturally separates business logic from UI components, perfectly fitting our Clean Architecture approach
- **Testability**: Business logic is isolated in BLoCs, making unit testing straightforward and comprehensive
- **Reusability**: BLoCs can be easily reused across different UI components

### ✅ **Predictable State Flow**
- **Unidirectional Data Flow**: Events flow down, state flows up - making the app behavior predictable and debuggable
- **Immutable States**: All states are immutable, preventing unexpected side effects and making debugging easier
- **Event-Driven**: Clear event-to-state mapping makes it easy to understand what triggers each state change

### ✅ **Scalability & Maintainability**
- **Large App Support**: BLoC scales well with app complexity, handling multiple features and complex state interactions
- **Team Development**: Clear patterns make it easier for multiple developers to work on the same codebase
- **Debugging Tools**: Excellent debugging support with BLoC Inspector and detailed logging

### ✅ **Flutter Integration**
- **Official Support**: Developed by Google's Flutter team, ensuring long-term support and best practices
- **Widget Integration**: Seamless integration with Flutter widgets through `BlocBuilder`, `BlocListener`, and `BlocProvider`
- **Performance**: Efficient rebuilding of only affected widgets when state changes

### ✅ **Project-Specific Benefits**
- **Search Functionality**: Easy to manage search state and filtered results
- **Favorites Management**: Clean handling of favorite toggle actions and persistence
- **Loading States**: Simple management of loading, success, and error states
- **Real-time UI Updates**: Automatic UI updates when favorites change or items are filtered

## 📋 Prerequisites

Before running this project, make sure you have:

- Flutter SDK (>=3.5.0)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- iOS Simulator (for iOS development) or Android Emulator

## 🚀 Installation & Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/AhmedElhenidy/mini_app.git
   cd mini_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

## 📱 How to Use

1. **View Items**: The app automatically loads 15 mock items on startup
2. **Search**: Use the search bar at the top to filter items by title
3. **Toggle Favorites**: Tap the heart icon on any item to add/remove from favorites
4. **View Favorite Count**: Check the badge on the heart icon in the app bar
5. **Refresh**: Pull down on the list to refresh items
6. **Persistence**: Favorite selections are automatically saved and restored

## 🏗️ Build for Production

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## 📁 Project Structure

```
lib/
├── core/
│   └── service_locator.dart           # Dependency injection setup
├── data/
│   ├── datasources/                   # Data source implementations
│   ├── models/                        # Data models
│   └── repositories/                  # Repository implementations
├── domain/
│   ├── entities/                      # Business entities
│   ├── repositories/                  # Repository contracts
│   └── usecases/                      # Business logic
├── presentation/
│   ├── bloc/                          # State management
│   ├── screens/                       # UI screens
│   └── widgets/                       # Reusable widgets
└── main.dart                          # App entry point
```

## 🎯 Key Dependencies

```yaml
dependencies:
  flutter_bloc: ^8.1.3      # State management
  equatable: ^2.0.5         # Value equality
  shared_preferences: ^2.2.2 # Local storage
  http: ^1.1.0              # HTTP requests
  get_it: ^7.6.4            # Dependency injection
```

## 🤝 Contributing

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

**This is a challenge by [Coodesh](https://coodesh.com/)**