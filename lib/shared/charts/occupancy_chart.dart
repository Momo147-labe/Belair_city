import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class OccupancyChart extends StatelessWidget {
  final List<Map<String, dynamic>> data; // [{'block': 'A', 'occupied': 10}, ...]

  const OccupancyChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final maxY = (data.map((e) => e['occupied'] as int).reduce((a, b) => a > b ? a : b) * 1.2).ceilToDouble();

    return SizedBox(
      height: 300,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: maxY,
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: true, reservedSize: 40),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index >= 0 && index < data.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(data[index]['block'] as String),
                    );
                  }
                  return const SizedBox.shrink();
                },
                reservedSize: 40,
              ),
            ),
          ),
          barGroups: List.generate(data.length, (index) {
            final occupied = data[index]['occupied'] as int;
            return BarChartGroupData(
              x: index,
              barRods: [
                BarChartRodData(
                  toY: occupied.toDouble(),
                  color: Colors.blue,
                  width: 20,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
