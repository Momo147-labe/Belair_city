import 'package:flutter/material.dart';
import 'package:belair/core/utils/constants.dart';

class RoomCard extends StatelessWidget {
  final String roomNumber;
  final String status;
  final VoidCallback onTap;

  const RoomCard({super.key, required this.roomNumber, required this.status, required this.onTap});

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (status) {
      case AppStatuses.occupied:
        color = Colors.red;
        break;
      case AppStatuses.maintenance:
        color = Colors.orange;
        break;
      case AppStatuses.free:
      default:
        color = Colors.green;
    }

    return Card(
      color: color.withOpacity(0.2),
      child: ListTile(
        title: Text('Chambre $roomNumber'),
        subtitle: Text(status),
        onTap: onTap,
      ),
    );
  }
}
