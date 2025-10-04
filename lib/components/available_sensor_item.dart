// available_sensor_item.dart

import 'package:flutter/material.dart';

/// Modelo simple para el sensor. Lo definimos aquí para evitar un 4to archivo.
class AvailableSensor {
  final String id;
  final String signal; // Ejemplo: 'Fuerte', 'Media', 'Débil'
  AvailableSensor({required this.id, required this.signal});
}

/// Representa un único sensor en la lista de "Sensores Disponibles" (Imagen 1).
class AvailableSensorItem extends StatelessWidget {
  final AvailableSensor sensor;
  final VoidCallback onPair;

  const AvailableSensorItem({
    super.key,
    required this.sensor,
    required this.onPair,
  });

  @override
  Widget build(BuildContext context) {
    const cardColor = Color(0xFF2B2E42);
    const blueColor = Color(0xFF5C6BC0);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Container(
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // Icono de Bluetooth dentro de un círculo
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: blueColor.withOpacity(0.1), // Fondo muy sutil
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.bluetooth,
                color: blueColor,
                size: 28,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Sensor ${sensor.id}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    'Nombre: ${sensor.signal}',
                    style: TextStyle(
                      color: Colors.grey.shade400,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: onPair,
              style: ElevatedButton.styleFrom(
                backgroundColor: blueColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                minimumSize: Size.zero,
              ),
              child: const Text(
                'Vincular',
                style: TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
