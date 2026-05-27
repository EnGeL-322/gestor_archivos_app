import 'package:flutter/material.dart';

import '../../../../shared/widgets/page_header.dart';
import '../../../../shared/widgets/section_title.dart';
import '../../data/life_mock_data.dart';
import '../widgets/goal_card.dart';
import '../widgets/life_area_tile.dart';
import '../widgets/life_wheel.dart';
import '../widgets/metric_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final goals = LifeMockData.goals;
    final habits = LifeMockData.habits;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: PageHeader(
            title: 'Life Explorer Pro',
            subtitle: 'Tu mapa diario de balance, metas y habitos.',
            trailing: IconButton.filledTonal(
              onPressed: () {},
              icon: const Icon(Icons.add),
              tooltip: 'Crear registro',
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          sliver: SliverToBoxAdapter(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    LifeWheel(areas: LifeMockData.areas),
                    const SizedBox(height: 18),
                    Text(
                      'El area que mas pide atencion es Bienestar. Un pequeno ritual al cierre del dia puede subir tu balance semanal.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
          sliver: SliverGrid.count(
            crossAxisCount: 3,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 0.92,
            children: [
              MetricCard(
                label: 'Metas activas',
                value: goals.length.toString(),
                icon: Icons.flag,
                color: const Color(0xFF1565C0),
              ),
              MetricCard(
                label: 'Rachas',
                value: habits.where((habit) => habit.completedToday).length.toString(),
                icon: Icons.local_fire_department,
                color: const Color(0xFFE46D2E),
              ),
              const MetricCard(
                label: 'Diario',
                value: '2',
                icon: Icons.edit_note,
                color: Color(0xFF00897B),
              ),
            ],
          ),
        ),
        const SliverToBoxAdapter(
          child: SectionTitle(title: 'Prioridades'),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverList.separated(
            itemCount: goals.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) => GoalCard(goal: goals[index]),
          ),
        ),
        const SliverToBoxAdapter(child: SectionTitle(title: 'Areas de vida')),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          sliver: SliverList.separated(
            itemCount: LifeMockData.areas.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              return LifeAreaTile(area: LifeMockData.areas[index]);
            },
          ),
        ),
      ],
    );
  }
}
