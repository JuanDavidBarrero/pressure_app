import 'package:flutter/material.dart';
import 'package:pressure_monitor_app/provider/sensor_provider.dart';

class SensorTile extends StatelessWidget {
  final String tireName; // Nombre de la llanta
  final TireSensorProvider provider;
  final VoidCallback? onScan;

  const SensorTile({
    super.key,
    required this.tireName,
    required this.provider,
    this.onScan,
  });

  @override
  Widget build(BuildContext context) {
    final tire = provider.getTire(tireName);

    return SizedBox(
      height: 120,
      child: Card(
        color: const Color(0xFF1E293B),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
          child: Row(
            children: [
              GestureDetector(
                onTap: tire.isAssigned
                    ? () => provider.unassignSensor(tireName)
                    : null,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: tire.isAssigned
                        ? Colors.blue.shade700
                        : Colors.transparent,
                    border: Border.all(
                      color: tire.isAssigned
                          ? Colors.transparent
                          : Colors.grey.shade600,
                      width: 2,
                    ),
                  ),
                  child: tire.isAssigned
                      ? const Icon(Icons.check, color: Colors.white, size: 16)
                      : null,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tire.tireName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (tire.isAssigned)
                      Text(
                        'Sensor ID: ${tire.sensorId ?? ""}',
                        style: TextStyle(
                            color: Colors.grey.shade400, fontSize: 14),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              tire.isAssigned
                  ? Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF3F3F5A),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Asignado',
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  : ElevatedButton.icon(
                      onPressed: onScan,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade700,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                      ),
                      icon: const Icon(Icons.qr_code_scanner,
                          color: Colors.white, size: 18),
                      label: const Text(
                        'Escanear',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
