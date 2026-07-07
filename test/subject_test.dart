import 'package:flutter_test/flutter_test.dart';

import 'package:grade_tracker/models/subject.dart';
import 'package:grade_tracker/providers/subject_provider.dart';

void main() {
  group('Subject grade getter', () {
    test('returns A for marks >= 80', () {
      expect(const Subject(name: 'Math', mark: 80).grade, 'A');
      expect(const Subject(name: 'Math', mark: 95).grade, 'A');
    });

    test('returns B for marks 65–79.99', () {
      expect(const Subject(name: 'Sci', mark: 65).grade, 'B');
      expect(const Subject(name: 'Sci', mark: 79).grade, 'B');
    });

    test('returns C for marks 50–64.99', () {
      expect(const Subject(name: 'Eng', mark: 50).grade, 'C');
      expect(const Subject(name: 'Eng', mark: 64).grade, 'C');
    });

    test('returns F for marks below 50', () {
      expect(const Subject(name: 'Geo', mark: 0).grade, 'F');
      expect(const Subject(name: 'Geo', mark: 49.9).grade, 'F');
    });

    test('private mark field is hidden — only getter exposes it', () {
      const Subject s = Subject(name: 'Bio', mark: 72);
      // No public `_mark` field; only the getter should work.
      expect(s.mark, 72);
    });

    test('isPassing is true only when grade is not F', () {
      expect(const Subject(name: 'a', mark: 80).isPassing, isTrue);
      expect(const Subject(name: 'b', mark: 50).isPassing, isTrue);
      expect(const Subject(name: 'c', mark: 49).isPassing, isFalse);
    });
  });

  group('SubjectProvider', () {
    test('starts empty', () {
      final SubjectProvider p = SubjectProvider();
      expect(p.subjects, isEmpty);
      expect(p.count, 0);
      expect(p.averageMark, 0);
      expect(p.overallGrade, 'F');
    });

    test('addSubject and removeSubjectAt work and notifyListeners fire', () {
      final SubjectProvider p = SubjectProvider();
      int notifications = 0;
      p.addListener(() => notifications++);

      p.addSubject('Math', 90);
      p.addSubject('Sci', 60);
      expect(p.subjects.length, 2);
      expect(p.averageMark, 75);
      expect(p.overallGrade, 'B');

      p.removeSubjectAt(0);
      expect(p.subjects.length, 1);

      expect(notifications, 3);
    });

    test('passingSubjects uses .where() to filter', () {
      final SubjectProvider p = SubjectProvider();
      p.addSubject('Math', 90); // A
      p.addSubject('Sci', 55); // C
      p.addSubject('Geo', 40); // F

      expect(p.passingSubjects.map((Subject s) => s.name).toList(),
          <String>['Math', 'Sci']);
    });
  });
}