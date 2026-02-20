# Quick Start Guide - Schedule App

## Setup Instructions

### 1. Install Dependencies

```bash
cd /Users/mac/Documents/School/IT/schedule_app
flutter pub get
```

### 2. Get Gemini API Key

To use the AI summary features, you need to:

1. Go to [Google AI Studio](https://ai.google.dev/)
2. Click "Get API Key"
3. Create a new API key or use an existing one
4. Copy your API key

### 3. Add API Key to Your App

Open the file: `lib/summary/summary_controller.dart`

Find this line (around line 28):

```dart
String apiKey = 'YOUR_GEMINI_API_KEY_HERE';
```

Replace it with your actual API key:

```dart
String apiKey = 'your_actual_api_key_here';
```

### 4. Run the App

```bash
flutter run
```

Or for a specific device:

```bash
flutter run -d <device_id>
```

## First Time Testing

1. **Splash Screen** (2 seconds)
2. **Authentication Screen**
   - Tap "Sign Up" to create a new account
   - Enter username, email, password
   - Confirm password and tap "Sign Up"

3. **Home Screen** (After Login)
   - You'll see 3 tabs: Agenda, Summary, Profile

4. **Test Agenda Tab**
   - Tap the floating action button (+)
   - Add a task with title, description, priority, and date
   - Tap "Save"

5. **Test Summary Tab**
   - Create at least one agenda for today
   - Tap "Generate Summary" to get AI insights
   - Tap "Get Recommendations" for prioritization advice

6. **Test Profile Tab**
   - Toggle "Dark Mode" to switch themes
   - View your account information
   - Tap "Logout" to sign out

## Available Test Accounts

No pre-configured accounts - create your own during sign-up!

## Key Features to Test

✅ **User Authentication**

- Sign up with email/password
- Auto-login on next app launch
- Logout functionality

✅ **Task Management**

- Create agenda items with priority levels
- Mark tasks as complete/incomplete
- Edit and delete tasks
- View all tasks in organized list

✅ **AI Features**

- Generate daily summaries using Gemini AI
- Get priority recommendations
- View summary history

✅ **Local Storage**

- All data saved offline
- No internet required (except for AI features)
- Data persists between app sessions

✅ **Themes**

- Toggle between light and dark modes
- Theme preference saved locally

## Troubleshooting

### App Won't Build

```bash
flutter clean
flutter pub get
flutter run
```

### Gemini API Not Working

- Verify API key is correct in `summary_controller.dart`
- Check internet connection
- Ensure API key has permission for Gemini API

### Data Not Saving

- Check device storage permissions
- Try `flutter clean` and rebuild

### Theme Not Changing

- Try hot restart: Press `r` in terminal
- Or run `flutter run` again

## File Structure Reference

- **Models**: `lib/models/` - Data structures (User, Agenda, Summary)
- **Views**: `lib/*/[*]_view.dart` - UI screens
- **Controllers**: `lib/*/[*]_controller.dart` - Business logic
- **Services**: `lib/services/` - Storage and API integration
- **Routes**: All defined in `lib/main.dart`

## Available Routes

- `/splash` - Splash screen
- `/auth` - Login/Sign up screen
- `/home` - Main app (Agenda, Summary, Profile)

## Commands

```bash
# Run app
flutter run

# Build APK
flutter build apk

# Run with specific device
flutter run -d <device_id>

# List available devices
flutter devices

# Clean build
flutter clean

# Analyze code
flutter analyze

# Format code
dart format lib/

# Get dependencies
flutter pub get

# Update dependencies
flutter pub upgrade
```

## Performance Optimization (Already Implemented)

✅ Efficient state management with GetX
✅ Local caching of all data
✅ Lazy loading of summaries
✅ Proper disposal of controllers
✅ Optimized widget rebuilds with Obx

## Security Considerations

⚠️ **Production Notes**:

- Passwords are stored locally (consider hashing in production)
- API keys should not be hardcoded (use environment variables)
- Add HTTPS for any future API calls
- Implement proper authentication tokens
- Add biometric authentication for security

## Support Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [GetX Documentation](https://github.com/jonataslaw/getx)
- [Google Gemini API](https://ai.google.dev/docs)
- [LiteStorage Package](https://pub.dev/packages/lite_storage)

---

## Quick Checklist Before First Run

- [ ] Gemini API key obtained
- [ ] API key added to `summary_controller.dart`
- [ ] `flutter pub get` completed
- [ ] Device connected or emulator running
- [ ] Run `flutter run`
- [ ] Test sign up and create first agenda
- [ ] Test AI summary generation

Enjoy your Schedule App! 📅✨
