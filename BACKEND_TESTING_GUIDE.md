# 🧪 Backend Integration Testing Guide

## Overview

Your WMS Mobile app is now configured to connect to your backend API at:
```
https://dev.wmsapi.propixtech.in/api
```

This guide walks you through testing the integration step-by-step.

---

## ✅ Pre-Flight Checklist

Before testing, verify:

- [ ] Backend API is running and accessible
- [ ] Database is initialized with test data
- [ ] Test user account exists in your database
- [ ] HTTPS certificate is valid (or SSL verification disabled for dev)
- [ ] CORS is enabled if testing from web
- [ ] API endpoints match the expected format

---

## 🧪 Testing Steps

### Step 1: Build and Run the App

```bash
# Terminal 1: Run Flutter app
cd d:/deploy/catalystp2/wms_mobile
flutter pub get
flutter run
```

The app will start on Android emulator, iOS simulator, or physical device.

---

### Step 2: Test Login Screen

1. **On the login screen:**
   - Email field: Enter valid test email (e.g., `admin@wmsapi.com`)
   - Password field: Enter valid test password
   - Tap **Login** button

2. **Expected behavior (Success):**
   - Loading spinner appears
   - "Login Successful" dialog shows
   - Automatically navigates to Home Screen
   - User data displays

3. **Expected behavior (Failure):**
   - Loading spinner appears
   - "Login Failed" error dialog shows
   - Error message displays (e.g., "Invalid credentials")
   - User stays on login screen

---

### Step 3: Monitor Network Traffic

Check the console output for API logs:

#### Success Response (200/201):
```
[HTTP] POST https://dev.wmsapi.propixtech.in/api/auth/login
Request: {"email": "admin@wmsapi.com", "password": "password123"}
Response: 200
Body: {"token": "eyJhbGc...", "user": {...}}
```

#### Error Response (400+):
```
[HTTP] POST https://dev.wmsapi.propixtech.in/api/auth/login
Request: {"email": "admin@wmsapi.com", "password": "wrong"}
Response: 401
Body: {"message": "Invalid credentials"}
```

---

### Step 4: Verify Token Storage

After successful login, token should be stored locally:

**File:** `lib/services/storage_service.dart`
**Storage:** Hive database (local)

The token persists even after app restart - verify by:
1. Login successfully
2. Close and reopen the app
3. Should go directly to home screen (no login prompt)

---

### Step 5: Test Navigation

After login, verify:

1. **Home Screen** loads with:
   - Welcome message with user name
   - 4 quick action cards (Inventory, Orders, Reports, Users)
   - Settings button in top right

2. **Tap Inventory** → Goes to inventory screen
3. **Tap Settings** → Goes to settings screen
4. **Tap Logout** → Goes back to login screen and clears token

---

### Step 6: Detailed Testing Checklist

#### Login Screen Tests
- [ ] Valid credentials → Login succeeds
- [ ] Invalid email → Shows validation error
- [ ] Invalid password → Shows validation error
- [ ] Wrong credentials → Shows error dialog
- [ ] Network timeout → Shows timeout error
- [ ] Server error (500) → Shows error dialog

#### Token Handling Tests
- [ ] Token saved after login
- [ ] Token sent in Authorization header for next request
- [ ] Token cleared on logout
- [ ] App restarts with saved token (auto-login)

#### Navigation Tests
- [ ] Login → Home works
- [ ] Home → Inventory works
- [ ] Home → Settings works
- [ ] Logout → Login works
- [ ] Back button handling correct

#### API Integration Tests
- [ ] Request has correct headers (Content-Type, Authorization)
- [ ] Request data formatted correctly (JSON)
- [ ] Response parsed correctly
- [ ] Error responses handled gracefully
- [ ] Timeout handled properly (>30 sec)

---

## 🔍 Debugging Tips

### Enable HTTP Logging

Edit `lib/services/http_service.dart`:

