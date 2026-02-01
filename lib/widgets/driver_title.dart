import 'package:flutter/material.dart';
import '../models/driver.dart';

class DriverTile extends StatelessWidget {
  final Driver driver;
  final int? position; 
  final bool showPoints; 
  final VoidCallback? onTap;
  
  const DriverTile({
    super.key,
    required this.driver,
    this.position,
    this.showPoints = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: _buildLeading(context),
      title: Text(
        driver.fullName,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${driver.team} • ${driver.nationality}'),
          if (driver.code.isNotEmpty)
            Text(
              '#${driver.code}',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
        ],
      ),
      trailing: showPoints ? _buildPointsWidget() : null,
      onTap: onTap,
    );
  }
  
  Widget _buildLeading(BuildContext context) {
    // Si tenemos posición, mostrar número de posición
    if (position != null) {
      return SizedBox(
        width: 40,
        child: Center(
          child: Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: _getPositionColor(position!),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                position!.toString(),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: position! <= 3 ? Colors.white : Colors.black,
                ),
              ),
            ),
          ),
        ),
      );
    }
    
    // Si no hay posición, mostrar número del piloto
    return CircleAvatar(
      backgroundColor: Colors.red,
      child: Text(
        driver.number.toString(),
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
  
  Widget _buildPointsWidget() {
    // Calcular puntos ficticios basados en posición (para demo)
    final points = position != null ? (300 - (position! * 25)) : 250;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$points',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: Colors.white,
            ),
          ),
          const Text(
            'PTS',
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
  
  Color _getPositionColor(int position) {
    switch (position) {
      case 1:
        return const Color(0xFFFFD700); // Oro
      case 2:
        return const Color(0xFFC0C0C0); // Plata
      case 3:
        return const Color(0xFFCD7F32); // Bronce
      default:
        return Colors.grey[300]!;
    }
  }
}