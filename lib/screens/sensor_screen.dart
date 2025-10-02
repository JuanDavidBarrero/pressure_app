import 'package:flutter/material.dart';
import 'package:pressure_monitor_app/components/available_sensor_item.dart';
import 'package:pressure_monitor_app/provider/ble_provider.dart';
import 'package:provider/provider.dart';
import 'package:pressure_monitor_app/components/sensor_tile.dart';
import 'package:pressure_monitor_app/components/available_sensors_list.dart';
import 'package:pressure_monitor_app/provider/sensor_provider.dart';

class SensorScreen extends StatelessWidget {
  const SensorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TireSensorProvider>(context);
    final bleprovider = Provider.of<BleProvider>(context);

    return Center(
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        height: MediaQuery.of(context).size.height * 0.85,
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
            Expanded(
              child: ListView(
                children: [
                  SensorTile(
                    tireName: 'Llanta delantera izquierda',
                    provider: provider,
                    onScan: () => showAvailableSensorsSheet(context, provider,
                        bleprovider, 'Llanta delantera izquierda'),
                  ),
                  SensorTile(
                    tireName: 'Llanta delantera derecha',
                    provider: provider,
                    onScan: () => showAvailableSensorsSheet(context, provider,
                        bleprovider, 'Llanta delantera derecha'),
                  ),
                  SensorTile(
                    tireName: 'Llanta trasera izquierda',
                    provider: provider,
                    onScan: () => showAvailableSensorsSheet(context, provider,
                        bleprovider, 'Llanta trasera izquierda'),
                  ),
                  SensorTile(
                    tireName: 'Llanta trasera derecha',
                    provider: provider,
                    onScan: () => showAvailableSensorsSheet(context, provider,
                        bleprovider, 'Llanta trasera derecha'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showAvailableSensorsSheet(BuildContext context,
      TireSensorProvider provider, BleProvider bleprovider, String tireName) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Consumer<BleProvider>(
            builder: (context, ble, child) {
              // Convertimos los dispositivos descubiertos en AvailableSensor
              final List<AvailableSensor> availableSensors =
                  ble.discoveredDevices.entries.map((entry) {
                final device = entry.value;
                final name = device.platformName.isNotEmpty
                    ? device.platformName
                    : entry.key;
                return AvailableSensor(
                  id: entry.key,
                  signal: name,
                );
              }).toList();

              return AvailableSensorsList(
                  availableSensors: availableSensors,
                  onRescan: () async {
                    print('=============================================');
                    print('Iniciando nuevo escaneo de sensores...');
                    print('=============================================');

                    await bleprovider.discoverDevices();
                  },
                  onPair: (sensor) {
                    provider.assignSensor(tireName, sensor.id);
                    print('Asignado sensor ${sensor.id} a $tireName');
                  });
            },
          ),
        );
      },
    );
  }
}
