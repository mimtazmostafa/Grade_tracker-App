import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/subject.dart';
import '../providers/subject_provider.dart';

/// Screen 2 — a list of all subjects with swipe-to-delete.
class SubjectListScreen extends StatelessWidget {
  const SubjectListScreen({super.key});

  Color _gradeColor(BuildContext context, String grade) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    switch (grade) {
      case 'A':
        return colors.primary;
      case 'B':
        return colors.tertiary;
      case 'C':
        return colors.secondary;
      default:
        return colors.error;
    }
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;

    return Consumer<SubjectProvider>(
      builder: (BuildContext context, SubjectProvider provider, _) {
        final List<Subject> subjects = provider.subjects;

        if (subjects.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Icon(
                    Icons.menu_book_outlined,
                    size: 72,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'No subjects yet',
                    style: text.titleLarge?.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Add a subject from the "Add" tab to see it here.',
                    textAlign: TextAlign.center,
                    style: text.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: subjects.length,
          itemBuilder: (BuildContext context, int index) {
            final Subject subject = subjects[index];
            final Color gradeColor = _gradeColor(context, subject.grade);

            return Dismissible(
              key: ValueKey<String>('${subject.name}-$index'),
              direction: DismissDirection.endToStart,
              background: Container(
                color: colors.errorContainer,
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Icon(
                  Icons.delete_outline,
                  color: colors.onErrorContainer,
                ),
              ),
              onDismissed: (_) {
                final String name = subject.name;
                provider.removeSubjectAt(index);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Removed "$name"')),
                );
              },
              child: Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: gradeColor,
                    foregroundColor: colors.onPrimary,
                    child: Text(
                      subject.grade,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  title: Text(
                    subject.name,
                    style: text.titleMedium?.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  subtitle: Text(
                    'Mark: ${subject.mark.toStringAsFixed(1)}',
                    style: text.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  trailing: Icon(
                    Icons.swipe_left,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
