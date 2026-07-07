import 'package:flutter/foundation.dart';

import '../models/subject.dart';

/// Provider that owns the canonical list of [Subject]s for the app.
///
/// All mutations go through [addSubject] / [removeSubject] so any
/// `Consumer`/`Selector` rebuilding is driven by `notifyListeners`
/// — there is no `setState` anywhere in the app.
class SubjectProvider extends ChangeNotifier {
  final List<Subject> _subjects = <Subject>[];

  /// Unmodifiable view of the current subjects list.
  List<Subject> get subjects => List<Subject>.unmodifiable(_subjects);

  int get count => _subjects.length;

  bool get isEmpty => _subjects.isEmpty;

  /// Subjects with a passing grade — uses `.where()` per assignment spec.
  List<Subject> get passingSubjects =>
      _subjects.where((Subject s) => s.isPassing).toList(growable: false);

  /// Average mark across all subjects, or 0 when there are none.
  double get averageMark {
    if (_subjects.isEmpty) return 0;
    final double total = _subjects
        .map((Subject s) => s.mark)
        .reduce((double a, double b) => a + b);
    return total / _subjects.length;
  }

  /// Overall letter grade for the average mark.
  String get overallGrade {
    final double avg = averageMark;
    if (avg >= 80) return 'A';
    if (avg >= 65) return 'B';
    if (avg >= 50) return 'C';
    return 'F';
  }

  void addSubject(String name, double mark) {
    _subjects.add(Subject(name: name, mark: mark));
    notifyListeners();
  }

  void removeSubjectAt(int index) {
    if (index >= 0 && index < _subjects.length) {
      _subjects.removeAt(index);
      notifyListeners();
    }
  }

  void clearAll() {
    _subjects.clear();
    notifyListeners();
  }
}
