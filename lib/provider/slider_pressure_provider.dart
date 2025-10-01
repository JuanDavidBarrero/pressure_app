import 'package:flutter/material.dart';
import 'package:pressure_monitor_app/shared/app_preferences.dart';

class SliderPressureProvider extends ChangeNotifier {
  RangeValues _range = const RangeValues(25, 35);
  bool _lowAlarm = false;
  bool _highAlarm = false;

  SliderPressureProvider() {
    _loadPreferences();
  }

  // Getters
  RangeValues get range => _range;
  bool get lowAlarm => _lowAlarm;
  bool get highAlarm => _highAlarm;

  // Setters con persistencia
  Future<void> setRange(RangeValues newRange) async {
    _range = newRange;
    await AppPreferences.setAlarmThMin(newRange.start);
    await AppPreferences.setAlarmThMax(newRange.end);
    notifyListeners();
  }

  Future<void> setLowAlarm(bool value) async {
    _lowAlarm = value;
    await AppPreferences.setAlarmNotifyMin(value);
    notifyListeners();
  }

  Future<void> setHighAlarm(bool value) async {
    _highAlarm = value;
    await AppPreferences.setAlarmNotifyMax(value);
    notifyListeners();
  }

  // Cargar valores guardados
  Future<void> _loadPreferences() async {
    final min = await AppPreferences.getAlarmThMin();
    final max = await AppPreferences.getAlarmThMax();
    final low = await AppPreferences.getAlarmNotifyMin();
    final high = await AppPreferences.getAlarmNotifyMax();

    _range = RangeValues(min, max);
    _lowAlarm = low;
    _highAlarm = high;

    notifyListeners();
  }
}
