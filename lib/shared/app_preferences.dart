import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  // Keys
  static const String _bleRunningKey = "bleRunning";
  static const String _alarmThMinKey = "alarmThMin";
  static const String _alarmThMaxKey = "alarmThMax";
  static const String _alarmNotifyMinKey = "alarmNotifyMin";
  static const String _alarmNotifyMaxKey = "alarmNotifyMax";
  static const String _macUpperRightWheelKey = "macUpperRightWheel";
  static const String _macUpperLeftWheelKey = "macUpperLeftWheel";
  static const String _macBottomRightWheelKey = "macBottomRightWheel";
  static const String _macBottomLeftWheelKey = "macBottomLeftWheel";

  static const String _frontLeftWheelKey = "frontLeftWheel";
  static const String _frontRightWheelKey = "frontRightWheel";
  static const String _rearLeftWheelKey = "rearLeftWheel";
  static const String _rearRightWheelKey = "rearRightWheel";

  // ---- Setters ----

  Future<void> setBleRunning(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_bleRunningKey, value);
  }

  static Future<void> setMacUpperRightWheel(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_macUpperRightWheelKey, value);
  }

  static Future<void> setMacUpperLeftWheel(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_macUpperLeftWheelKey, value);
  }

  static Future<void> setMacBottomRightWheel(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_macBottomRightWheelKey, value);
  }

  static Future<void> setMacBottomLeftWheel(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_macBottomLeftWheelKey, value);
  }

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

  static Future<void> setFrontLeftWheel(double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_frontLeftWheelKey, value);
  }

  static Future<void> setFrontRightWheel(double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_frontRightWheelKey, value);
  }

  static Future<void> setRearLeftWheel(double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_rearLeftWheelKey, value);
  }

  static Future<void> setRearRightWheel(double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_rearRightWheelKey, value);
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

  static Future<String> getMacUpperRightWheel() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_macUpperRightWheelKey) ?? "";
  }

  static Future<String> getMacUpperLeftWheel() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_macUpperLeftWheelKey) ?? "";
  }

  static Future<String> getMacBottomRightWheel() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_macBottomRightWheelKey) ?? "";
  }

  static Future<String> getMacBottomLeftWheel() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_macBottomLeftWheelKey) ?? "";
  }

  Future<bool> getBleRunning() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_bleRunningKey) ?? true; // valor por defecto true
  }

  static Future<double> getFrontLeftWheel() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_frontLeftWheelKey) ?? 0.0;
  }

  static Future<double> getFrontRightWheel() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_frontRightWheelKey) ?? 0.0;
  }

  static Future<double> getRearLeftWheel() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_rearLeftWheelKey) ?? 0.0;
  }

  static Future<double> getRearRightWheel() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_rearRightWheelKey) ?? 0.0;
  }
}
