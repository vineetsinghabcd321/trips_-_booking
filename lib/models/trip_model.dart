/// Trip model representing a single trip with all relevant details
class Trip {
  final int id;
  final String title;
  final String date;
  String status; // Booked, Completed, Cancelled
  final String pickup;
  final String drop;

  Trip({
    required this.id,
    required this.title,
    required this.date,
    required this.status,
    required this.pickup,
    required this.drop,
  });

  /// Factory constructor to create a Trip from JSON data
  factory Trip.fromJson(Map<String, dynamic> json) {
    return Trip(
      id: json['id'] as int,
      title: json['title'] as String,
      date: json['date'] as String,
      status: json['status'] as String,
      pickup: json['pickup'] as String,
      drop: json['drop'] as String,
    );
  }

  /// Convert Trip to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'date': date,
      'status': status,
      'pickup': pickup,
      'drop': drop,
    };
  }

  /// Create a copy of Trip with modified fields
  Trip copyWith({
    int? id,
    String? title,
    String? date,
    String? status,
    String? pickup,
    String? drop,
  }) {
    return Trip(
      id: id ?? this.id,
      title: title ?? this.title,
      date: date ?? this.date,
      status: status ?? this.status,
      pickup: pickup ?? this.pickup,
      drop: drop ?? this.drop,
    );
  }
}
