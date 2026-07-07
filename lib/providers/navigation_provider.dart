import 'package:flutter/foundation.dart';

/// Provider that owns the currently-selected bottom navigation index.
class NavigationProvider extends ChangeNotifier {
  int _index = 0;

  int get index => _index;

  void setIndex(int newIndex) {
    if (_index == newIndex) return;
    _index = newIndex;
    notifyListeners();
  }
}