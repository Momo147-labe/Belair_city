import 'package:flutter/material.dart';
import '../services/room_service.dart';

class RoomProvider extends ChangeNotifier {
  final _roomService = RoomService();
  List<Map<String, dynamic>> _rooms = [];
  List<Map<String, dynamic>> get rooms => _rooms;

  Future<void> loadRoomsByBlock(int blockId) async {
    _rooms = await _roomService.getRoomsByBlock(blockId);
    notifyListeners();
  }

  Future<void> updateRoomStatus(int roomId, String status) async {
    await _roomService.updateRoomStatus(roomId, status);
    await loadRoomsByBlock(_rooms.first['block_id']);
  }
}
