import 'package:flutter/material.dart';
import '../models/trip_model.dart';

/// Reusable Trip Card widget that displays trip information in a card format
/// Shows title, date, and status with appropriate color coding
class TripCard extends StatelessWidget {
  final Trip trip;
  final VoidCallback onTap;

  const TripCard({Key? key, required this.trip, required this.onTap})
    : super(key: key);

  String _getCarAsset() {
    switch (trip.status) {
      case 'Booked':
        return 'assets/blue_car.jpg';
      case 'Completed':
        return 'assets/green_car.jpg';
      case 'Cancelled':
        return 'assets/red_car.jpg';
      default:
        return 'assets/blue_car.jpg';
    }
  }

  String _formatDate() {
    final parsedDate = DateTime.tryParse(trip.date);
    if (parsedDate == null) return trip.date;

    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return '${parsedDate.day} ${months[parsedDate.month - 1]} ${parsedDate.year}';
  }

  /// Returns color based on trip status for visual distinction
  Color _getStatusColor() {
    switch (trip.status) {
      case 'Booked':
        return Colors.blue;
      case 'Completed':
        return Colors.green;
      case 'Cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  /// Returns background color for status badge
  Color _getStatusBackgroundColor() {
    switch (trip.status) {
      case 'Booked':
        return Colors.blue.withValues(alpha: 0.1);
      case 'Completed':
        return Colors.green.withValues(alpha: 0.1);
      case 'Cancelled':
        return Colors.red.withValues(alpha: 0.1);
      default:
        return Colors.grey.withValues(alpha: 0.1);
    }
  }

  Color _getAvatarBackgroundColor() {
    switch (trip.status) {
      case 'Booked':
        return Colors.blue.withValues(alpha: 0.12);
      case 'Completed':
        return Colors.green.withValues(alpha: 0.12);
      case 'Cancelled':
        return Colors.red.withValues(alpha: 0.12);
      default:
        return Colors.grey.withValues(alpha: 0.12);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 14.0),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _getAvatarBackgroundColor(),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: ClipOval(
                    child: Image.asset(_getCarAsset(), fit: BoxFit.cover),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      trip.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1F2937),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_today_outlined,
                          size: 14,
                          color: Color(0xFF6B7280),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _formatDate(),
                          style: const TextStyle(
                            color: Color(0xFF6B7280),
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 16,
                          color: Colors.red,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            '${trip.pickup}  ->  ${trip.drop}',
                            style: const TextStyle(
                              color: Color(0xFF4B5563),
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: _getStatusBackgroundColor(),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: _getStatusColor().withValues(alpha: 0.3),
                            ),
                          ),
                          child: Text(
                            trip.status,
                            style: TextStyle(
                              color: _getStatusColor(),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
