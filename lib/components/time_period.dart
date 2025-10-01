import 'package:flutter/material.dart';

enum TimePeriod { today, sevenDays, thirtyDays }

class PeriodSelector extends StatefulWidget {
  final ValueChanged<TimePeriod>? onPeriodChanged;

  const PeriodSelector({super.key, this.onPeriodChanged});

  @override
  State<PeriodSelector> createState() => _PeriodSelectorState();
}

class _PeriodSelectorState extends State<PeriodSelector> {
  TimePeriod _selectedPeriod = TimePeriod.today;

  void _selectPeriod(TimePeriod period) {
    if (_selectedPeriod != period) {
      setState(() {
        _selectedPeriod = period;
        widget.onPeriodChanged?.call(period);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Tamaño fijo para cada botón
    const double buttonWidth = 100;
    const double buttonHeight = 40;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _periodButton('Hoy', TimePeriod.today, buttonWidth, buttonHeight),
        const SizedBox(width: 8),
        _periodButton(
            '7 días', TimePeriod.sevenDays, buttonWidth, buttonHeight),
        const SizedBox(width: 8),
        _periodButton(
            '30 días', TimePeriod.thirtyDays, buttonWidth, buttonHeight),
      ],
    );
  }

  Widget _periodButton(
      String label, TimePeriod period, double width, double height) {
    final bool isSelected = _selectedPeriod == period;

    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: () => _selectPeriod(period),
        style: ElevatedButton.styleFrom(
          backgroundColor:
              isSelected ? const Color(0xFF4A60D4) : const Color(0xFF1E293B),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          elevation: 0,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : const Color(0xFF9FA8DA),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
