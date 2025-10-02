import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class BleProvider extends ChangeNotifier {
  final Map<String, String?> _tireDevices = {
    "llanta_delantera_derecha": null,
    "llanta_delantera_izquierda": null,
    "llanta_trasera_derecha": null,
    "llanta_trasera_izquierda": null,
  };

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
    notifyListeners(); // Notifica que el escaneo ha comenzado

    debugPrint("Iniciando escaneo de descubrimiento (5 segundos)...");

    try {
      await FlutterBluePlus.startScan(
        timeout: const Duration(seconds: 5),
        androidUsesFineLocation: true,
      );

      final discoverySub = FlutterBluePlus.scanResults.listen((results) {
        for (ScanResult r in results) {
          final deviceId = r.device.remoteId.toString();

          if (deviceId.isNotEmpty &&
              !_discoveredDevices.containsKey(deviceId)) {
            _discoveredDevices[deviceId] = r.device;

            final localName = r.advertisementData.localName.isEmpty
                ? 'N/A'
                : r.advertisementData.localName;

            debugPrint(
                "Dispositivo encontrado: MAC=$deviceId, Nombre=$localName");
          }
        }
        notifyListeners(); // Notifica para actualizar la lista en tiempo real si es necesario
      });

      // Espera a que el escaneo termine
      await FlutterBluePlus.isScanning.where((val) => val == false).first;

      await discoverySub.cancel();
    } catch (e) {
      debugPrint("Error durante el escaneo: $e");
    } finally {
      _isScanning = false;
      debugPrint(
          "Escaneo de descubrimiento finalizado. Dispositivos únicos: ${_discoveredDevices.length}");
      notifyListeners(); // Notifica que el escaneo ha terminado
    }
  }

  void startContinuousRead() {
    stopScan();
    _foundTires.clear();
    notifyListeners();

    debugPrint("Iniciando escaneo de lectura continua...");

    FlutterBluePlus.startScan(
      androidUsesFineLocation: true,
    );

    _scanSub = FlutterBluePlus.scanResults.listen((results) {
      for (ScanResult r in results) {
        final deviceId = r.device.remoteId.toString();

        _tireDevices.forEach((tireName, tireId) {
          if (tireId != null && tireId == deviceId.toUpperCase()) {
            final data = r.advertisementData;

            debugPrint("--- BEACON ENCONTRADO: $tireName ---");
            debugPrint("ID/MAC: $deviceId");
            debugPrint("RSSI: ${r.rssi}");

            debugPrint("Nombre del Dispositivo (LocalName): ${data.localName}");
            debugPrint("Manufacturer Data: ${data.manufacturerData}");
            debugPrint("Service Data: ${data.serviceData}");
            debugPrint("----------------------------------");

            _foundTires[tireName] = r;
            notifyListeners();
          }
        });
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
