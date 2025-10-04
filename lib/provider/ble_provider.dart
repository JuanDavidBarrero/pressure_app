import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:pressure_monitor_app/provider/current_pressure_provider.dart';
import 'package:pressure_monitor_app/provider/slider_pressure_provider.dart';
import 'package:pressure_monitor_app/service/notification_service.dart';
import 'package:pressure_monitor_app/shared/app_preferences.dart';
import 'package:provider/provider.dart';

class BleProvider extends ChangeNotifier {
  final Map<String, String?> _tireDevices = {
    "llanta_delantera_derecha": null,
    "llanta_delantera_izquierda": null,
    "llanta_trasera_derecha": null,
    "llanta_trasera_izquierda": null,
  };

  BleProvider() {
    _loadSavedTireIds();
  }

  Future<void> _loadSavedTireIds() async {
    final upperLeft = await AppPreferences.getMacUpperLeftWheel();
    final upperRight = await AppPreferences.getMacUpperRightWheel();
    final bottomLeft = await AppPreferences.getMacBottomLeftWheel();
    final bottomRight = await AppPreferences.getMacBottomRightWheel();

    if (upperLeft.isNotEmpty) {
      _tireDevices["llanta_delantera_izquierda"] = upperLeft;
    }
    if (upperRight.isNotEmpty) {
      _tireDevices["llanta_delantera_derecha"] = upperRight;
    }
    if (bottomLeft.isNotEmpty) {
      _tireDevices["llanta_trasera_izquierda"] = bottomLeft;
    }
    if (bottomRight.isNotEmpty) {
      _tireDevices["llanta_trasera_derecha"] = bottomRight;
    }

    notifyListeners();
  }

  void printTireDevices() {
    debugPrint("------ Estado de llantas ------");
    _tireDevices.forEach((key, value) {
      debugPrint("$key: ${value ?? 'No asignado'}");
    });
    debugPrint("-------------------------------");
  }

  final Map<String, ScanResult> _foundTires = {};
  Map<String, ScanResult> get foundTires => _foundTires;

  final Map<String, BluetoothDevice> _discoveredDevices = {};
  Map<String, BluetoothDevice> get discoveredDevices => _discoveredDevices;

  bool _isScanning = false;
  bool get isScanning => _isScanning;

  StreamSubscription<List<ScanResult>>? _scanSub;

  StreamSubscription<String>? _logSub;

  @override
  void dispose() {
    _scanSub?.cancel();
    _logSub?.cancel();
    super.dispose();
  }

  void setTireId(String tireKey, String id) {
    if (_tireDevices.containsKey(tireKey)) {
      _tireDevices[tireKey] = id.trim().toUpperCase();
      notifyListeners();
      debugPrint("ID de $tireKey seteado a: $id");
    } else {
      debugPrint("Error: Clave de llanta no válida: $tireKey");
    }
  }

  Future<void> discoverDevices() async {
    // Si ya está escaneando, no hagas nada.
    if (_isScanning) return;

    await stopScan();
    _discoveredDevices.clear();
    _isScanning = true;
    notifyListeners();

    debugPrint("Iniciando escaneo de descubrimiento (5 segundos)...");

    try {
      await FlutterBluePlus.startScan(
        timeout: const Duration(seconds: 10),
        androidUsesFineLocation: true,
      );

      final discoverySub = FlutterBluePlus.scanResults.listen((results) {
        for (ScanResult r in results) {
          final deviceId = r.device.remoteId.toString();
          final localName = r.advertisementData.advName;

          if (localName == "BR" &&
              deviceId.isNotEmpty &&
              !_discoveredDevices.containsKey(deviceId)) {
            _discoveredDevices[deviceId] = r.device;
            debugPrint(
                "Dispositivo BR encontrado: MAC=$deviceId, Nombre=$localName");
          }
        }
        notifyListeners();
      });

      // Espera a que el escaneo termine
      await FlutterBluePlus.isScanning.where((val) => val == false).first;

      await discoverySub.cancel();
    } catch (e) {
      debugPrint("Error durante el escaneo: $e");
    } finally {
      _isScanning = false;
      debugPrint(
          "Escaneo finalizado. Dispositivos BR únicos: ${_discoveredDevices.length}");
      notifyListeners();
    }
  }

  //0x 80 1F 19 00 92 14 95
  //0x80 status
  //0x1F battery
  //0x19 temperature
  //0x0092 pressure
  //0x1495 crc
  void startContinuousRead(BuildContext context) {
    stopScan();
    _foundTires.clear();
    notifyListeners();
    debugPrint("Iniciando escaneo de lectura continua...");
    FlutterBluePlus.startScan(androidUsesFineLocation: true);
    final currentProvider =
        Provider.of<CurrentPressureProvider>(context, listen: false);
    final slider = Provider.of<SliderPressureProvider>(context, listen: false);

    _scanSub = FlutterBluePlus.scanResults.listen((results) {
      for (ScanResult r in results) {
        final deviceId = r.device.remoteId.toString().toUpperCase();

        // Buscar si esta MAC está asociada a una llanta
        final tireEntry = _tireDevices.entries.firstWhere(
          (entry) => entry.value?.toUpperCase() == deviceId,
          orElse: () => const MapEntry('', null),
        );

        if (tireEntry.key.isNotEmpty) {
          final tireName = tireEntry.key;
          final data = r.advertisementData;

          // Reconstruir manufacturer payload (incluyendo companyId)
          final List<int> fullManuf = [];
          data.manufacturerData.forEach((companyId, bytes) {
            fullManuf.add(companyId & 0xFF);
            fullManuf.add((companyId >> 8) & 0xFF);
            fullManuf.addAll(bytes);
          });

          if (fullManuf.length >= 7) {
            // Bytes 4 y 5 = presión
            int pressureRaw = (fullManuf[3] << 8) | fullManuf[4];
            double pressurePsi =
                pressureRaw / 10.0; // Ajusta según tu escala real

            debugPrint("--- BEACON: $tireName ---");
            debugPrint(
                "Presión cruda: 0x${pressureRaw.toRadixString(16).toUpperCase()}");
            debugPrint("Presión: $pressurePsi PSI");
            debugPrint("----------------------------------");

            // Actualiza en el provider según la llanta
            final tireNameMap = {
              "llanta_delantera_izquierda": "frontLeft",
              "llanta_delantera_derecha": "frontRight",
              "llanta_trasera_izquierda": "rearLeft",
              "llanta_trasera_derecha": "rearRight",
            };
            final normalizedTireName = tireNameMap[tireName] ?? tireName;

            currentProvider.updatePressure(normalizedTireName, pressurePsi);

            if (pressurePsi < slider.range.start) {
              NotificationService().showNotification(
                "Presión baja",
                "La rueda $tireName tiene BAJA presión (${pressurePsi.toStringAsFixed(1)} PSI)",
              );
            } else if (pressurePsi > slider.range.end) {
              NotificationService().showNotification(
                "Presión alta",
                "La rueda $tireName tiene ALTA presión (${pressurePsi.toStringAsFixed(1)} PSI)",
              );
            }
          }

          _foundTires[tireName] = r;
          notifyListeners();
        }
      }
    });
  }

  void clearDiscoveredDevices() {
    _discoveredDevices.clear();
    notifyListeners();
  }

  Future<void> stopScan() async {
    if (FlutterBluePlus.isScanningNow) {
      await FlutterBluePlus.stopScan();
    }
    _scanSub?.cancel();
    _scanSub = null;
    debugPrint("Escaneo detenido.");
  }
}
