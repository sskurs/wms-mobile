# 🔧 Android Build Troubleshooting & Setup Guide

## Issue: Gradle Build Failure

**Error:**
```
WARNING: A restricted method in java.lang.System has been called
FAILURE: Build failed with an exception
```

**Root Cause:** Java 21+ requires explicit native access permissions for Gradle operations.

---

## ✅ Solution Applied

### Step 1: Clean Build
```bash
flutter clean
```
Removes cached build artifacts and forces fresh build.

### Step 2: Update Gradle Properties
**File:** `android/gradle.properties`

**What Changed:**
```properties
# Before
org.gradle.jvmargs=-Xmx8G -XX:MaxMetaspaceSize=4G -XX:ReservedCodeCacheSize=512m -XX:+HeapDumpOnOutOfMemoryError

# After
org.gradle.jvmargs=-Xmx8G -XX:MaxMetaspaceSize=4G -XX:ReservedCodeCacheSize=512m -XX:+HeapDumpOnOutOfMemoryError --enable-native-access=ALL-UNNAMED
```

**Explanation:** Adds `--enable-native-access=ALL-UNNAMED` to allow Gradle to access native libraries without warnings.

### Step 3: Get Dependencies
```bash
flutter pub get
```

### Step 4: Run App
```bash
flutter run
```

---

## 🚀 Building on Different Platforms

### Android Emulator (Most Common)
```bash
flutter run
# or with device specification
flutter run -d emulator-5554
```

### Physical Android Device
1. Enable USB Debugging on device
2. Connect via USB cable
3. Run: `flutter devices` to verify device is listed
4. Run: `flutter run -d <device_id>`

### iOS Simulator
```bash
flutter run -d ios
```

### Chrome (Web)
```bash
flutter run -d chrome
```

### Windows Desktop
```bash
flutter run -d windows
```

---

## 📊 Build Process Overview

**Typical Flow:**
1. `flutter clean` → Remove old artifacts
2. `flutter pub get` → Download dependencies
3. `flutter run` → Build APK and deploy

**Time Estimates:**
- Clean build: 2-5 minutes
- Incremental build (after changes): 30-60 seconds
- Hot reload: 1-2 seconds

---

## 🔍 Debugging Build Issues

### Issue 1: "SDK not found"
**Solution:**
```bash
flutter doctor
```
Verify all SDKs are installed correctly.

### Issue 2: "Gradle timeout"
**Solution:** Increase timeout in `android/gradle.properties`
```properties
org.gradle.daemon.baseDir=.gradle
org.gradle.java.home=C:\Program Files\Android\Android Studio\jbr
```

### Issue 3: "Native access" warnings
**Solution:** Already applied in this project.

### Issue 4: "Build cache corrupted"
**Solution:**
```bash
flutter clean
cd android
./gradlew clean  # or gradlew.bat clean on Windows
cd ..
flutter run
```

---

## ✅ Verification Checklist

After successful build, verify:

- [ ] App starts on emulator/device
- [ ] Login screen displays correctly
- [ ] Text fields are interactive
- [ ] Login button is clickable
- [ ] No yellow/red error overlays
- [ ] Console shows "Application finished" or "Syncing"

---

## 📱 Testing the Login Screen

### Simulate Successful Login
```
Email: admin@wmsapi.com
Password: password123
```

### Expected Behavior
1. Loading dialog appears
2. API call to `/auth/login` is made
3. Token received and stored
4. Success dialog shows
5. Navigates to home screen
6. User name displays in welcome message

### Expected Logs (in console)
```
[HTTP] POST https://dev.wmsapi.propixtech.in/api/auth/login
Request: {"email": "admin@wmsapi.com", "password": "password123"}
Response: 200
Body: {"token": "eyJhbGc...", "user": {...}}
```

---

## 🎯 Next Steps After App Runs

1. **Test Login Flow**
   - Enter valid test credentials
   - Verify success dialog shows
   - Verify home screen loads

2. **Check Network Logs**
   - Look for `[HTTP]` logs in console
   - Verify token is received
   - Verify API response format matches expected

3. **Test Token Persistence**
   - Close app (back button or swipe)
   - Reopen app
   - Should skip login screen (auto-login)
   - Proves token was saved correctly

4. **Test Error Handling**
   - Enter wrong credentials
   - Verify error dialog shows
   - Verify error message is helpful
   - Verify user can retry

---

## 💡 Pro Tips

1. **Use verbose mode for detailed logs:**
   ```bash
   flutter run -v
   ```

2. **Monitor specific logs only:**
   ```bash
   flutter run -v 2>&1 | Select-String "HTTP"
   ```

3. **Run on specific device:**
   ```bash
   flutter devices  # List available devices
   flutter run -d <device_id>
   ```

4. **Hot reload during development:**
   - Make code changes
   - Press `r` in terminal to hot reload
   - Changes appear instantly in app

5. **Full restart for major changes:**
   - Press `R` in terminal to hot restart
   - Better than stopping and rebuilding

---

## 📈 Build Optimization

### For Faster Builds
1. **Increase Gradle memory:**
   ```properties
   org.gradle.jvmargs=-Xmx4G -XX:MaxMetaspaceSize=2G
   ```

2. **Enable parallel builds:**
   ```properties
   org.gradle.parallel=true
   org.gradle.workers.max=4
   ```

3. **Use incremental compilation:**
   Already enabled by default in Flutter.

### For Smaller APK
1. **Target specific architectures:**
   ```bash
   flutter build apk --target-platform android-arm64
   ```

2. **Enable code minification:**
   Done automatically in release builds.

---

## 🚨 Common Issues & Solutions

| Issue | Solution |
|-------|----------|
| App crashes on startup | Check logcat for errors: `flutter logs` |
| Login button doesn't work | Check AuthProvider is provided in main.dart |
| API call fails | Verify baseUrl in app_constants.dart |
| Token not persisted | Check Hive database initialization |
| Slow build times | Run `flutter clean` and `flutter pub cache repair` |

---

## 📚 Related Files

- `android/gradle.properties` - Build configuration
- `android/build.gradle.kts` - Android build settings
- `lib/main.dart` - App entry point with providers
- `lib/screens/login_screen.dart` - Login UI
- `lib/constants/app_constants.dart` - API configuration

---

## ✅ You're Ready!

Your app should now build and run successfully. Next steps:
1. Watch app start in emulator
2. Test login with valid credentials
3. Verify home screen loads
4. Check console for API logs

**Questions?** Check `PHASE_4_TESTING_GUIDE.md` for detailed testing steps.

---

**Last Updated:** November 12, 2025  
**Status:** Ready to run
