import 'package:flutter/material.dart';
import '../data/trip_data.dart';
import '../models/trip_model.dart';

/// TripProvider manages all trip-related state and business logic
/// Uses ChangeNotifier to notify listeners of state changes
class TripProvider extends ChangeNotifier {
  // Internal state
  List<Trip> _allTrips = [];
  List<Trip> _filteredTrips = [];
  String _searchQuery = '';

  // Getters
  List<Trip> get allTrips => _allTrips;
  List<Trip> get filteredTrips => _filteredTrips;
  String get searchQuery => _searchQuery;

  /// Constructor initializes the provider with mock data
  TripProvider() {
    _loadTrips();
  }

  /// Load initial mock trips data
  void _loadTrips() {
    _allTrips = TripData.getMockTrips();
    _filteredTrips = List<Trip>.from(_allTrips);
  }

  void _applySearchFilter() {
    if (_searchQuery.isEmpty) {
      _filteredTrips = List<Trip>.from(_allTrips);
      return;
    }

    _filteredTrips = _allTrips
        .where(
          (trip) =>
              trip.title.toLowerCase().contains(_searchQuery.toLowerCase()),
        )
        .toList();
  }

  /// Search trips by title using contains() method
  /// Filters the trips list based on search query
  void searchTrips(String query) {
    _searchQuery = query;

    _applySearchFilter();

    notifyListeners();
  }

  /// Update the status of a trip by its id
  /// Instantly updates Provider state and notifies listeners
  void updateTripStatus(int tripId, String newStatus) {
    final tripIndex = _allTrips.indexWhere((trip) => trip.id == tripId);
    if (tripIndex != -1) {
      final updatedTrip = _allTrips[tripIndex].copyWith(status: newStatus);
      _allTrips[tripIndex] = updatedTrip;
    }

    _applySearchFilter();

    notifyListeners();
  }

  /// Get a specific trip by id
  Trip? getTripById(int id) {
    try {
      return _allTrips.firstWhere((trip) => trip.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get available status transitions based on current status
  /// Returns list of statuses that a trip can transition to
  /// User can change between any statuses
  List<String> getAvailableStatusTransitions(String currentStatus) {
    const allStatuses = ['Booked', 'Completed', 'Cancelled'];
    // Return all statuses except the current one
    return allStatuses.where((status) => status != currentStatus).toList();
  }
}
