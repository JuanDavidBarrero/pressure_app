import 'package:flutter/material.dart';
import 'package:pressure_monitor_app/components/available_sensor_item.dart';
import 'package:pressure_monitor_app/components/available_sensors_list.dart';
import 'package:pressure_monitor_app/components/sensor_tile.dart';

class SensorScreen extends StatelessWidget {
  const SensorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9, // ancho controlado
        child: Column(
          mainAxisSize: MainAxisSize.min,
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
            const SensorTile(
              isAssigned: true,
              title: 'Llanta delantera izquierda',
              subtitle: 'Sensor ID: 7D8S9F0A',
            ),
            const SensorTile(
              isAssigned: true,
              title: 'Llanta delantera izquierda',
              subtitle: 'Sensor ID: 7D8S9F0A',
            ),
            SensorTile(
              isAssigned: false,
              title: 'Llanta delantera derecha',
              subtitle: 'Sensor ID: 4F3G2H1J',
              onScan: () {
                showAvailableSensorsSheet(context);
              },
            ),
            SensorTile(
              isAssigned: false,
              title: 'Llanta delantera derecha',
              subtitle: 'Sensor ID: 4F3G2H1J',
              onScan: () {
                showAvailableSensorsSheet(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void showAvailableSensorsSheet(BuildContext context) {
    // --- DATOS DE EJEMPLO (Mocking the list from the image) ---
    final List<AvailableSensor> mockSensors = [
      AvailableSensor(id: 'A1B2C3D4', signal: 'Fuerte'),
      AvailableSensor(id: 'E5F6G7H8', signal: 'Media'),
      AvailableSensor(id: 'I9J0K1L2', signal: 'Débil'),
      AvailableSensor(id: 'M3N4O5P6', signal: 'Fuerte'),
    ];
    // ---------------------------------------------------------

    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Permite que la hoja tome una altura dinámica
      backgroundColor: Colors.transparent,
      // isDismissible: true es el valor por defecto, permite cerrar al hacer click fuera.
      // Si quieres que sea obligatorio presionar un botón, pon isDismissible: false.
      builder: (context) {
        return Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: AvailableSensorsList(
            availableSensors: mockSensors,
            onRescan: () {
              print('Iniciando nuevo escaneo de sensores...');
              // Aquí iría la lógica para actualizar la lista de sensores
            },
            onPair: (sensor) {
              print(
                  'VINCULANDO Sensor ID: ${sensor.id} a la llanta seleccionada.');
              // Aquí iría la lógica de vinculación real
            },
          ),
        );
      },
    );
  }
}
