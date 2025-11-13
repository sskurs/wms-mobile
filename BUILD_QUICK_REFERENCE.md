# ⚡ Build & Run Quick Reference

## What Just Happened

1. ✅ Cleaned old build files
2. ✅ Fixed Gradle native access warning
3. ✅ Got all dependencies
4. ✅ Started app build (in progress...)

---

## Build Status

**What's Currently Happening:**
- Downloading Flutter SDKs for multiple platforms
- Compiling Dart code
- Building Android APK

**Expected Time:** 3-5 minutes on first build

---

## 🎯 What To Expect When It Finishes

### Success Message
```
✓ Built build/app/outputs/flutter-apk/app-debug.apk
...
Application finished with exit code 0
Syncing files to device...
...
The application will be started...
```

### Then You'll See
- App icon appears on emulator
- Login screen loads
- Ready to test!

---

## 🧪 After App Starts: Quick Test

1. **See login screen?** ✓ App built successfully
2. **Enter test email:** `admin@wmsapi.com`
3. **Enter test password:** `password123` (or your test password)
4. **Tap Login button**
5. **See loading dialog?** ✓ API call in progress
6. **See success dialog?** ✓ Backend connected!
7. **See home screen?** ✓ Everything working!

---

## 📊 Next: Stop Build & Troubleshoot (If Needed)

If build takes >10 minutes or shows errors:

**In Terminal:**
1. Press `Ctrl+C` to stop
2. Run: `flutter clean`
3. Run: `flutter pub get`
4. Run: `flutter run` again

---

## 💬 Common Build Messages (Don't Panic!)

**Message:** "Downloading X SDK..."
- **Meaning:** Normal - first time setup
- **Action:** Wait, let it download

**Message:** "Building with gradle..."
- **Meaning:** Compiling Java/Kotlin code
- **Action:** Wait, this takes 1-2 min

**Message:** "Syncing files to device..."
- **Meaning:** Transferring APK to emulator
- **Action:** Wait, almost done

**Message:** "Application will be started..."
- **Meaning:** About to see app
- **Action:** Look at emulator screen

---

## 🎮 Once App Starts

### Available Options
- **`r`** = Hot reload (fast, code changes only)
- **`R`** = Hot restart (slow, rebuilds everything)
- **`q`** = Quit app and return to terminal
- **`w`** = Toggle debug widget tree
- **`p`** = Toggle performance overlay

### Try This
1. App is running
2. Press `r` in terminal
3. App reloads instantly
4. Changes apply without rebuilding

---

## 📱 Emulator Controls (If No Auto-Launch)

If app doesn't auto-launch on emulator:

1. **List devices:**
   ```bash
   flutter devices
   ```

2. **See available emulator?**
   If yes: `flutter run -d <device-id>`
   If no: Open Android Studio → Run emulator → Try again

---

## ✅ Build Complete? Next Steps

### Immediate (Right Now)
1. Test login with valid credentials
2. Check console for `[HTTP]` logs
3. Verify home screen loads

### Soon (This Week)
1. Test error handling (wrong password)
2. Test token persistence (close & reopen)
3. Test logout functionality

### Later (Next Week)
1. Connect HomeScreen to inventory API
2. Implement real data display
3. Add more screens and features

---

## 🔗 Important Files

| File | Purpose |
|------|---------|
| `lib/main.dart` | App entry point |
| `lib/screens/login_screen.dart` | Login UI + AuthProvider |
| `lib/constants/app_constants.dart` | API URL configuration |
| `android/gradle.properties` | Build settings |

---

## 📞 Need Help?

**Build stuck?** → Check `BUILD_TROUBLESHOOTING.md`  
**Testing help?** → Read `BACKEND_TESTING_GUIDE.md`  
**API questions?** → See `BACKEND_INTEGRATION_GUIDE.md`  
**Quick overview?** → Open `PHASE_4_QUICK_START.md`

---

**Status:** Building... (Sit back, it's downloading SDKs)  
**Next Action:** Wait for "Application will be started" message  
**Then:** Test login with your credentials!
