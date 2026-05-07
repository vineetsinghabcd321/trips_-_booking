import '../models/trip_model.dart';

/// Mock trip data repository containing sample trips for demonstration
class TripData {
  /// Returns a list of mock trips loaded from JSON-like data
  static List<Trip> getMockTrips() {
    final List<Map<String, dynamic>> mockData = [
      {
        "id": 1,
        "title": "Downtown Seattle to Sea-Tac",
        "date": "2026-01-20",
        "status": "Booked",
        "pickup": "Hotel A",
        "drop": "Sea-Tac",
      },
      {
        "id": 2,
        "title": "Sea-Tac to Downtown Seattle",
        "date": "2026-01-22",
        "status": "Completed",
        "pickup": "Sea-Tac",
        "drop": "Hotel B",
      },
      {
        "id": 3,
        "title": "Private Car: Bellevue to Sea-Tac",
        "date": "2026-01-25",
        "status": "Booked",
        "pickup": "Bellevue",
        "drop": "Sea-Tac",
      },
    ];

    return mockData.map((data) => Trip.fromJson(data)).toList();
  }
}
