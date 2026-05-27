import 'package:flutter/material.dart';

import '../../../../shared/widgets/page_header.dart';
import '../../../../shared/widgets/section_title.dart';
import '../../data/life_mock_data.dart';

class JournalPage extends StatelessWidget {
  const JournalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        PageHeader(
          title: 'Diario',
          subtitle: 'Captura decisiones, energia y aprendizajes.',
          trailing: IconButton.filledTonal(
            onPressed: () {},
            icon: const Icon(Icons.edit),
            tooltip: 'Nueva nota',
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
          child: TextField(
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'Que paso hoy y que aprendiste?',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              suffixIcon: IconButton(
                onPressed: () {},
                icon: const Icon(Icons.send),
                tooltip: 'Guardar',
              ),
            ),
          ),
        ),
        const SectionTitle(title: 'Entradas recientes'),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          child: Column(
            children: [
              for (final entry in LifeMockData.journal) ...[
                Card(
                  child: ListTile(
                    title: Text(entry.title),
                    subtitle: Text(entry.note),
                    leading: CircleAvatar(child: Text(entry.mood.characters.first)),
                    trailing: Text(entry.dateLabel),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
