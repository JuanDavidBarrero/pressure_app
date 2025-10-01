import 'package:flutter/material.dart';

// Modelo de datos para un registro (simulado)
class RecordData {
  final DateTime date;
  final int pressurePsi;
  // Si deseas incluir los 4 valores de llantas, podrías hacer algo así:
  // final Map<String, int> tirePressures;

  RecordData(this.date, this.pressurePsi);
}

// ***************************************************************
// 1. WIDGET DE LA LISTA PRINCIPAL (`PressureRecordList`)
// ***************************************************************
class PressureRecordList extends StatelessWidget {
  // Lista de datos simulados (usamos 10 elementos como solicitaste)
  final List<RecordData> records = [
    RecordData(DateTime(2024, 8, 1), 32),
    RecordData(DateTime(2024, 7, 25), 30),
    RecordData(DateTime(2024, 7, 18), 31),
    RecordData(DateTime(2024, 7, 11), 30),
    RecordData(DateTime(2024, 7, 4), 32),
    RecordData(DateTime(2024, 6, 27), 33),
    RecordData(DateTime(2024, 6, 20), 31),
    RecordData(DateTime(2024, 6, 13), 30),
    RecordData(DateTime(2024, 6, 6), 32),
    RecordData(DateTime(2024, 5, 30), 31),
  ];

  PressureRecordList({super.key});

  // Función para formatear la fecha a "DD/MM/AAAA"
  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      // Usamos MainAxisSize.min para que el Column solo ocupe el espacio vertical que necesita su contenido
      mainAxisSize: MainAxisSize.min,
      children: [
        // Título "Registros"
        const Padding(
          padding: EdgeInsets.fromLTRB(16.0, 10.0, 16.0, 10.0),
          child: Text(
            'Registros',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        // La lista de registros
        Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: 16.0), // Padding lateral para las tarjetas
          // Usamos Column en lugar de ListView para que no haya problemas de restricciones de altura
          // y envolvemos las tarjetas en un Column con map.
          child: Column(
            children: records.map((record) {
              return _RecordTile(
                key: ValueKey(record.date), // Clave para la eficiencia
                date: _formatDate(record.date),
                pressure: '${record.pressurePsi} PSI',
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

// ***************************************************************
// 2. WIDGET DE LA FILA INDIVIDUAL (`_RecordTile` - Privado)
// ***************************************************************
class _RecordTile extends StatelessWidget {
  final String date;
  final String pressure;

  const _RecordTile({
    super.key,
    required this.date,
    required this.pressure,
  });

  // Colores definidos
  static const Color cardColor = Color(0xFF1E293B);
  static const Color iconBgColor = Color(0xFF3F3F5A);
  static const Color iconColor = Color(0xFF4A60D4);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      margin:
          const EdgeInsets.only(bottom: 8.0), // Margen inferior para separarlas
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
        child: Row(
          children: [
            // Icono de Calendario (en el contenedor azul oscuro)
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: const Icon(
                Icons.calendar_today_outlined,
                color: iconColor,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            // Texto (Fecha y Presión)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  date,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  pressure,
                  style: TextStyle(
                    color: Colors.grey.shade400,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
