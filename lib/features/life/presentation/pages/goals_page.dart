import 'package:flutter/material.dart';

import '../../../../shared/widgets/page_header.dart';
import '../../../../shared/widgets/section_title.dart';
import '../../data/life_mock_data.dart';
import '../widgets/goal_card.dart';

class GoalsPage extends StatelessWidget {
  const GoalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        PageHeader(
          title: 'Metas',
          subtitle: 'Convierte cada area en acciones concretas.',
          trailing: IconButton.filledTonal(
            onPressed: () {},
            icon: const Icon(Icons.flag),
            tooltip: 'Nueva meta',
          ),
        ),
        const SectionTitle(title: 'En progreso'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              for (final goal in LifeMockData.goals) ...[
                GoalCard(goal: goal),
                const SizedBox(height: 10),
              ],
            ],
          ),
        ),
        const SectionTitle(title: 'Habitos de soporte'),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          child: Column(
            children: [
              for (final habit in LifeMockData.habits)
                Card(
                  child: CheckboxListTile(
                    value: habit.completedToday,
                    onChanged: (_) {},
                    title: Text(habit.name),
                    subtitle: Text('${habit.area} - ${habit.streak} dias de racha'),
                    secondary: const Icon(Icons.bolt),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
