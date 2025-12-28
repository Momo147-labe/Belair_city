import 'package:flutter/material.dart';
import '../services/room_service.dart';
import '../services/maintenance_service.dart';

class DashboardProvider extends ChangeNotifier {
  final _roomService = RoomService();
  final _maintenanceService = MaintenanceService();

  List<Map<String, dynamic>> rooms = [];
  List<Map<String, dynamic>> maintenanceTasks = [];

  Future<void> loadDashboardData(int academicYearId) async {
    // Charger toutes les chambres (toutes blocs)
    rooms = [];
    for (int blockId = 1; blockId <= 5; blockId++) {
      final blockRooms = await _roomService.getRoomsByBlock(blockId);
      rooms.addAll(blockRooms);
    }
    // Charger maintenance
    maintenanceTasks = await _maintenanceService.getTasksByYear(academicYearId);
    notifyListeners();
  }
}
