import 'package:flutter/material.dart';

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

  // Asignar un sensor a una llanta
  void assignSensor(String tireName, String sensorId) {
    final tire = _tires.firstWhere((t) => t.tireName == tireName);
    tire.sensorId = sensorId;
    tire.isAssigned = true;
    notifyListeners();
  }

  // Quitar sensor de una llanta
  void unassignSensor(String tireName) {
    final tire = _tires.firstWhere((t) => t.tireName == tireName);
    tire.sensorId = null;
    tire.isAssigned = false;
    notifyListeners();
  }

  // Obtener info de una llanta por nombre
  TireSensor getTire(String tireName) {
    return _tires.firstWhere((t) => t.tireName == tireName);
  }
}
