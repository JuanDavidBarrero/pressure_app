import 'package:flutter/material.dart';

class PressureRangeSlider extends StatefulWidget {
  const PressureRangeSlider({super.key});

  @override
  State<PressureRangeSlider> createState() => _PressureRangeSliderState();
}

class _PressureRangeSliderState extends State<PressureRangeSlider> {
  RangeValues _currentRange = const RangeValues(30, 40);

  @override
  Widget build(BuildContext context) {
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
                  Text("${_currentRange.start.toStringAsFixed(0)} PSI",
                      style: const TextStyle(color: Colors.white)),
                  Text("${_currentRange.end.toStringAsFixed(0)} PSI",
                      style: const TextStyle(color: Colors.white)),
                ],
              ),
              RangeSlider(
                values: _currentRange,
                min: 0,
                max: 60,
                divisions: 100, // pasos de 1 PSI
                activeColor: Colors.blueAccent,
                inactiveColor: Colors.grey[700],
                onChanged: (RangeValues values) {
                  setState(() {
                    _currentRange = values;
                  });
                  // print(
                  // "Min: ${values.start.toStringAsFixed(0)} PSI - Max: ${values.end.toStringAsFixed(0)} PSI");
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
