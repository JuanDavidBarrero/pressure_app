import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:pressure_monitor_app/provider/current_pressure_provider.dart';
import 'package:pressure_monitor_app/provider/slider_pressure_provider.dart';

class PressureGauge extends StatelessWidget {
  final String tireName; // Llanta a la que corresponde este gauge
  final CurrentPressureProvider currentProvider;
  final SliderPressureProvider sliderProvider;

  const PressureGauge({
    super.key,
    required this.tireName,
    required this.currentProvider,
    required this.sliderProvider,
  });

  Color _getColor(double value, double min, double max) {
    if (value >= min && value <= max) {
      return const Color.fromARGB(255, 34, 150, 243); // azul/gris OK
    }
    return const Color.fromARGB(255, 233, 60, 60); // rojo fuera de rango
  }

  double _getPercent(double value) {
    return (value / 50).clamp(0, 1);
  }

  @override
  Widget build(BuildContext context) {
    final currentValue = currentProvider.getPressure(tireName) ?? 0;
    final range = sliderProvider.range;

    return CircularPercentIndicator(
      radius: 50.0,
      lineWidth: 10.0,
      percent: _getPercent(currentValue),
      animation: true, // activa la animación
      animateFromLastPercent: true, // hace que se mueva desde el valor anterior
      animationDuration: 800, // duración en ms (0.8s)
      center: RichText(
        text: TextSpan(
          style: const TextStyle(color: Colors.white, fontSize: 24),
          children: [
            TextSpan(
              text: currentValue.toStringAsFixed(0),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
            ),
            const TextSpan(
              text: ' PSI',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
      progressColor: _getColor(currentValue, range.start, range.end),
      backgroundColor: Colors.grey.shade800,
      circularStrokeCap: CircularStrokeCap.round,
    );
  }
}
