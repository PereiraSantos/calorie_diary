import 'package:flutter/material.dart';

class KcalTotal with ChangeNotifier {
  int _totalKcal = 0;
  int _kcal = 0;

  int get totalKcal => _totalKcal;
  int get kcal => _kcal;

  void update(int value) {
    _totalKcal = value;
    notifyListeners();
  }

  void updateKcal(int value) {
    _kcal = value;
    notifyListeners();
  }
}
