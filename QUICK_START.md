# WMS Mobile - Quick Start Guide

## File Structure Overview

```
✅ Core Application
├── main.dart - Entry point with initialization
├── pubspec.yaml - Dependencies and configuration

✅ Configuration (lib/config/)
├── router_config.dart - All app routes (GoRouter)
├── theme_config.dart - Colors, typography, spacing

✅ Constants (lib/constants/)
├── app_constants.dart - API URLs, storage keys

✅ Data Models (lib/models/)
├── api_response.dart - Generic API response wrapper
├── user.dart - User data model
├── inventory_item.dart - Inventory item model

✅ State Management (lib/providers/)
├── auth_provider.dart - Authentication state and logic

✅ API Integration (lib/repositories/)
├── auth_repository.dart - Auth API calls
├── inventory_repository.dart - Inventory API calls

✅ Services (lib/services/)
├── http_service.dart - Dio HTTP client with interceptors
├── storage_service.dart - Hive local storage

✅ UI Screens (lib/screens/)
├── login_screen.dart - Login/authentication
├── home_screen.dart - Dashboard with quick actions
├── inventory_screen.dart - Inventory list
├── settings_screen.dart - User settings

✅ Reusable Widgets (lib/widgets/)
├── custom_widgets.dart - CustomButton, CustomTextField, EmptyState, etc.
├── dialogs.dart - LoadingDialog, ErrorDialog, SuccessDialog
```

## Common Tasks

### 1. Add a New Screen

```dart
// 1. Create file: lib/screens/my_screen.dart
import 'package:flutter/material.dart';

class MyScreen extends StatelessWidget {
  const MyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Screen')),
      body: const Center(child: Text('Content')),
    );
  }
}

// 2. Add route to lib/config/router_config.dart
GoRoute(
  path: '/my-route',
  name: 'my_route',
  builder: (context, state) => const MyScreen(),
),

// 3. Navigate from another screen
context.push('/my-route');  // or context.go('/my-route');
```

### 2. Add a New API Endpoint

```dart
// 1. Create repository in lib/repositories/my_repository.dart
class MyRepository {
  final HttpService _httpService = HttpService();

  Future<ApiResponse<MyData>> getMyData() async {
    try {
      final response = await _httpService.get('/my-endpoint');
      if (response.statusCode == 200) {
        return ApiResponse.success(
          data: MyData.fromJson(response.data),
          message: 'Success',
        );
      }
      return ApiResponse.error(message: 'Failed');
    } catch (e) {
      return ApiResponse.error(message: 'Error: $e');
    }
  }
}

// 2. Use in provider or screen
final repository = MyRepository();
final result = await repository.getMyData();

if (result.success) {
  // Handle success
  final data = result.data;
} else {
  // Handle error
  print(result.message);
}
```

### 3. Use Custom Widgets

```dart
// Custom Button
CustomButton(
  text: 'Click Me',
  onPressed: () => print('Pressed'),
  isLoading: false,
)

// Custom Text Field
CustomTextField(
  label: 'Name',
  controller: nameController,
  validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
)

// Loading Dialog
await LoadingDialog.show(context, message: 'Logging in...');
// Later...
LoadingDialog.hide(context);

// Error Dialog
await ErrorDialog.show(
  context,
  title: 'Error',
  message: 'Something went wrong',
  onRetry: () => retryFunction(),
);

// Empty State
EmptyState(
  icon: Icons.inventory_2,
  title: 'No items',
  message: 'Start by adding an item',
  onRetry: () => refreshList(),
)
```

### 4. Store and Retrieve Data Locally

```dart
final storage = StorageService();

// Save user data
await storage.saveUser('user_key', userData);

// Get user data
final userData = storage.getUser('user_key');

// Clear specific data
await storage.clearUser('user_key');

// Clear all data
await storage.clearAll();

// Cache operations
await storage.saveCache('my_cache', data);
final cachedData = storage.getCache('my_cache');
```

### 5. Handle Authentication

