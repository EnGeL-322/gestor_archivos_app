import 'package:flutter/material.dart';

import '../../../../shared/widgets/page_header.dart';
import '../../../../shared/widgets/section_title.dart';
import '../../data/life_mock_data.dart';

class InsightsPage extends StatelessWidget {
  const InsightsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final weakestArea = [...LifeMockData.areas]
      ..sort((a, b) => a.score.compareTo(b.score));
    final strongestArea = [...LifeMockData.areas]
      ..sort((a, b) => b.score.compareTo(a.score));

    return ListView(
      children: [
        const PageHeader(
          title: 'Insights',
          subtitle: 'Lecturas rapidas para decidir mejor tu siguiente accion.',
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
          child: Row(
            children: [
              Expanded(
                child: _InsightPanel(
                  icon: Icons.trending_up,
                  label: 'Fortaleza',
                  value: strongestArea.first.name,
                  detail: strongestArea.first.focus,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _InsightPanel(
                  icon: Icons.priority_high,
                  label: 'Atencion',
                  value: weakestArea.first.name,
                  detail: weakestArea.first.focus,
                ),
              ),
            ],
          ),
        ),
        const SectionTitle(title: 'Recomendaciones'),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          child: Column(
            children: const [
              _RecommendationTile(
                title: 'Bloque de recuperacion',
                detail: 'Reserva 30 minutos sin pantalla antes de dormir por 3 dias.',
                icon: Icons.nightlight_round,
              ),
              SizedBox(height: 10),
              _RecommendationTile(
                title: 'Revision financiera ligera',
                detail: 'Clasifica tus ultimos gastos variables y elige uno para reducir.',
                icon: Icons.savings,
              ),
              SizedBox(height: 10),
              _RecommendationTile(
                title: 'Meta visible',
                detail: 'Mueve una meta importante a una accion de menos de 20 minutos.',
                icon: Icons.task_alt,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InsightPanel extends StatelessWidget {
  const _InsightPanel({
    required this.icon,
    required this.label,
    required this.value,
    required this.detail,
  });

  final IconData icon;
  final String label;
  final String value;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon),
            const SizedBox(height: 14),
            Text(label, style: Theme.of(context).textTheme.labelMedium),
            Text(
              value,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
            ),
            const SizedBox(height: 6),
            Text(detail, maxLines: 2, overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }
}

class _RecommendationTile extends StatelessWidget {
  const _RecommendationTile({
    required this.title,
    required this.detail,
    required this.icon,
  });

  final String title;
  final String detail;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(detail),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
