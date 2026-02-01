

class Driver {
  final String id;
  final String code;
  final String firstName;
  final String lastName;
  final String nationality;
  final int number;
  final String team;

  Driver({
    required this.id,
    required this.code,
    required this.firstName,
    required this.lastName,
    required this.nationality,
    required this.number,
    required this.team,
  });

  String get fullName => '$firstName $lastName';
  
  factory Driver.fromJson(Map<String, dynamic> json) {
    return Driver(
      id: json['driverId'],
      code: json['code'] ?? json['driverId'].substring(0, 3).toUpperCase(),
      firstName: json['givenName'],
      lastName: json['familyName'],
      nationality: json['nationality'],
      number: int.tryParse(json['permanentNumber'] ?? '0') ?? 0,
      team: json['constructor'] is Map ? json['constructor']['name'] : 'Unknown',
    );
  }
}