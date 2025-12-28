import 'package:flutter/material.dart';
import '../shared/widgets/room_card.dart';
import 'block_card.dart';
import 'stats_page.dart';
import 'room_list_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  final List<Map<String, dynamic>> blocks = const [
    {'name': 'Bloc A', 'rooms': 20},
    {'name': 'Bloc B', 'rooms': 20},
    {'name': 'Bloc C', 'rooms': 20},
    {'name': 'Bloc D', 'rooms': 20},
    {'name': 'Bloc E', 'rooms': 30},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                itemCount: blocks.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.2,
                ),
                itemBuilder: (context, index) {
                  final block = blocks[index];
                  return BlockCard(
                    blockName: block['name'],
                    roomCount: block['rooms'],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RoomListPage(blockName: block['name']),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const StatsPage()),
                );
              },
              child: const Text('Voir les statistiques'),
            ),
          ],
        ),
      ),
    );
  }
}
