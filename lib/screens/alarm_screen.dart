import 'package:flutter/material.dart';
import 'package:pressure_monitor_app/components/pressure_range_slider.dart';
import 'package:pressure_monitor_app/components/switch_tile.dart';
import 'package:pressure_monitor_app/provider/slider_pressure_provider.dart';
import 'package:provider/provider.dart';

class AlarmScreen extends StatelessWidget {
  const AlarmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SliderPressureProvider>(context);

    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        height: MediaQuery.of(context).size.height * 0.8,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Umbrales de presión',
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 30),
            PressureRangeSlider(provider: provider),
            const SizedBox(height: 40),
            SwitchTile(
              title: 'Alarma presión baja',
              subtitle: 'Notificar cuando la presión sea baja',
              value: provider.lowAlarm,
              onChanged: (val) => provider.setLowAlarm(val),
            ),
            SwitchTile(
              title: 'Alarma presión alta',
              subtitle: 'Notificar cuando la presión sea alta',
              value: provider.highAlarm,
              onChanged: (val) => provider.setHighAlarm(val),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF448AFF),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // aquí puedes acceder a provider.range, provider.lowAlarm, provider.highAlarm
                  // print(provider.highAlarm);
                  // print(provider.lowAlarm);
                  // print(provider.range.start);
                  // print(provider.range.end);
                },
                child: const Text(
                  'Guardar cambios',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
