import 'package:flutter/material.dart';
import 'package:pressure_monitor_app/components/pressure_gauge.dart';

class CarScreen extends StatelessWidget {
  const CarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double containerSize = MediaQuery.of(context).size.width * 0.9;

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
                      child: const PressureGauge(value: 25),
                    ),
                    Positioned(
                      top: containerSize * 0.04,
                      right: containerSize * 0.04,
                      child: const PressureGauge(value: 33),
                    ),
                    Positioned(
                      bottom: containerSize * 0.04,
                      left: containerSize * 0.04,
                      child: const PressureGauge(value: 33),
                    ),
                    Positioned(
                      bottom: containerSize * 0.04,
                      right: containerSize * 0.04,
                      child: const PressureGauge(value: 36),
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
