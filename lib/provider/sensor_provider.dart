import 'package:flutter/material.dart';
import 'package:pressure_monitor_app/shared/app_preferences.dart';

class TireSensor {
  final String tireName;
  String? sensorId;
  String? signal;
  bool isAssigned;

  TireSensor({
    required this.tireName,
    this.sensorId,
    this.signal,
    this.isAssigned = false,
  });
}

class TireSensorProvider extends ChangeNotifier {
  final List<TireSensor> _tires = [
    TireSensor(tireName: 'Llanta delantera izquierda'),
    TireSensor(tireName: 'Llanta delantera derecha'),
    TireSensor(tireName: 'Llanta trasera izquierda'),
    TireSensor(tireName: 'Llanta trasera derecha'),
  ];

  List<TireSensor> get tires => _tires;

  // Cargar sensores desde SharedPreferences
  Future<void> loadSensorsFromPrefs() async {
    _tires
        .firstWhere((t) => t.tireName == 'Llanta delantera izquierda')
        .sensorId = await AppPreferences.getMacUpperLeftWheel();
    _tires
        .firstWhere((t) => t.tireName == 'Llanta delantera derecha')
        .sensorId = await AppPreferences.getMacUpperRightWheel();
    _tires
        .firstWhere((t) => t.tireName == 'Llanta trasera izquierda')
        .sensorId = await AppPreferences.getMacBottomLeftWheel();
    _tires.firstWhere((t) => t.tireName == 'Llanta trasera derecha').sensorId =
        await AppPreferences.getMacBottomRightWheel();

    // Marcar como asignado si hay ID
    for (var tire in _tires) {
      tire.isAssigned = tire.sensorId != null && tire.sensorId!.isNotEmpty;
    }

    notifyListeners();
  }

  // Asignar sensor y guardar en SharedPreferences automáticamente
  Future<void> assignSensor(String tireName, String sensorId) async {
    final tire = _tires.firstWhere((t) => t.tireName == tireName);
    tire.sensorId = sensorId;
    tire.isAssigned = true;

    // Guardar según la llanta
    switch (tireName) {
      case "Llanta delantera izquierda":
        await AppPreferences.setMacUpperLeftWheel(sensorId);
        break;
      case "Llanta delantera derecha":
        await AppPreferences.setMacUpperRightWheel(sensorId);
        break;
      case "Llanta trasera izquierda":
        await AppPreferences.setMacBottomLeftWheel(sensorId);
        break;
      case "Llanta trasera derecha":
        await AppPreferences.setMacBottomRightWheel(sensorId);
        break;
    }

    notifyListeners();
  }

  // Quitar sensor y limpiar SharedPreferences
  Future<void> unassignSensor(String tireName) async {
    final tire = _tires.firstWhere((t) => t.tireName == tireName);
    tire.sensorId = null;
    tire.isAssigned = false;

    // Limpiar guardado
    switch (tireName) {
      case "Llanta delantera izquierda":
        await AppPreferences.setMacUpperLeftWheel("");
        break;
      case "Llanta delantera derecha":
        await AppPreferences.setMacUpperRightWheel("");
        break;
      case "Llanta trasera izquierda":
        await AppPreferences.setMacBottomLeftWheel("");
        break;
      case "Llanta trasera derecha":
        await AppPreferences.setMacBottomRightWheel("");
        break;
    }

    notifyListeners();
  }

  // Obtener info de una llanta por nombre
  TireSensor getTire(String tireName) {
    return _tires.firstWhere((t) => t.tireName == tireName);
  }
}
