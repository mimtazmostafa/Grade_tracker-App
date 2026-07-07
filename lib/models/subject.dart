/// A single subject with a name and a private mark.
///
/// The mark is kept private — read access is provided through the
/// [mark] getter, and the derived letter [grade] is computed on demand.
class Subject {
  final String name;
  final double _mark;

  const Subject({required this.name, required double mark}) : _mark = mark;

  /// Numeric mark (0–100).
  double get mark => _mark;

  /// Letter grade derived from the mark:
  /// A (>=80), B (>=65), C (>=50), F (otherwise).
  String get grade {
    if (_mark >= 80) return 'A';
    if (_mark >= 65) return 'B';
    if (_mark >= 50) return 'C';
    return 'F';
  }

  /// True when the subject's grade is A, B, or C (i.e., >=50).
  bool get isPassing => _mark >= 50;

  Map<String, dynamic> toJson() => {'name': name, 'mark': _mark};

  factory Subject.fromJson(Map<String, dynamic> json) =>
      Subject(name: json['name'] as String, mark: (json['mark'] as num).toDouble());

  @override
  String toString() => 'Subject(name: $name, mark: $_mark, grade: $grade)';
}
