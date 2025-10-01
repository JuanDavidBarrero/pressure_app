import 'package:flutter/material.dart';

enum TireLocation { frontLeft, frontRight, rearLeft, rearRight }

String getTireLocationText(TireLocation location) {
  switch (location) {
    case TireLocation.frontLeft:
      return 'Llanta delantera izquierda';
    case TireLocation.frontRight:
      return 'Llanta delantera derecha';
    case TireLocation.rearLeft:
      return 'Llanta trasera izquierda';
    case TireLocation.rearRight:
      return 'Llanta trasera derecha';
  }
}

class PressureChartCard extends StatelessWidget {
  final int currentValue;
  final double changePercent;
  final TireLocation tireLocation;
  final String timePeriodLabel;

  const PressureChartCard({
    super.key,
    required this.currentValue,
    required this.changePercent,
    required this.tireLocation,
    this.timePeriodLabel = 'Últimos 30 días',
  });

  @override
  Widget build(BuildContext context) {
    final Color percentColor =
        changePercent >= 0 ? _Colors.increase : _Colors.decrease;
    final String percentText =
        '${changePercent >= 0 ? '+' : ''}${changePercent.toStringAsFixed(0)}%';
    final String locationText = getTireLocationText(tireLocation);

    return Card(
      color: _Colors.card,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      margin: const EdgeInsets.all(16.0),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Presión es $locationText',
              style: TextStyle(color: Colors.grey.shade400, fontSize: 14),
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  currentValue.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'PSI',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500),
                ),
                const SizedBox(width: 10),
                Text(
                  percentText,
                  style: TextStyle(
                      color: percentColor,
                      fontSize: 18,
                      fontWeight: FontWeight.w600),
                ),
                Icon(
                  changePercent >= 0 ? Icons.trending_up : Icons.trending_down,
                  color: percentColor,
                  size: 18,
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              timePeriodLabel,
              style: TextStyle(color: Colors.grey.shade400, fontSize: 14),
            ),
            const SizedBox(height: 20),
            const SizedBox(height: 150, child: SimulatedAreaChart()),
            const SizedBox(height: 10),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('10/07',
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
                Text('17/07',
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
                Text('24/07',
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
                Text('31/07',
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SimulatedAreaChart extends StatelessWidget {
  const SimulatedAreaChart({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _AreaChartPainter(), child: Container());
  }
}

class _AreaChartPainter extends CustomPainter {
  final Color lineColor = const Color(0xFF4A60D4);
  final Color areaColor = const Color(0xFF4A60D4).withOpacity(0.5);

  @override
  void paint(Canvas canvas, Size size) {
    final points = [
      Offset(0, size.height * 0.7),
      Offset(size.width * 0.15, size.height * 0.3),
      Offset(size.width * 0.30, size.height * 0.5),
      Offset(size.width * 0.45, size.height * 0.35),
      Offset(size.width * 0.60, size.height * 0.9),
      Offset(size.width * 0.75, size.height * 0.2),
      Offset(size.width * 0.90, size.height * 0.6),
      Offset(size.width, size.height * 0.4),
    ];

    final Path areaPath = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      final p0 = points[i - 1];
      final p1 = points[i];
      areaPath.cubicTo(p0.dx + (p1.dx - p0.dx) / 2, p0.dy,
          p0.dx + (p1.dx - p0.dx) / 2, p1.dy, p1.dx, p1.dy);
    }
    areaPath.lineTo(size.width, size.height);
    areaPath.lineTo(0, size.height);
    areaPath.close();
    final areaPaint = Paint()
      ..color = areaColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(areaPath, areaPaint);

    final Path linePath = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      final p0 = points[i - 1];
      final p1 = points[i];
      linePath.cubicTo(p0.dx + (p1.dx - p0.dx) / 2, p0.dy,
          p0.dx + (p1.dx - p0.dx) / 2, p1.dy, p1.dx, p1.dy);
    }
    final linePaint = Paint()
      ..color = lineColor
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke;
    canvas.drawPath(linePath, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _Colors {
  static const card = Color(0xFF1E293B);
  static const increase = Color(0xFF66BB6A);
  static const decrease = Color(0xFFEF5350);
}
