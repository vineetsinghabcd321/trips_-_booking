import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/trip_provider.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/trip_details_screen.dart';

/// Main entry point of the Trips & Bookings App
/// Sets up Provider for state management and defines routing
void main() {
  runApp(const TripsBookingsApp());
}

/// Root widget of the application
/// Sets up Provider and material theme configuration
class TripsBookingsApp extends StatelessWidget {
  const TripsBookingsApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      // Initialize all providers
      providers: [ChangeNotifierProvider(create: (_) => TripProvider())],
      child: MaterialApp(
        title: 'Trips & Bookings App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            color: Colors.blue,
            elevation: 0,
            centerTitle: true,
          ),
        ),
        // Define named routes for navigation
        routes: {
          '/login': (_) => const LoginScreen(),
          '/home': (_) => const HomeScreen(),
          '/trip-details': (context) {
            // Extract trip ID from route arguments
            final tripId = ModalRoute.of(context)?.settings.arguments as int?;
            if (tripId == null) {
              return const Scaffold(
                body: Center(child: Text('Invalid trip ID')),
              );
            }
            return TripDetailsScreen(tripId: tripId);
          },
        },
        // Set initial route to login screen
        initialRoute: '/login',
      ),
    );
  }
}
