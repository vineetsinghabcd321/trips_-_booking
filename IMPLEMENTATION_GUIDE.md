## 🚗 Trips & Bookings App - Complete Flutter Application

A modern Flutter app built with clean architecture and Provider state management for managing trips and bookings.

### 📋 Project Overview

**Trips & Bookings App** is a fully functional Flutter application that demonstrates:
- ✅ Clean architecture with proper folder structure
- ✅ Provider state management for reactive updates
- ✅ Multi-screen navigation with named routes
- ✅ Form validation with email format and password requirements
- ✅ Search and filtering functionality
- ✅ Status management with dropdown control
- ✅ Responsive UI with Material Design 3

---

### 🏗️ Project Structure

```
lib/
├── main.dart                 # App entry point, Provider setup, routing
├── models/
│   └── trip_model.dart       # Trip data model with JSON serialization
├── providers/
│   └── trip_provider.dart    # TripProvider for state management
├── screens/
│   ├── login_screen.dart     # Authentication screen with validation
│   ├── home_screen.dart      # Trips list with search functionality
│   └── trip_details_screen.dart  # Trip details with status control
├── widgets/
│   └── trip_card.dart        # Reusable trip card widget
└── data/
    └── trip_data.dart        # Mock trip data repository
```

---

### 🎯 Key Features

#### 1. **Login Screen** (`lib/screens/login_screen.dart`)
- Email validation (valid format required)
- Password validation (minimum 6 characters)
- Clean, modern UI with Material Design
- No real backend - client-side validation only
- Email regex pattern: `^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$`

#### 2. **Home Screen** (`lib/screens/home_screen.dart`)
- Display list of trips from mock data
- Real-time search/filter by trip title
- Uses Provider's Consumer widget for reactive updates
- Navigate to trip details on card tap
- Logout functionality
- Empty state with helpful message

#### 3. **Trip Details Screen** (`lib/screens/trip_details_screen.dart`)
- Display complete trip information
- Show pickup and drop-off locations with icons
- Status dropdown for status transitions
- Allowed transitions:
  - Booked → Completed
  - Booked → Cancelled
  - Completed/Cancelled → No transitions
- Instant Provider state updates
- Updated status reflects on Home Screen after back navigation

#### 4. **TripProvider** (`lib/providers/trip_provider.dart`)
- Centralized state management using ChangeNotifier
- Load and manage trips data
- Search/filter trips by title
- Update trip status with instant UI updates
- Get trip by ID
- Validate status transitions

#### 5. **Trip Model** (`lib/models/trip_model.dart`)
- Trip data class with all properties
- Factory constructor from JSON
- toJson() for serialization
- copyWith() for creating modified copies

---

### 📊 Mock Data Structure

The app uses 3 mock trips:

```json
{
  "id": 1,
  "title": "Downtown Seattle to Sea-Tac",
  "date": "2026-01-20",
  "status": "Booked",
  "pickup": "Hotel A",
  "drop": "Sea-Tac"
}
```

---

### 🎨 UI Features

- **Status Color Coding:**
  - Booked: Blue
  - Completed: Green
  - Cancelled: Red

- **Responsive Layout:**
  - Proper padding and margins
  - Card-based design
  - Icons for visual clarity
  - SingleChildScrollView for overflow handling

- **Material Design 3:**
  - Modern AppBar styling
  - FloatingActionButton support
  - Proper shadow and elevation
  - Rounded corners on cards

---

### 🔧 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  provider: ^6.0.0
```

---

### 🚀 Getting Started

#### Prerequisites
- Flutter SDK (3.11.4 or higher)
- Dart SDK (included with Flutter)

#### Installation

1. **Navigate to project directory:**
   ```bash
   cd /Users/vineetsingh/Documents/assignment/esferasoft_assignment
   ```

2. **Get dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

#### Demo Credentials

For testing the login screen:
- **Email:** Any valid email format (e.g., `test@example.com`)
- **Password:** Any password with 6+ characters (e.g., `password123`)

---

### 📱 Navigation Flow

```
Login Screen
    ↓ (on successful validation)
Home Screen
    ↓ (tap trip card)
Trip Details Screen
    ↓ (change status)
Home Screen (updated status shown)
```

#### Named Routes
- `/login` - Login screen (initial route)
- `/home` - Home screen with trips list
- `/trip-details` - Trip details screen (passes trip ID as argument)

---

### 💡 Code Quality Features

- **Null Safety:** Full null safety implementation throughout
- **Comments:** Detailed comments on all important code sections
- **Clean Code:** Proper naming conventions and organization
- **State Management:** Efficient Provider implementation
- **Input Validation:** Email format and password requirements
- **Error Handling:** Graceful handling of missing trips
- **Latest Best Practices:** Flutter 3.x+ best practices

---

### 🔄 Provider State Management Details

**How it works:**

1. **Initialization:**
   - `MultiProvider` wraps the entire app
   - `TripProvider` is created once during app startup
   - Mock data loaded automatically

2. **Searching:**
   - `searchTrips()` filters trips in real-time
   - `filteredTrips` getter returns search results
   - Uses `contains()` for case-insensitive search

3. **Status Updates:**
   - `updateTripStatus()` updates both `_allTrips` and `_filteredTrips`
   - `notifyListeners()` triggers UI rebuild
   - Changes persist across navigation

4. **Consumer Widget:**
   - `Consumer<TripProvider>` rebuilds only when provider changes
   - Efficient reactive updates

---

### 🧪 Testing

The project includes a basic widget test:
```bash
flutter test
```

Test coverage:
- Login screen loads correctly
- All text fields and buttons are present

---

### 📝 File Descriptions

| File | Purpose |
|------|---------|
| `main.dart` | App root, Provider setup, route definitions |
| `trip_model.dart` | Data class for trips |
| `trip_data.dart` | Mock trip data source |
| `trip_provider.dart` | State management and business logic |
| `login_screen.dart` | Authentication UI with validation |
| `home_screen.dart` | Trips list with search |
| `trip_details_screen.dart` | Trip details and status management |
| `trip_card.dart` | Reusable trip card widget |

---

### 🎓 Learning Notes

This project demonstrates:
- **Clean Architecture:** Separation of concerns with models, providers, screens, widgets, and data layers
- **Provider Pattern:** Effective state management for growing apps
- **Form Validation:** Email regex and password requirements
- **Navigation:** Named routes with arguments passing
- **Search Implementation:** Real-time filtering with user input
- **Flutter Widgets:** Using Card, ListView, TextField, DropdownButton, Consumer
- **UI Best Practices:** Responsive design, color coding, proper spacing

---

### 🔐 Null Safety

The entire codebase uses Dart's null safety feature:
- All variables are non-nullable by default
- Optional values marked with `?`
- Proper null checking with `??` and `?.`
- No null pointer exceptions possible

---

### 📈 Future Enhancements

The app is structured to easily add:
- Real backend API integration
- Database persistence (SQLite, Hive)
- User authentication with Firebase
- Push notifications
- Trip booking flow
- Payment integration
- Rating and reviews system

---

### 📄 License

This is a sample educational project created as part of an assignment.

---

### 🤝 Support

For questions or issues with the code, check:
1. Flutter documentation: https://flutter.dev
2. Provider package: https://pub.dev/packages/provider
3. Flutter Material Design: https://material.io/design

---

**Created:** May 2026
**Flutter Version:** 3.11.4+
**Dart Version:** 3.11.4+

Happy coding! 🚀
