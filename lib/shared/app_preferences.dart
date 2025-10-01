import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  // Keys
  static const String _alarmThMinKey = "alarmThMin";
  static const String _alarmThMaxKey = "alarmThMax";
  static const String _alarmNotifyMinKey = "alarmNotifyMin";
  static const String _alarmNotifyMaxKey = "alarmNotifyMax";

  // ---- Setters ----
  static Future<void> setAlarmThMin(double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_alarmThMinKey, value);
  }

  static Future<void> setAlarmThMax(double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_alarmThMaxKey, value);
  }

  static Future<void> setAlarmNotifyMin(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_alarmNotifyMinKey, value);
  }

  static Future<void> setAlarmNotifyMax(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_alarmNotifyMaxKey, value);
  }

  // ---- Getters ----
  static Future<double> getAlarmThMin() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_alarmThMinKey) ?? 25.0;
  }

  static Future<double> getAlarmThMax() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_alarmThMaxKey) ?? 35.0;
  }

  static Future<bool> getAlarmNotifyMin() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_alarmNotifyMinKey) ?? false;
  }

  static Future<bool> getAlarmNotifyMax() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_alarmNotifyMaxKey) ?? false;
  }
}
