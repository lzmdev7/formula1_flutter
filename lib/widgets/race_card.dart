import 'package:flutter/material.dart';
import 'package:formula1_flutter/theme/app_theme.dart';
import 'package:intl/intl.dart';
import '../models/race.dart';

class RaceCard extends StatelessWidget {
  final Race race;
  final bool showStatus; // Nuevo parámetro
  final bool isPast;     // Nuevo parámetro
  final VoidCallback? onTap;
  
  const RaceCard({
    super.key,
    required this.race,
    this.showStatus = false,
    this.isPast = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final bool isUpcoming = race.date.isAfter(now);
    final bool isCurrent = !isPast && !isUpcoming;
    
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      color: _getCardColor(context, isPast, isUpcoming, isCurrent),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cabecera con número de ronda y estado
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Ronda ${race.round}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  
                  if (showStatus) _buildStatusBadge(isPast, isUpcoming, isCurrent),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Nombre de la carrera
              Text(
                race.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              
              const SizedBox(height: 8),
              
              // Circuito y país
              Row(
                children: [
                  const Icon(Icons.location_on, size: 16, color: Colors.grey),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      '${race.circuitName} • ${race.country}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Fecha y hora
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                      const SizedBox(width: 6),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            DateFormat('dd MMM yyyy').format(race.date),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            race.dayOfWeek,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  
                  // Días restantes o días pasados
                  if (showStatus) _buildDaysCounter(race.date, isPast),
                ],
              ),
              
              // Hora (si está disponible)
              if (race.date.hour != 0 || race.date.minute != 0)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Row(
                    children: [
                      const Icon(Icons.access_time, size: 16, color: Colors.grey),
                      const SizedBox(width: 6),
                      Text(
                        DateFormat('HH:mm').format(race.date),
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        'Hora local',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
  
  // Widget para mostrar el badge de estado
  Widget _buildStatusBadge(bool isPast, bool isUpcoming, bool isCurrent) {
    String statusText;
    Color statusColor;
    
    if (isCurrent) {
  statusText = 'EN CURSO';
  statusColor = AppTheme.raceCurrent;
} else if (isPast) {
  statusText = 'COMPLETADA';
  statusColor = AppTheme.raceCompleted;
} else {
  statusText = 'PRÓXIMA';
  statusColor = AppTheme.raceUpcoming;
}
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: statusColor, width: 1),
      ),
      child: Text(
        statusText,
        style: TextStyle(
          color: statusColor,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
  
  // Widget para mostrar contador de días
  Widget _buildDaysCounter(DateTime raceDate, bool isPast) {
    final now = DateTime.now();
    final difference = isPast 
        ? now.difference(raceDate)
        : raceDate.difference(now);
    
    final days = difference.inDays;
    
    if (isPast) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            'Hace $days días',
            style: const TextStyle(
              fontSize: 12,
              color: Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            'Finalizada',
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey,
            ),
          ),
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            'En $days días',
            style: const TextStyle(
              fontSize: 12,
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            'Por comenzar',
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey,
            ),
          ),
        ],
      );
    }
  }
  
  // Método para determinar el color de la tarjeta
  Color _getCardColor(BuildContext context, bool isPast, bool isUpcoming, bool isCurrent) {
  if (isCurrent) {
    return AppTheme.raceCurrent.withOpacity(0.1);
  } else if (isPast) {
    return AppTheme.raceCompleted.withOpacity(0.05);
  } else if (isUpcoming) {
    return AppTheme.raceUpcoming.withOpacity(0.1);
  }
  return Theme.of(context).cardColor;
}
}