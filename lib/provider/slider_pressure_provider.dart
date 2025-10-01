import 'package:flutter/material.dart';

class SliderPressureProvider extends ChangeNotifier {
  RangeValues _range = const RangeValues(25, 35);
  bool _highAlarm = false;
  bool _lowAlarm = false;

  // Getters
  RangeValues get range => _range;
  bool get highAlarm => _highAlarm;
  bool get lowAlarm => _lowAlarm;

  // Setters
  void setRange(RangeValues newRange) {
    _range = newRange;
    notifyListeners();
  }

  void setHighAlarm(bool value) {
    _highAlarm = value;
    notifyListeners();
  }

  void setLowAlarm(bool value) {
    _lowAlarm = value;
    notifyListeners();
  }
}
