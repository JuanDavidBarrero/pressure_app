import 'package:flutter/material.dart';
import 'package:pressure_monitor_app/components/time_period.dart';
import 'package:pressure_monitor_app/components/pressure_chart_card.dart';
import 'package:pressure_monitor_app/components/pressure_record_list.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height * 0.8;

    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9, // ancho controlado
        height: screenHeight, // 90% del alto de la pantalla
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const PeriodSelector(),
              const SizedBox(height: 20),
              const PressureChartCard(
                currentValue: 32,
                changePercent: 2.0,
                tireLocation: TireLocation.frontLeft,
              ),
              const SizedBox(height: 20),
              PressureRecordList(),
            ],
          ),
        ),
      ),
    );
  }
}
