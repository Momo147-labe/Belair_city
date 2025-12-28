import 'package:flutter/material.dart';
import '../shared/charts/occupancy_chart.dart';

class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final data = [
      {'block': 'A', 'occupied': 10},
      {'block': 'B', 'occupied': 15},
      {'block': 'C', 'occupied': 8},
      {'block': 'D', 'occupied': 20},
      {'block': 'E', 'occupied': 25},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Statistiques')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: OccupancyChart(data: data),
      ),
    );
  }
}
