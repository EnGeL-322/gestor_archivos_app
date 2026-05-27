import 'package:flutter/material.dart';

class FileActionBottomSheet extends StatelessWidget {
  const FileActionBottomSheet({
    super.key,
    required this.onOpen,
    required this.onRename,
    required this.onDelete,
    required this.onDetails,
    required this.onFavorite,
  });

  final VoidCallback onOpen;
  final VoidCallback onRename;
  final VoidCallback onDelete;
  final VoidCallback onDetails;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    final actions = [
      (Icons.open_in_new, 'Abrir', onOpen),
      (Icons.drive_file_rename_outline, 'Renombrar', onRename),
      (Icons.star, 'Favorito', onFavorite),
      (Icons.info, 'Detalles', onDetails),
      (Icons.delete, 'Eliminar', onDelete),
    ];
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final action in actions)
            ListTile(
              leading: Icon(action.$1),
              title: Text(action.$2),
              onTap: () {
                Navigator.pop(context);
                action.$3();
              },
            ),
        ],
      ),
    );
  }
}