```dart
// Login
final loginResult = await authRepository.login(
  email: 'user@example.com',
  password: 'password123',
);

if (loginResult.success) {
  // Save token and user
  // Navigate to home
  context.go('/home');
} else {
  // Show error
  await ErrorDialog.show(context, message: loginResult.message);
}

// Logout
await authRepository.logout();
context.go('/login');
```

### 6. Make API Calls with Authentication

The HTTP service automatically includes the authorization token in all requests:

```dart
// Token is set automatically via AuthProvider
// All subsequent requests will have: Authorization: Bearer <token>

final response = await httpService.get('/protected-endpoint');
```

## Key Classes and Their Purposes

| Class | Purpose | Location |
|-------|---------|----------|
| `ApiResponse<T>` | Wrapper for API responses with success/error handling | `models/api_response.dart` |
| `AuthProvider` | Manages auth state, login, logout, token | `providers/auth_provider.dart` |
| `AuthRepository` | Handles all auth API calls | `repositories/auth_repository.dart` |
| `HttpService` | Singleton HTTP client with interceptors | `services/http_service.dart` |
| `StorageService` | Singleton local storage using Hive | `services/storage_service.dart` |
| `ThemeConfig` | App-wide theme, colors, typography | `config/theme_config.dart` |
| `CustomButton` | Reusable button widget | `widgets/custom_widgets.dart` |
| `CustomTextField` | Reusable text field with validation | `widgets/custom_widgets.dart` |

## Environment Variables

Create a `.env` file for sensitive data (not committed to git):

```env
API_BASE_URL=https://api.example.com
API_TIMEOUT=30
```

Load in main.dart:
```dart
// dotenv.load();
// var apiUrl = dotenv.env['API_BASE_URL'];
```

## Debugging Tips

### 1. Enable Debug Logging
```dart
// In http_service.dart interceptor
_logger.d('${options.method} ${options.path}');
_logger.e('Error: ${error.message}');
```

### 2. Check Local Storage
```dart
// Print stored data
final userBox = Hive.box('users');
print(userBox.toMap());
```

### 3. Widget Inspector
```
Press 'w' in terminal while app is running
Or use DevTools -> Inspector tab
```

### 4. Network Inspector
```
Use Dio's logging interceptor
Check Charles or Fiddler for real HTTP traffic
```

## Common Patterns

### Pattern 1: Loading + Success + Error States
```dart
Consumer<MyProvider>(
  builder: (context, provider, _) {
    if (provider.isLoading) {
      return const LoadingState();
    }
    
    if (provider.error != null) {
      return ErrorState(
        message: provider.error!,
        onRetry: () => provider.retry(),
      );
    }
    
    return ListView.builder(
      itemCount: provider.items.length,
      itemBuilder: (context, index) => ItemTile(provider.items[index]),
    );
  },
)
```

### Pattern 2: Form Validation
```dart
final _formKey = GlobalKey<FormState>();

Form(
  key: _formKey,
  child: Column(
    children: [
      CustomTextField(
        label: 'Email',
        validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
      ),
      CustomButton(
        text: 'Submit',
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            // Submit form
          }
        },
      ),
    ],
  ),
)
```

### Pattern 3: List with Pagination
```dart
Future<void> loadMore() async {
  _page++;
  final response = await repository.getItems(page: _page);
  if (response.success) {
    setState(() {
      items.addAll(response.data!);
    });
  }
}
```

## Performance Tips

✅ Use `const` constructors for all widgets
✅ Use `ListView.builder` for large lists
✅ Cache API responses in local storage
✅ Implement image caching
✅ Lazy load data with pagination
✅ Use `SingleChildScrollView` wisely

## Testing Example

```dart
void main() {
  testWidgets('Login screen displays', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.byType(CustomTextField), findsWidgets);
  });
}
```

## Resources

- Check `MIGRATION_GUIDE.md` for detailed architecture info
- Review `pubspec.yaml` for all dependencies
- Check `lib/config/router_config.dart` for all available routes
- Review `lib/constants/app_constants.dart` for all constants

---

**Need Help?** Check the code comments and function documentation!
