import 'package:flutter/material.dart';

import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/size_utils.dart';
import '../../domain/entities/file_item.dart';

class FileDetailsDialog extends StatelessWidget {
  const FileDetailsDialog({super.key, required this.item});

  final FileItem item;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(item.name),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Ruta: ${item.path}'),
          Text('Tipo: ${item.type.name}'),
          Text('Tamano: ${SizeUtils.formatBytes(item.size)}'),
          Text('Modificado: ${SacDateUtils.formatDate(item.modifiedDate)}'),
          Text('Lectura: ${item.canRead ? 'Si' : 'No'}'),
          Text('Escritura: ${item.canWrite ? 'Si' : 'No'}'),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cerrar')),
      ],
    );
  }
}