```dart
void _initializeDio() {
  // ... existing code ...
  
  // Enable detailed logging
  _dio.interceptors.add(
    LoggingInterceptor(
      responseBody: true,
      requestBody: true,
      requestHeader: true,
    ),
  );
}
```

Then rebuild: `flutter run`

### View Stored Data

Check what's saved locally after login:

**File:** `lib/services/storage_service.dart`

```dart
// Add this method to StorageService
Future<void> printStoredData() async {
  final userBox = Hive.box('users');
  print('Stored User Data: ${userBox.toMap()}');
}
```

### Check Network in DevTools

Open Flutter DevTools:
```bash
flutter pub global activate devtools
flutter devtools
```

Then open `http://localhost:9100` in browser to monitor network calls.

---

## 🚨 Common Issues & Solutions

### Issue 1: "Connection Refused"
**Cause:** Backend API not running or wrong URL  
**Solution:**
- Verify backend is running: `https://dev.wmsapi.propixtech.in/api/health`
- Check URL in `lib/constants/app_constants.dart`
- Check firewall/network settings

### Issue 2: "Invalid Credentials"
**Cause:** Wrong email or password  
**Solution:**
- Verify test account exists in database
- Check email/password spelling
- Ask backend team for valid test credentials

### Issue 3: "SSL Certificate Error"
**Cause:** HTTPS certificate not trusted  
**Solution:**
- For dev: Disable SSL verification in `http_service.dart`:
  ```dart
  _dio.httpClientAdapter = HttpClientAdapter()
    ..onHttpClientCreate = (client) {
      client.badCertificateCallback = (cert, host, port) => true;
      return client;
    };
  ```
- For production: Use valid certificate

### Issue 4: "Token Not Sent in Requests"
**Cause:** AuthProvider not initialized  
**Solution:**
- Check `lib/main.dart` has `MultiProvider` with `AuthProvider`
- Verify `initialize()` is called on provider startup
- Check `setAuthToken()` is called after login

### Issue 5: "CORS Error" (Web only)
**Cause:** Backend doesn't allow cross-origin requests  
**Solution:**
- Backend must have CORS headers: `Access-Control-Allow-Origin: *`
- Add allowed headers: `Content-Type`, `Authorization`

---

## 📊 Validation Checklist

After successful login, verify all components:

| Component | Status | Notes |
|-----------|--------|-------|
| API reachable | ✓ | Check in console logs |
| Login endpoint | ✓ | Should return 200 with token |
| Token stored | ✓ | Check Hive database |
| Token in header | ✓ | Check Authorization header in logs |
| User data parsed | ✓ | Should show in home screen |
| Navigation works | ✓ | Can move between screens |
| Logout clears token | ✓ | Token removed from storage |

---

## 🚀 Next Steps

After successful backend integration:

1. **Implement HomeScreen API** 
   - Fetch dashboard data from `/dashboard` or similar
   - Display real metrics and charts

2. **Implement InventoryScreen API**
   - Fetch items from `/inventory`
   - Add pagination and search
   - Implement CRUD operations

3. **Add Error Handling**
   - Handle specific HTTP status codes
   - Implement retry logic
   - Show appropriate user messages

4. **Add Unit Tests**
   - Mock API responses
   - Test provider state changes
   - Test error scenarios

5. **Performance Optimization**
   - Cache responses
   - Implement pagination
   - Add loading states

---

## 📚 Related Documentation

- `BACKEND_INTEGRATION_GUIDE.md` - API endpoints and expected responses
- `lib/constants/app_constants.dart` - Configuration
- `lib/services/http_service.dart` - HTTP client
- `lib/providers/auth_provider.dart` - Authentication state
- `lib/screens/login_screen.dart` - Login UI

---

**Status:** ✅ Backend integration configuration complete  
**Date Updated:** November 12, 2025  
**Next Task:** Run app and test login with real credentials
