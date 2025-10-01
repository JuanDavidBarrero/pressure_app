// available_sensors_list.dart

import 'package:flutter/material.dart';
import 'available_sensor_item.dart'; // Importa el ítem y el modelo

/// Componente principal que muestra la lista de sensores disponibles
/// y maneja la lógica de la hoja modal.
class AvailableSensorsList extends StatelessWidget {
  final List<AvailableSensor> availableSensors;
  final VoidCallback onRescan;
  final Function(AvailableSensor sensor) onPair;

  const AvailableSensorsList({
    super.key,
    required this.availableSensors,
    required this.onRescan,
    required this.onPair,
  });

  @override
  Widget build(BuildContext context) {
    const darkBackgroundColor = Color(0xFF1E2135);
    onClose() => Navigator.pop(context);

    return Container(
      decoration: const BoxDecoration(
        color: darkBackgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header: Título y Botón de Cerrar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Sensores Disponibles',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: onClose,
                ),
              ],
            ),
            const Divider(color: Colors.transparent, height: 16),

            // Lista de Sensores (Construcción dinámica)
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: availableSensors.length,
                itemBuilder: (context, index) {
                  final sensor = availableSensors[index];
                  return AvailableSensorItem(
                    sensor: sensor,
                    onPair: () {
                      onPair(sensor);
                      // Cierra el modal al presionar "Vincular"
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),

            // Botón "Volver a escanear"
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: TextButton.icon(
                onPressed: onRescan,
                icon: const Icon(Icons.refresh, color: Colors.white),
                label: const Text(
                  'Volver a escanear',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.all(12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            // Espacio de seguridad inferior
            SizedBox(
                height: MediaQuery.of(context).padding.bottom == 0
                    ? 20
                    : MediaQuery.of(context).padding.bottom),
          ],
        ),
      ),
    );
  }
}
