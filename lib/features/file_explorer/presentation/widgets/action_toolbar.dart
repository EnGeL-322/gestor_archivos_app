import 'package:flutter/material.dart';

class ActionToolbar extends StatelessWidget {
  const ActionToolbar({super.key, required this.selectedCount});

  final int selectedCount;

  @override
  Widget build(BuildContext context) {
    final actions = [
      (Icons.copy, 'Copiar'),
      (Icons.drive_file_move, 'Mover'),
      (Icons.delete, 'Borrar'),
      (Icons.archive, 'ZIP'),
      (Icons.share, 'Enviar'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 14,
            color: Colors.black.withValues(alpha: 0.1),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 10),
      child: Row(
        children: [
          for (final action in actions)
            Expanded(
              child: TextButton(
                onPressed: () {},
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(action.$1),
                    const SizedBox(height: 2),
                    Text(
                      action.$2,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 11),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
