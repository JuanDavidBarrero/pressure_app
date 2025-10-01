import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

class PressureGauge extends StatelessWidget {
  final double value;

  const PressureGauge({
    super.key,
    required this.value,
  });
  Color _getColor(double value) {
    if (value >= 30 && value <= 35) {
      return const Color.fromARGB(255, 34, 150, 243); // gris azulado
    }
    return const Color.fromARGB(255, 233, 60, 60); // rojo brillante
  }

  double _getPercent(double value) {
    // Escala lineal sobre 50 PSI (puedes ajustar el máximo si quieres)
    return (value / 50).clamp(0, 1);
  }

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      radius: 50.0,
      lineWidth: 10.0,
      percent: _getPercent(value),
      center: RichText(
        text: TextSpan(
          style: const TextStyle(color: Colors.white, fontSize: 24),
          children: [
            TextSpan(
              text: value.toStringAsFixed(0),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
            ),
            const TextSpan(
              text: ' PSI',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
      progressColor: _getColor(value),
      backgroundColor: Colors.grey.shade800,
      circularStrokeCap: CircularStrokeCap.round,
    );
  }
}
