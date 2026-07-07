import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/subject_provider.dart';

/// Screen 1 — a form to add a new subject (name + mark).
class AddSubjectScreen extends StatefulWidget {
  const AddSubjectScreen({super.key});

  @override
  State<AddSubjectScreen> createState() => _AddSubjectScreenState();
}

class _AddSubjectScreenState extends State<AddSubjectScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _markController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _markController.dispose();
    super.dispose();
  }

  void _submit() {
    final FormState? form = _formKey.currentState;
    if (form == null || !form.validate()) return;

    final String name = _nameController.text.trim();
    final double mark = double.parse(_markController.text.trim());

    context.read<SubjectProvider>().addSubject(name, mark);

    _nameController.clear();
    _markController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Added "$name" with mark $mark')),
    );
  }

  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a subject name';
    }
    return null;
  }

  String? _validateMark(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a mark';
    }
    final double? parsed = double.tryParse(value.trim());
    if (parsed == null) {
      return 'Mark must be a number';
    }
    if (parsed < 0 || parsed > 100) {
      return 'Mark must be between 0 and 100';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text('Add a new subject', style: text.headlineSmall),
            const SizedBox(height: 8),
            Text(
              'Enter the subject name and the mark (0–100). The grade will be '
              'calculated automatically.',
              style: text.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Subject name',
                prefixIcon: Icon(Icons.book_outlined),
              ),
              validator: _validateName,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _markController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Mark (0–100)',
                prefixIcon: Icon(Icons.score_outlined),
              ),
              validator: _validateMark,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.add),
              label: const Text('Add subject'),
            ),
          ],
        ),
      ),
    );
  }
}
