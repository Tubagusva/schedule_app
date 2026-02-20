# Schedule App - Complete Documentation

A modern Flutter application for managing daily tasks and agendas with AI-powered summaries, local storage, and user authentication.

## Features Implemented

### 1. **CRUD Agenda (Main Feature)**

- ✅ **Create**: Add new agenda items with title, description, priority (low/medium/high), and date/time
- ✅ **Read**: View all agenda items in a beautiful list with status indicators
- ✅ **Update**: Edit existing agenda items (additional feature)
- ✅ **Delete**: Remove agenda items (additional feature)
- ✅ **Status Toggle**: Mark tasks as completed/pending

### 2. **Task Summary with AI (Main Feature)**

- ✅ **Gemini AI Integration**: Generate AI-powered summaries of daily tasks
- ✅ **Statistics Dashboard**: Shows total tasks, completed tasks, and progress percentage
- ✅ **Priority Recommendations**: Get AI-powered suggestions on task prioritization
- ✅ **Summary History**: View previous summaries
- ✅ **Real-time Progress**: Track completion status with visual progress bar

### 3. **Authentication System (Optional Feature)**

- ✅ **User Registration**: Create new user accounts with validation
- ✅ **User Login**: Secure login with email and password
- ✅ **Auto-Login**: Automatically logs in users if they were previously logged in
- ✅ **Session Management**: Maintains user sessions securely

### 4. **Profile Menu with Dark Mode (Additional Feature)**

- ✅ **Dark Mode Toggle**: Switch between light and dark themes
- ✅ **Logout**: Secure logout functionality
- ✅ **User Information**: Display current user profile
- ✅ **Settings**: Configure application preferences
- ✅ **About Section**: App information and version

### 5. **Splash Screen (Optional Feature)**

- ✅ **Loading Screen**: Beautiful splash screen with gradient background
- ✅ **Auto Navigation**: Automatically navigates to auth or home based on login status

### 6. **Semi-Offline with Local Storage**

- ✅ **Local Database**: All data stored locally using LiteStorage
- ✅ **User Data Persistence**: Save and retrieve user accounts
- ✅ **Agenda Storage**: Persist all agenda items
- ✅ **Summary Cache**: Store AI-generated summaries locally
- ✅ **Theme Preferences**: Remember user's theme choice

## Project Structure

```
lib/
├── main.dart                 # App initialization & routing
├── models/
│   ├── user_model.dart       # User data structure
│   ├── agenda_model.dart     # Agenda data structure
│   └── summary_model.dart    # Summary data structure
├── services/
│   ├── storage_service.dart  # Local storage management
│   └── gemini_service.dart   # AI integration
├── mediator/
│   ├── i_mediator.dart       # Interface definitions
│   ├── mediator.dart         # Mediator implementation
│   └── mediator_data.dart    # Data management
├── splash/
│   ├── splash_controller.dart
│   └── splash_view.dart
├── auth/
│   ├── auth_controller.dart  # Login/Register logic
│   └── auth_view.dart        # Auth UI
├── home/
│   ├── home_controller.dart  # Navigation logic
│   └── home_view.dart        # Home UI with tabs
├── agenda/
│   ├── agenda_controller.dart
│   ├── agenda_view.dart
│   └── agenda_form_dialog.dart
├── summary/
│   ├── summary_controller.dart
│   └── summary_view.dart
└── profile/
    ├── profile_controller.dart
    └── profile_view.dart
```

## Technologies Used

### Core

- **Flutter**: UI framework
- **Dart**: Programming language

### State Management & Routing

- **GetX** (v4.7.3): State management, dependency injection, routing

### Local Storage

- **LiteStorage** (v1.0.0): Local database for data persistence

### AI Integration

- **Flutter Gemini** (v3.0.0): Google Gemini API integration for AI summaries

### Utilities

- **Intl** (v0.20.2): Date/time formatting
- **UUID** (v4.0.0): Generate unique IDs
- **Online Checker** (v1.0.0): Check internet connectivity

## Getting Started

### Prerequisites

- Flutter SDK 3.10.8+
- Dart SDK

### Installation

1. **Clone or extract the project**

   ```bash
   cd schedule_app
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Set up Gemini API** (for AI features)
   - Get your API key from [Google AI Studio](https://ai.google.dev/)
   - Update the API key in `lib/summary/summary_controller.dart`:

   ```dart
   String apiKey = 'YOUR_GEMINI_API_KEY_HERE';
   _geminiService.initialize(apiKey);
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## Usage Guide

