# WMS Mobile - Reference Card

## Quick Navigation

### 📱 Routes
```
/login          → LoginScreen
/home           → HomeScreen  
/inventory      → InventoryScreen
/settings       → SettingsScreen
```

### 📦 Key Classes

```
HttpService()       → Singleton HTTP client
StorageService()    → Singleton local storage
AuthProvider        → Auth state (use with Provider)
AuthRepository      → Auth API calls
InventoryRepository → Inventory API calls
```

### 🎨 Colors
```
primaryColor:     #1e40af
accentColor:      #06b6d4
successColor:     #10b981
warningColor:     #f59e0b
errorColor:       #ef4444
```

### 📐 Spacing
```
xs: 4px    sm: 8px    md: 16px    lg: 24px    xl: 32px
```

---

## Common Code Snippets

### Navigate to Screen
```dart
context.push('/inventory');
context.go('/home');
```

### Show Dialog
```dart
await LoadingDialog.show(context);
await ErrorDialog.show(context, message: 'Error message');
await SuccessDialog.show(context, message: 'Success!');
```

### API Call
```dart
final repo = InventoryRepository();
final result = await repo.getItems();
if (result.success) {
  print(result.data);
}
```

### Store Data
```dart
final storage = StorageService();
await storage.saveUser('key', data);
```

### Custom Button
```dart
CustomButton(
  text: 'Click',
  onPressed: () {},
  isLoading: false,
)
```

---

## File Locations

| Task | File |
|------|------|
| Add new route | `lib/config/router_config.dart` |
| Change theme | `lib/config/theme_config.dart` |
| Update API URL | `lib/constants/app_constants.dart` |
| Add state | Create in `lib/providers/` |
| Add API endpoint | `lib/repositories/` |
| New screen | `lib/screens/` |
| Reusable widget | `lib/widgets/` |

---

## Checklist: Adding New Feature

- [ ] Create screen in `lib/screens/`
- [ ] Add route in `router_config.dart`
- [ ] Create repository if API call needed
- [ ] Create provider if state needed
- [ ] Use reusable widgets from `widgets/`
- [ ] Add error handling
- [ ] Test on device
- [ ] Update docs

---

## Build Commands

```bash
# Get dependencies
flutter pub get

# Generate code
flutter pub run build_runner build

# Run app
flutter run

# Clean build
flutter clean && flutter pub get

# Analyze code
flutter analyze

# Format code
flutter format .
```

---

## Debugging

```bash
# Hot reload
Press 'r'

# Restart app
Press 'R'

# Inspect widgets
Press 'w'

# Show grid
Press 'g'
```

---

## Dependency Versions

| Package | Version |
|---------|---------|
| Flutter | 3.x+ |
| Dart | 3.x+ |
| Provider | 6.1.5+1 |
| Dio | 5.3.0 |
| GoRouter | 13.0.0 |
| Hive | 2.2.3 |
| Logger | 2.1.0 |
| Intl | 0.19.0 |

---

## Performance Tips

✅ Use `const` constructor
✅ Use `ListView.builder` for lists
✅ Cache API responses
✅ Lazy load images
✅ Use `SingleChildScrollView` wisely

---

## Remember

1. Always handle errors with ApiResponse
2. Use validation on all forms
3. Implement loading states
4. Cache frequently used data
5. Log important operations
6. Test on real device
7. Update docs when adding features

---

*Keep this handy while developing!*
