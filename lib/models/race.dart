

import 'package:intl/intl.dart';

class Race {
  final String id;
  final String name;
  final String circuitName;
  final String country;
  final DateTime date;
  final String round;
  final String url;

  Race({
    required this.id,
    required this.name,
    required this.circuitName,
    required this.country,
    required this.date,
    required this.round,
    required this.url,
  });

  String get formattedDate => DateFormat('dd MMM yyyy').format(date);
  String get dayOfWeek => DateFormat('EEEE').format(date);

  factory Race.fromJson(Map<String, dynamic> json) {
    return Race(
      id: json['raceName'].replaceAll(' ', '_').toLowerCase(),
      name: json['raceName'],
      circuitName: json['Circuit']['circuitName'],
      country: json['Circuit']['Location']['country'],
      date: DateTime.parse(json['date'] + 'T' + (json['time']?.substring(0, 8) ?? '12:00:00')),
      round: json['round'],
      url: json['url'],
    );
  }
}