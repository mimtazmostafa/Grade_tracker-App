import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/subject_provider.dart';

/// Screen 3 — a live summary: totals, average, and overall grade.
class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  Widget _statTile({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String value,
  }) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: <Widget>[
            CircleAvatar(
              backgroundColor: colors.primaryContainer,
              foregroundColor: colors.onPrimaryContainer,
              child: Icon(icon),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    label,
                    style: text.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: text.headlineSmall?.copyWith(
                      color: colors.onSurface,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;

    return Consumer<SubjectProvider>(
      builder: (BuildContext context, SubjectProvider provider, _) {
        final String overall = provider.overallGrade;
        final double avg = provider.averageMark;
        final int passing = provider.passingSubjects.length;
        final int total = provider.count;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text('Result Summary', style: text.headlineSmall),
              const SizedBox(height: 4),
              Text(
                'Updates live as you add or remove subjects.',
                style: text.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),
              _statTile(
                context: context,
                icon: Icons.menu_book_outlined,
                label: 'Total subjects',
                value: '$total',
              ),
              _statTile(
                context: context,
                icon: Icons.stacked_bar_chart_outlined,
                label: 'Average mark',
                value: total == 0
                    ? '—'
                    : '${avg.toStringAsFixed(1)} / 100',
              ),
              _statTile(
                context: context,
                icon: Icons.check_circle_outline,
                label: 'Passing subjects (grade >= C)',
                value: '$passing',
              ),
              const SizedBox(height: 8),
              Card(
                color: colors.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: <Widget>[
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: colors.primary,
                        foregroundColor: colors.onPrimary,
                        child: Text(
                          total == 0 ? '—' : overall,
                          style: text.headlineMedium?.copyWith(
                            color: colors.onPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Overall grade',
                              style: text.titleMedium?.copyWith(
                                color: colors.onPrimaryContainer,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              total == 0
                                  ? 'Add subjects to see your overall grade.'
                                  : 'Based on the average mark across $total '
                                        'subject${total == 1 ? '' : 's'}.',
                              style: text.bodyMedium?.copyWith(
                                color: colors.onPrimaryContainer,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
