import 'package:flutter/material.dart';

class SensorTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool isAssigned;
  final VoidCallback? onScan;

  const SensorTile({
    super.key,
    required this.title,
    this.subtitle,
    this.isAssigned = false,
    this.onScan,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120, // alto fijo para todos los tiles
      child: Card(
        color: const Color(0xFF1E293B),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
          child: Row(
            children: [
              // Indicador de estado (círculo)
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isAssigned ? Colors.blue.shade700 : Colors.transparent,
                  border: Border.all(
                    color:
                        isAssigned ? Colors.transparent : Colors.grey.shade600,
                    width: 2,
                  ),
                ),
                child: isAssigned
                    ? const Icon(Icons.check, color: Colors.white, size: 16)
                    : null,
              ),
              const SizedBox(width: 16),
              // Título y subtítulo
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (isAssigned && subtitle != null && subtitle!.isNotEmpty)
                      Text(
                        subtitle!,
                        style: TextStyle(
                          color: Colors.grey.shade400,
                          fontSize: 14,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              // Botón de acción
              isAssigned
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
