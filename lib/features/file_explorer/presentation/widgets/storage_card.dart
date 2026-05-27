import 'package:flutter/material.dart';

import '../../domain/storage_volume.dart';

class StorageCard extends StatelessWidget {
  const StorageCard({super.key, required this.volume});

  final StorageVolume volume;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: scheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.sd_storage, color: scheme.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    volume.name,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: volume.progress,
                      minHeight: 7,
                      backgroundColor: scheme.primary.withValues(alpha: 0.12),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text('${volume.usedLabel} / ${volume.totalLabel}'),
                ],
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.chevron_right),
              tooltip: 'Abrir',
            ),
          ],
        ),
      ),
    );
  }
}
