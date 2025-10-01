import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pressure_monitor_app/components/sensor_tile.dart';
import 'package:pressure_monitor_app/components/available_sensor_item.dart';
import 'package:pressure_monitor_app/components/available_sensors_list.dart';
import 'package:pressure_monitor_app/provider/sensor_provider.dart';

class SensorScreen extends StatelessWidget {
  const SensorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TireSensorProvider>(context);

    final List<AvailableSensor> mockSensors = [
      AvailableSensor(id: 'A1B2C3D4', signal: 'Fuerte'),
      AvailableSensor(id: 'E5F6G7H8', signal: 'Media'),
      AvailableSensor(id: 'I9J0K1L2', signal: 'Débil'),
      AvailableSensor(id: 'M3N4O5P6', signal: 'Fuerte'),
    ];

    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        height: MediaQuery.of(context).size.height * 0.8,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            const Text(
              'Asignar sensores',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Escanea los sensores y asígnalos a la llanta correspondiente',
              style: TextStyle(
                color: Colors.grey.shade400,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 16),
            SensorTile(
              tireName: 'Llanta delantera izquierda',
              provider: provider,
              onScan: () => showAvailableSensorsSheet(
                  context, provider, 'Llanta delantera izquierda', mockSensors),
            ),
            SensorTile(
              tireName: 'Llanta delantera derecha',
              provider: provider,
              onScan: () => showAvailableSensorsSheet(
                  context, provider, 'Llanta delantera derecha', mockSensors),
            ),
            SensorTile(
              tireName: 'Llanta trasera izquierda',
              provider: provider,
              onScan: () => showAvailableSensorsSheet(
                  context, provider, 'Llanta trasera izquierda', mockSensors),
            ),
            SensorTile(
              tireName: 'Llanta trasera derecha',
              provider: provider,
              onScan: () => showAvailableSensorsSheet(
                  context, provider, 'Llanta trasera derecha', mockSensors),
            ),
          ],
        ),
      ),
    );
  }

  void showAvailableSensorsSheet(
      BuildContext context,
      TireSensorProvider provider,
      String tireName,
      List<AvailableSensor> availableSensors) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: AvailableSensorsList(
            availableSensors: availableSensors,
            onRescan: () {
              print('Iniciando nuevo escaneo de sensores...');
              // print(provider.tires
              //     .map((t) =>
              //         '[${t.tireName}: ${t.isAssigned ? "Sensor ${t.sensorId}" : "Ninguno"}]')
              //     .join(' | '));
            },
            onPair: (sensor) {
              print('Asignando sensor ${sensor.id} a la llanta $tireName');
              provider.assignSensor(tireName, sensor.id);
            },
          ),
        );
      },
    );
  }
}
