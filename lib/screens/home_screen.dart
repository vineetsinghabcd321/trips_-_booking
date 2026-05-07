import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../popups/menu_popup.dart';
import '../providers/trip_provider.dart';
import '../widgets/trip_card.dart';

/// Home Screen - Main screen displaying list of trips and search functionality
/// Shows all trips in a scrollable list with search/filter capability
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();

  void _openMenuPopup() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return MenuPopup(
          onLogout: () {
            Navigator.of(dialogContext).pop();
            Navigator.of(context).pushReplacementNamed('/login');
          },
        );
      },
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      appBar: AppBar(
        title: const Text(
          'My Trips',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 33, 68, 243),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          color: Colors.white,
          onPressed: _openMenuPopup,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            color: Colors.white,
            onPressed: () {},
          ),
        ],
      ),

      body: Column(
        children: [
          // Search bar section
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: (query) {
                // Update search query in provider as user types
                context.read<TripProvider>().searchTrips(query);
              },
              decoration: InputDecoration(
                hintText: 'Search trips by title...',
                hintStyle: const TextStyle(color: Colors.black54),
                prefixIcon: const Icon(Icons.search, color: Colors.black),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: Colors.black),
                        onPressed: () {
                          _searchController.clear();
                          context.read<TripProvider>().searchTrips('');
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: Colors.black),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: Colors.black),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: Colors.black, width: 1.5),
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              style: const TextStyle(color: Colors.black),
              onSubmitted: (query) {
                context.read<TripProvider>().searchTrips(query);
              },
            ),
          ),

          // Trips list
          Expanded(
            child: Consumer<TripProvider>(
              builder: (context, tripProvider, _) {
                final trips = tripProvider.filteredTrips;

                // Show empty state when no trips match search
                if (trips.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.directions_car,
                          size: 64,
                          color: Colors.grey[300],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _searchController.text.isEmpty
                              ? 'No trips available'
                              : 'No trips found for "${_searchController.text}"',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  );
                }

                // Display trips list
                return ListView.builder(
                  itemCount: trips.length,
                  padding: const EdgeInsets.only(top: 12, bottom: 16),
                  itemBuilder: (context, index) {
                    final trip = trips[index];
                    return TripCard(
                      key: ValueKey(trip.id),
                      trip: trip,
                      onTap: () {
                        // Navigate to trip details screen
                        Navigator.of(
                          context,
                        ).pushNamed('/trip-details', arguments: trip.id);
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
