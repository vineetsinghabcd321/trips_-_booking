# esferasoft_assignment

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


## Project Summary

This Flutter project is an assignment titled "Trips & Bookings". It is a compact, fully functional app that demonstrates Provider-based state management, a clean folder structure, and UI styling modeled after provided screenshots. Key features:
- Login screen with local form validation and a circular avatar image at the top.
- Home screen with a searchable list of trips and status-based colors/images.
- Trip Details screen where the trip status can be changed; changes are applied immutably and reflected immediately on the Home screen.
- Menu popup (Account / Settings / Logout) implemented in a dedicated folder.

## Main files and what was implemented (File-by-file)

- **`lib/main.dart`**: App entry point; sets up `MultiProvider` and named routes.
- **`lib/models/trip_model.dart`**: `Trip` model with `fromJson()`, `toJson()`, and `copyWith()` for safe immutable updates.
- **`lib/data/trip_data.dart`**: Mock sample data used to initialize the provider.
- **`lib/providers/trip_provider.dart`**: Central state manager holding all trips, filtered trips, search logic, and `updateTripStatus()` which performs immutable updates and reapplies filters.
- **`lib/screens/login_screen.dart`**: Login UI with a top circular avatar, form validation, and a Login button.
- **`lib/screens/home_screen.dart`**: Top AppBar, styled search bar, and trips list; the menu icon opens the popup.
- **`lib/screens/trip_details_screen.dart`**: Detailed trip view showing information rows and a control to change trip status; status updates call into the provider.
- **`lib/widgets/trip_card.dart`**: Reusable card for the home list — shows car image, title, formatted date, route, and a status badge.
- **`lib/popups/menu_popup.dart`**: Menu popup component kept in its own folder with Account, Settings (placeholder), and Logout (navigates back to `/login`).
- **`pubspec.yaml`**: Declares assets (car images) and dependencies such as `provider`.
- **`test/widget_test.dart`**: Basic widget test verifying the login screen renders.

## How to run (Quick run)

1. Install Flutter dependencies:

```bash
flutter pub get
```

2. Run the app on a connected device or emulator:

```bash
flutter run
```

## Screenshots

Place your emulator/device screenshots in `assets/screenshots/` with these filenames so they appear in this README:

- `screenshot1.png` — Login screen
- `screenshot2.png` — Home screen (list)
- `screenshot3.png` — Trip details
- `screenshot4.png` — Menu popup

When the images are present the README will render them like this:

![Login Screen](assets/screenshots/screenshot1.png)
![Home Screen](assets/screenshots/screenshot2.png)
![Trip Details](assets/screenshots/screenshot3.png)
![Menu Popup](assets/screenshots/screenshot4.png)

If you add the images, run `flutter pub get` and open the README in a Markdown viewer or on GitHub to see embedded screenshots.

## Notes / Suggestions
- The provider performs immutable updates and the `ListView` uses stable `ValueKey`s so UI updates reflect immediately when a trip's status changes.
- Account and Settings are currently placeholders and can be implemented as separate screens.


