import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pressure_monitor_app/components/pressure_gauge.dart';
import 'package:pressure_monitor_app/provider/current_pressure_provider.dart';
import 'package:pressure_monitor_app/provider/slider_pressure_provider.dart';

class CarScreen extends StatelessWidget {
  const CarScreen({super.key});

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
