import 'package:flutter/material.dart';

class StorageChartCard extends StatelessWidget {
  const StorageChartCard({super.key, required this.total});

  final int total;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.pie_chart, color: Theme.of(context).colorScheme.primary, size: 42),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                '$total archivos analizados',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
