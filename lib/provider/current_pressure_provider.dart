import 'package:flutter/material.dart';
import 'package:pressure_monitor_app/shared/app_preferences.dart';

class CurrentPressureProvider extends ChangeNotifier {
  // Mapa con valores iniciales de presión por llanta (ejemplo en PSI)
  final Map<String, double?> _pressures = {
    'frontLeft': 38, // Llanta delantera izquierda
    'frontRight': 32, // Llanta delantera derecha
    'rearLeft': 30, // Llanta trasera izquierda
    'rearRight': 15, // Llanta trasera derecha
  };

  CurrentPressureProvider() {
    _loadCurrentPressure();
  }

  // Getter de presiones
  double? getPressure(String tire) => _pressures[tire];

  // Actualizar presión de una llanta específica
  void updatePressure(String tire, double newValue) async {
    if (_pressures.containsKey(tire)) {
      _pressures[tire] = newValue;

      switch (tire) {
        case 'frontLeft':
          await AppPreferences.setFrontLeftWheel(newValue);
          break;
        case 'frontRight':
          await AppPreferences.setFrontRightWheel(newValue);
          break;
        case 'rearLeft':
          await AppPreferences.setRearLeftWheel(newValue);
          break;
        case 'rearRight':
          await AppPreferences.setRearRightWheel(newValue);
          break;
      }

      notifyListeners();
    }
  }

  void _loadCurrentPressure() async {
    final upperLeft = await AppPreferences.getFrontLeftWheel() ?? 0.0;
    final upperRight = await AppPreferences.getFrontRightWheel() ?? 0.0;
    final bottomLeft = await AppPreferences.getRearLeftWheel() ?? 0.0;
    final bottomRight = await AppPreferences.getRearRightWheel() ?? 0.0;

    _pressures["frontLeft"] = upperLeft;
    _pressures["frontRight"] = upperRight;
    _pressures["rearLeft"] = bottomLeft;
    _pressures["rearRight"] = bottomRight;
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
