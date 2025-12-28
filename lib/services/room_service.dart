import '../core/database/database_helper.dart';

class RoomService {
  final dbHelper = DatabaseHelper.instance;

  Future<List<Map<String, dynamic>>> getRoomsByBlock(int blockId) async {
    return await dbHelper.query('rooms', where: 'block_id=?', whereArgs: [blockId]);
  }

  Future<int> updateRoomStatus(int roomId, String status) async {
    return await dbHelper.update('rooms', {'status': status}, 'id=?', [roomId]);
  }
}
