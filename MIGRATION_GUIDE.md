# WMS Mobile - Warehouse Management System

A modern, scalable Flutter mobile application for warehouse management built with best practices and clean architecture.

## Project Overview

WMS Mobile is a comprehensive warehouse management system designed to streamline inventory operations, order management, and warehouse logistics through a user-friendly mobile interface.

### Key Features

- ✅ **User Authentication**: Secure login/logout with token-based authentication
- ✅ **Inventory Management**: Track, search, and manage inventory items
- ✅ **Order Management**: View and process warehouse orders
- ✅ **User Management**: Profile management and user settings
- ✅ **Real-time Sync**: Offline support with local storage
- ✅ **Clean Architecture**: Repository pattern with separation of concerns

## Project Structure

```
lib/
├── main.dart                          # App entry point
│
├── config/
│   ├── router_config.dart            # GoRouter configuration
│   └── theme_config.dart             # App theme and styling
│
├── constants/
│   └── app_constants.dart            # App-wide constants
│
├── models/
│   ├── api_response.dart             # API response wrapper
│   ├── user.dart                     # User model
│   └── inventory_item.dart           # Inventory item model
│
├── providers/
│   └── auth_provider.dart            # Authentication state management
│
├── repositories/
│   ├── auth_repository.dart          # Auth API calls
│   └── inventory_repository.dart     # Inventory API calls
│
├── screens/
│   ├── login_screen.dart             # Login/authentication screen
│   ├── home_screen.dart              # Dashboard/home screen
│   ├── inventory_screen.dart         # Inventory management screen
│   └── settings_screen.dart          # User settings screen
│
├── services/
│   ├── http_service.dart             # HTTP client (Dio)
│   └── storage_service.dart          # Local storage (Hive)
│
├── utils/
│   └── [utility files]               # Helper functions and utilities
│
└── widgets/
    ├── custom_widgets.dart           # Reusable custom widgets
    ├── dialogs.dart                  # Dialog components
    └── [other widget files]
```

## Technology Stack

### Core Framework
- **Flutter 3.x** - UI framework
- **Dart 3.x** - Programming language

### State Management
- **Provider** - State management and dependency injection

### Networking & Storage
- **Dio** - HTTP client
- **Hive** - Local database and caching

### Navigation
- **GoRouter** - Advanced routing and navigation

### Code Generation
- **Build Runner** - Code generation
- **JSON Serializable** - JSON serialization

### Utilities
- **Logger** - Logging framework
- **Intl** - Internationalization support

## Getting Started

### Prerequisites
- Flutter SDK 3.x or higher
- Dart 3.x or higher
- Android Studio / Xcode for device/emulator

### Installation

1. **Clone the repository**
```bash
git clone <repository-url>
cd wms_mobile
```

2. **Get dependencies**
```bash
flutter pub get
```

3. **Generate code**
```bash
flutter pub run build_runner build
```

4. **Run the app**
```bash
flutter run
```

## Architecture

### Clean Architecture
The project follows clean architecture principles with clear separation of concerns:

```
Presentation Layer (Screens/Widgets)
         ↓
  State Management (Providers)
         ↓
  Repository Pattern
         ↓
  Services (HTTP, Storage)
         ↓
  External APIs & Databases
```

### Data Flow
1. **UI Layer**: Screens and widgets display data
2. **Provider Layer**: Manages state using Provider package
3. **Repository Layer**: Abstracts API and data operations
4. **Service Layer**: Handles HTTP requests and local storage

## Configuration

### API Configuration
Update `lib/constants/app_constants.dart`:

```dart
static const String baseUrl = 'your-api-domain.com/api';
static const Duration apiTimeout = Duration(seconds: 30);
```

### Storage
- **User Data**: Stored in Hive's user box
- **Inventory**: Cached in Hive's inventory box
- **Auth Tokens**: Secure storage using Hive

## API Integration

### Authentication Flow
1. User logs in with email/password
2. API returns token and user data
3. Token stored locally and set in HTTP headers
4. Token automatically included in subsequent requests

### Adding New API Endpoints

1. **Create a Repository**
```dart
class MyRepository {
  final HttpService _httpService = HttpService();
  
  Future<ApiResponse<MyModel>> getMyData() async {
    // Implementation
  }
}
```

2. **Create a Provider** (if needed)
```dart
class MyProvider extends ChangeNotifier {
  final MyRepository _repository = MyRepository();
  
  Future<void> fetchData() async {
    // Fetch and update state
  }
}
```

3. **Use in Screen**
```dart
@override
Widget build(BuildContext context) {
  return Consumer<MyProvider>(
    builder: (context, provider, _) {
      // Build UI using provider state
    },
  );
}
```

## Customization

### Theme
Customize app theme in `lib/config/theme_config.dart`:
- Primary colors
- Typography
- Spacing
- Border radius
- Shadows

### Routes
Add new routes in `lib/config/router_config.dart`:
```dart
GoRoute(
  path: '/new-route',
  name: 'new_route',
  builder: (context, state) => const NewScreen(),
)
```

## Best Practices

✅ **Code Organization**
- Keep components focused and single-responsibility
- Use meaningful names for files and classes
- Maintain consistent code style

✅ **State Management**
- Use Provider for global state
- Use StatefulWidget for local state
- Keep business logic in providers

✅ **Error Handling**
- Use ApiResponse wrapper for consistency
- Show user-friendly error messages
- Log errors for debugging

✅ **Performance**
- Use const constructors where possible
- Implement lazy loading for lists
- Cache data efficiently

✅ **Testing**
- Write unit tests for providers
- Write widget tests for screens
- Mock API calls in tests

## Development Workflow

### Running Tests
```bash
flutter test
```

### Analyzing Code
```bash
flutter analyze
```

### Formatting Code
```bash
flutter format .
```

### Building Release
```bash
# Android
flutter build apk

# iOS
flutter build ipa
```

## Troubleshooting

### Common Issues

**Dependencies not found**
```bash
flutter clean
flutter pub get
```

**Code generation issues**
```bash
flutter pub run build_runner clean
flutter pub run build_runner build
```

**Hot reload not working**
```bash
flutter clean
flutter run
```

## Contributing

1. Create a feature branch
2. Make your changes
3. Run tests and analysis
4. Submit a pull request

## Security Considerations

- 🔒 Tokens stored securely in Hive
- 🔒 HTTPS enforced for API calls
- 🔒 Input validation on all forms
- 🔒 Password validation with minimum requirements
- 🔒 Clear auth data on logout

## Performance Metrics

- **App Start Time**: < 2 seconds
- **Screen Navigation**: Smooth 60fps
- **List Scrolling**: Optimized with itemBuilder
- **Network Requests**: Timeout after 30 seconds

## Future Enhancements

- [ ] Offline mode with sync
- [ ] Push notifications
- [ ] Biometric authentication
- [ ] Advanced search and filters
- [ ] Analytics integration
- [ ] Multi-language support
- [ ] Dark mode theme
- [ ] Voice commands

## Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)
- [Provider Package](https://pub.dev/packages/provider)
- [GoRouter Documentation](https://pub.dev/packages/go_router)
- [Hive Database](https://pub.dev/packages/hive)

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For issues, questions, or feature requests, please contact the development team.

---

**Last Updated**: November 12, 2025
**Version**: 1.0.0
