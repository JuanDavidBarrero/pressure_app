import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:pressure_monitor_app/provider/ble_provider.dart';
import 'package:pressure_monitor_app/service/notification_service.dart';
import 'package:pressure_monitor_app/shared/app_preferences.dart';
import 'package:provider/provider.dart';
import 'package:pressure_monitor_app/components/pressure_gauge.dart';
import 'package:pressure_monitor_app/provider/current_pressure_provider.dart';
import 'package:pressure_monitor_app/provider/slider_pressure_provider.dart';

class CarScreen extends StatefulWidget {
  const CarScreen({super.key});

  @override
  State<CarScreen> createState() => _CarScreenState();
}

class _CarScreenState extends State<CarScreen> {
  Timer? _timer;
  final _random = Random();
  bool _bleRunning = true;

  @override
  void initState() {
    super.initState();

    AppPreferences().getBleRunning().then((value) {
      setState(() {
        _bleRunning = value;
        if (_bleRunning) {
          _startTimer();
        }
      });
    });
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 50), (timer) {
      final provider = context.read<CurrentPressureProvider>();
      final slider = context.read<SliderPressureProvider>();

      final tireNamesEs = {
        "frontLeft": "delantera izquierda",
        "frontRight": "delantera derecha",
        "rearLeft": "trasera izquierda",
        "rearRight": "trasera derecha",
      };

      final pressures = {
        "frontLeft": _random.nextInt(50).toDouble(),
        "frontRight": _random.nextInt(50).toDouble(),
        "rearLeft": _random.nextInt(50).toDouble(),
        "rearRight": _random.nextInt(50).toDouble(),
      };

      pressures.forEach((tire, value) {
        provider.updatePressure(tire, value);

        if (value < slider.range.start) {
          NotificationService().showNotification(
            "Presión baja",
            "La rueda ${tireNamesEs[tire]} tiene BAJA presión (${value.toStringAsFixed(1)} PSI)",
          );
        } else if (value > slider.range.end) {
          NotificationService().showNotification(
            "Presión alta",
            "La rueda ${tireNamesEs[tire]} tiene ALTA presión (${value.toStringAsFixed(1)} PSI)",
          );
        }
      });
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    _stopTimer();
    super.dispose();
  }

  void _toggleBle() async {
    final bleProvider = context.read<BleProvider>();

    if (_bleRunning) {
      // bleProvider.stopScan();
      print("BLE detenido");
      _stopTimer();
    } else {
      bleProvider.printTireDevices();
      print("BLE iniciado");
      _startTimer();
    }

    setState(() {
      _bleRunning = !_bleRunning;
    });

    await AppPreferences().setBleRunning(_bleRunning);
  }

  @override
  Widget build(BuildContext context) {
    final double containerSize = MediaQuery.of(context).size.width * 0.9;
    final currentProvider = Provider.of<CurrentPressureProvider>(context);
    final sliderProvider = Provider.of<SliderPressureProvider>(context);

    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Presión actual',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Container(
                width: containerSize,
                height: containerSize,
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Transform.rotate(
                      angle: 0,
                      child: Image.asset(
                        'images/HondaCrv.png',
                        width: containerSize * 1.2,
                        height: containerSize * 1.2,
                        fit: BoxFit.contain,
                      ),
                    ),
                    Positioned(
                      top: containerSize * 0.04,
                      left: containerSize * 0.04,
                      child: PressureGauge(
                        tireName: 'frontLeft',
                        currentProvider: currentProvider,
                        sliderProvider: sliderProvider,
                      ),
                    ),
                    Positioned(
                      top: containerSize * 0.04,
                      right: containerSize * 0.04,
                      child: PressureGauge(
                        tireName: 'frontRight',
                        currentProvider: currentProvider,
                        sliderProvider: sliderProvider,
                      ),
                    ),
                    Positioned(
                      bottom: containerSize * 0.04,
                      left: containerSize * 0.04,
                      child: PressureGauge(
                        tireName: 'rearLeft',
                        currentProvider: currentProvider,
                        sliderProvider: sliderProvider,
                      ),
                    ),
                    Positioned(
                      bottom: containerSize * 0.04,
                      right: containerSize * 0.04,
                      child: PressureGauge(
                        tireName: 'rearRight',
                        currentProvider: currentProvider,
                        sliderProvider: sliderProvider,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            startButton(),
          ],
        ),
      ),
    );
  }

  ElevatedButton startButton() {
    return ElevatedButton.icon(
      onPressed: _toggleBle,
      icon: const Icon(
        Icons.power_settings_new,
        size: 24,
        color: Colors.white,
      ),
      label: Text(
        _bleRunning ? 'Detener lecturas' : 'Iniciar monitoreo',
        style: const TextStyle(fontSize: 18, color: Colors.white),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor:
            _bleRunning ? const Color(0xFF27272A) : const Color(0xFF1173D4),
        padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(40),
        ),
        elevation: 0,
      ),
    );
  }
}
