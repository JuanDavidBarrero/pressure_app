import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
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

  @override
  void initState() {
    super.initState();

    // Cada 10 segundos actualiza las presiones con valores aleatorios
    _timer = Timer.periodic(const Duration(seconds: 20), (timer) {
      final provider = context.read<CurrentPressureProvider>();
      provider.updatePressure("frontLeft", _random.nextInt(50).toDouble());
      provider.updatePressure("frontRight", _random.nextInt(50).toDouble());
      provider.updatePressure("rearLeft", _random.nextInt(50).toDouble());
      provider.updatePressure("rearRight", _random.nextInt(50).toDouble());
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancela el timer cuando se destruye la pantalla
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double containerSize = MediaQuery.of(context).size.width * 0.9;

    final currentProvider = Provider.of<CurrentPressureProvider>(context);
    final sliderProvider = Provider.of<SliderPressureProvider>(context);

    return Center(
      child: SizedBox(
        width: containerSize,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Presión actual',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 40),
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
          ],
        ),
      ),
    );
  }
}
