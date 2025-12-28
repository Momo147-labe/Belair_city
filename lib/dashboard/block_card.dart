import 'package:flutter/material.dart';

class BlockCard extends StatelessWidget {
  final String blockName;
  final int roomCount;
  final VoidCallback onTap;

  const BlockCard({
    super.key,
    required this.blockName,
    required this.roomCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(blockName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('$roomCount chambres'),
            ],
          ),
        ),
      ),
    );
  }
}
