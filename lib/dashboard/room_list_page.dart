import 'package:flutter/material.dart';
import '../shared/widgets/room_card.dart';

class RoomListPage extends StatelessWidget {
  final String blockName;

  const RoomListPage({super.key, required this.blockName});

  @override
  Widget build(BuildContext context) {
    // Exemple: Générer 20 chambres pour chaque bloc
    final rooms = List.generate(20, (index) => {
          'roomNumber': '${index + 1}',
          'status': index % 3 == 0 ? 'Libre' : (index % 3 == 1 ? 'Occupée' : 'Maintenance'),
        });

    return Scaffold(
      appBar: AppBar(title: Text('Chambres $blockName')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: rooms.length,
          itemBuilder: (context, index) {
            final room = rooms[index];
            return RoomCard(
              roomNumber: room['roomNumber']!,
              status: room['status']!,
              onTap: () {
                // Ici, tu peux naviguer vers une page détail de la chambre
              },
            );
          },
        ),
      ),
    );
  }
}