### First Time Users

1. **Splash Screen**: App automatically loads for 2 seconds
2. **Sign Up**: Create a new account with username, email, and password
3. **Dashboard**: Navigate through three main tabs

### Main Workflow

#### 📋 Agenda Tab

- **View Tasks**: See all your tasks in a list
- **Add Task**: Tap the floating action button to create a new task
  - Enter title and description
  - Select priority level (Low, Medium, High)
  - Choose date and time
- **Mark Complete**: Check the checkbox to mark tasks as done
- **Edit Task**: Tap the menu button and select Edit
- **Delete Task**: Tap the menu button and select Delete

#### 📊 Summary Tab

- **View Statistics**: See your daily progress
  - Total tasks count
  - Completed tasks count
  - Completion percentage
- **Generate Summary**: Tap "Generate Summary" to get AI insights
- **Get Recommendations**: Tap "Get Recommendations" for prioritization advice
- **View History**: Scroll down to see previous summaries

#### 👤 Profile Tab

- **User Info**: View your account information
- **Dark Mode**: Toggle between light and dark themes
- **Logout**: Sign out of your account

## Architecture Details

### Mediator Pattern

The app uses the Mediator pattern for centralized data management:

- `IMediator`: Interface for mediator
- `Mediator`: Implements navigation and data access
- `MediatorData`: Manages application state with GetX

### GetX Implementation

- **Controllers**: Handle business logic
- **Getters/Setters**: Reactive state using `RxList`, `RxString`, etc.
- **GetView**: Simplifies controller access in widgets
- **Obx**: Rebuilds widgets when values change

### Storage Architecture

`StorageService` provides:

- User management (create, read)
- Agenda CRUD operations
- Summary storage
- Session management

## Data Models

### User

```dart
- id: String (UUID)
- username: String
- email: String
- password: String
- createdAt: DateTime
```

### Agenda

```dart
- id: String (UUID)
- userId: String
- title: String
- description: String
- dateTime: DateTime
- priority: String (low/medium/high)
- status: String (pending/completed)
- createdAt: DateTime
- updatedAt: DateTime
```

### Summary

```dart
- id: String (UUID)
- userId: String
- title: String
- content: String
- agendaCount: int
- completedCount: int
- createdAt: DateTime
```

## API Integration

### Gemini API

The app integrates with Google's Gemini API for:

1. **Daily Summary**: Analyzes agenda items and provides comprehensive summaries
2. **Priority Recommendations**: Suggests task prioritization based on content

```dart
// Usage example
var response = await _gemini.prompt(parts: [
  Part.text('Your prompt here'),
]);
return response?.output ?? 'Failed';
```

## Error Handling

The app implements comprehensive error handling:

- Try-catch blocks in all async operations
- User-friendly error messages via Snackbars
- Fallback UI when data is unavailable
- Validation for user inputs

## Styling & UI/UX

### Color Scheme

- **Primary**: Blue
- **Accent**: Purple
- **Light Mode**: White backgrounds
- **Dark Mode**: Dark backgrounds with light text

### Components

- Material Design 3
- Custom cards with shadows
- Responsive layouts
- Bottom navigation for main sections
- Floating action button for quick actions
- Dialog boxes for forms

## Future Enhancement Ideas

1. **Cloud Sync**: Integrate Firebase for cloud storage and sync
2. **Notifications**: Add push notifications for reminders
3. **Collaboration**: Share agendas with other users
4. **Advanced Analytics**: More detailed statistics and insights
5. **Recurring Tasks**: Set repeating agenda items
6. **Voice Input**: Add voice-to-text for quick task creation
7. **Export**: Export summaries as PDF or email
8. **Calendar View**: Month/week view for better visualization

## Testing

Run tests with:

```bash
flutter test
```

## Troubleshooting

### App shows blank screen

- Check that you're logged in
- Verify routes are correctly configured
- Check console for error messages

### Gemini API errors

- Verify API key is correctly set
- Check internet connectivity
- Ensure API key has proper permissions

### Local storage issues

- Clear app cache: `flutter clean`
- Reinstall: `flutter pub get && flutter run`

## Contributors

- Developed as part of the Schedule App project

## License

MIT License - Feel free to use this project for learning and development

## Support

For issues or questions, refer to the Flutter documentation and GetX documentation.

---

**Version**: 1.0.0  
**Last Updated**: February 2026
