# Student Grade Tracker

A small Flutter app that lets a student add subjects with marks, see their
letter grade, swipe to delete them, and view a live summary — all with
custom light/dark themes and Provider-only state management.

## Features

- **3 screens** wired through a `NavigationBar`:
  - **Add Subject** — a form with name + mark, validates that the name is
    not empty and the mark is between 0 and 100.
  - **Subjects** — every subject rendered with `ListView.builder`, each
    row is a `Dismissible` (swipe right-to-left to delete).
  - **Summary** — total subjects, average mark, passing-subject count,
    and overall letter grade. Updates live as the list changes.
- **Theme toggle** in the AppBar (light ↔ dark), built from custom
  `ThemeData` — no default themes.
- **All colors come from `Theme.of(context).colorScheme.*`** — there are
  no hardcoded colors in the screens.
- **Provider-only state management** — `SubjectProvider`, `ThemeProvider`,
  and `NavigationProvider`. **No `setState` anywhere in the app.**

## Project structure

```
lib/
  main.dart                       App entry + MultiProvider + HomeShell
  models/
    subject.dart                  Subject with private _mark + grade getter
  providers/
    subject_provider.dart         List<Subject>, .where(), averages
    theme_provider.dart           Light/dark ThemeMode
    navigation_provider.dart      Bottom nav index
  theme/
    app_theme.dart                Custom light + dark ThemeData
  screens/
    add_subject_screen.dart       Form + validation
    subject_list_screen.dart      ListView.builder + Dismissible
    summary_screen.dart           Live summary tiles
  widgets/
    grade_badge.dart              Small reusable badge
test/
  subject_test.dart               Unit tests for Subject + Provider
```

## Requirements

- Flutter SDK >= 3.10
- Dart SDK >= 3.0

## How to run

```bash
cd grade_tracker
flutter pub get
flutter run
```

To run the unit tests:

```bash
flutter test
```

## Subject class

```dart
class Subject {
  final String name;
  final double _mark;          // private

  double get mark => _mark;    // read access via getter
  String get grade {
    if (_mark >= 80) return 'A';
    if (_mark >= 65) return 'B';
    if (_mark >= 50) return 'C';
    return 'F';
  }
}
```

## `.where()` usage

`SubjectProvider.passingSubjects` filters the list with `.where()`:

```dart
List<Subject> get passingSubjects =>
    _subjects.where((s) => s.isPassing).toList(growable: false);
```

`averageMark` uses `.map()` to project marks before reducing them:

```dart
final total = _subjects.map((s) => s.mark).reduce((a, b) => a + b);
```

## Self-check (matches the assignment checklist)

- [x] `Subject` has a private `_mark` field and a `grade` getter
- [x] `.map()` and `.where()` are both used (in `SubjectProvider`)
- [x] Form validates empty name and marks outside 0–100
- [x] `Dismissible` deletes subjects
- [x] Both light + dark themes work and no colors are hardcoded
- [x] **Zero** `setState` calls in the entire app
- [x] Public GitHub repo with 3+ conventional commits (`feat:`, `fix:`,
      `docs:`) and a README