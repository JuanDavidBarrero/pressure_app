import 'package:flutter/material.dart';
import 'package:pressure_monitor_app/provider/slider_pressure_provider.dart';

class PressureRangeSlider extends StatefulWidget {
  final SliderPressureProvider provider; // recibir provider

  const PressureRangeSlider({super.key, required this.provider});

  @override
  State<PressureRangeSlider> createState() => _PressureRangeSliderState();
}

class _PressureRangeSliderState extends State<PressureRangeSlider> {
  @override
  Widget build(BuildContext context) {
    final provider = widget.provider; // acceder al provider pasado
    RangeValues currentRange = provider.range;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Presión minima", style: TextStyle(color: Colors.white)),
                  Text("Presión maxima", style: TextStyle(color: Colors.white)),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("${currentRange.start.toStringAsFixed(0)} PSI",
                      style: const TextStyle(color: Colors.white)),
                  Text("${currentRange.end.toStringAsFixed(0)} PSI",
                      style: const TextStyle(color: Colors.white)),
                ],
              ),
              RangeSlider(
                values: currentRange,
                min: 0,
                max: 60,
                divisions: 60,
                activeColor: Colors.blueAccent,
                inactiveColor: Colors.grey[700],
                onChanged: (RangeValues values) {
                  provider.setRange(values);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
