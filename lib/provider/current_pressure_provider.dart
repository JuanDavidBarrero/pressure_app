import 'package:flutter/material.dart';

class CurrentPressureProvider extends ChangeNotifier {
  // Mapa con valores iniciales de presión por llanta (ejemplo en PSI)
  final Map<String, double?> _pressures = {
    'frontLeft': 38, // Llanta delantera izquierda
    'frontRight': 32, // Llanta delantera derecha
    'rearLeft': 30, // Llanta trasera izquierda
    'rearRight': 15, // Llanta trasera derecha
  };

  // Getter de presiones
  double? getPressure(String tire) => _pressures[tire];

  // Actualizar presión de una llanta específica
  void updatePressure(String tire, double newValue) {
    if (_pressures.containsKey(tire)) {
      _pressures[tire] = newValue;
      notifyListeners();
    }
  }

  // Limpiar presión de una llanta específica
  void clearPressure(String tire) {
    if (_pressures.containsKey(tire)) {
      _pressures[tire] = null;
      notifyListeners();
    }
  }

  // Limpiar todas las presiones
  void clearAll() {
    for (var key in _pressures.keys) {
      _pressures[key] = null;
    }
    notifyListeners();
  }
}
