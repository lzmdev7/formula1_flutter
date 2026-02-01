import 'dart:convert';
import 'package:formula1_flutter/config/api_config.dart';
import 'package:http/http.dart' as http;
import '../models/driver.dart';
import '../models/race.dart';

class SportMonksService {

  static String get _baseUrl => ApiConfig.baseUrl;
  static Map<String, String> get _headers => ApiConfig.headers;
  final Duration _timeout = const Duration(seconds: ApiConfig.timeoutSeconds);

  // Método para obtener temporada actual de F1
  Future<List<Race>> getCurrentSeason() async {
    try {
      // 1. Obtener la temporada actual de F1
      final seasonResponse = await http.get(
        Uri.parse('$_baseUrl/my/sport/seasons/current'),
        headers: _headers,
      );

      if (seasonResponse.statusCode == 200) {
        final seasonData = json.decode(seasonResponse.body);
        final seasonId = seasonData['data']['id'];

        // 2. Obtener todas las rondas (carreras) de la temporada
        final racesResponse = await http.get(
          Uri.parse('$_baseUrl/my/sport/seasons/$seasonId/rounds'),
          headers: _headers,
        );

        if (racesResponse.statusCode == 200) {
          final racesData = json.decode(racesResponse.body);
          return _parseRacesFromSportMonks(racesData);
        }
      }

      // Fallback a datos mock si hay error
      return _getMockRaces();
    } catch (e) {
      print('Error SportMonks (getCurrentSeason): $e');
      return _getMockRaces();
    }
  }

  // Método para obtener clasificación de pilotos
  Future<List<Driver>> getDriverStandings() async {
    try {
      // Obtener standings de la temporada actual
      final response = await http.get(
        Uri.parse('$_baseUrl/my/sport/standings/season/current'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return _parseDriversFromSportMonks(data);
      }

      return _getMockDrivers();
    } catch (e) {
      print('Error SportMonks (getDriverStandings): $e');
      return _getMockDrivers();
    }
  }

  // Método para obtener próximas carreras
  Future<List<Race>> getUpcomingRaces() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/my/sport/fixtures/upcoming'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return _parseFixturesToRaces(data);
      }

      return _getMockRaces()
          .where((race) => race.date.isAfter(DateTime.now()))
          .toList();
    } catch (e) {
      print('Error SportMonks (getUpcomingRaces): $e');
      return [];
    }
  }

  // Método para obtener resultados de la última carrera
  Future<List<Driver>> getLastRaceResults() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/my/sport/fixtures/latest'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return _parseRaceResults(data);
      }

      return _getMockDrivers();
    } catch (e) {
      print('Error SportMonks (getLastRaceResults): $e');
      return [];
    }
  }

  // Añade al final de la clase SportMonksService:

// Obtener lista de temporadas disponibles
  Future<List<Map<String, dynamic>>> getAvailableSeasons() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/my/sport/seasons'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['data'] != null) {
          final seasons = (data['data'] as List).map((season) {
            return {
              'id': season['id'],
              'year': season['name'],
              'isCurrent': season['is_current'] ?? false,
            };
          }).toList();

          // Ordenar por año descendente
          seasons.sort((a, b) => b['year'].compareTo(a['year']));
          return seasons;
        }
      }

      // Si falla, devolver años recientes como mock
      return List.generate(5, (index) {
        final year = 2024 - index;
        return {
          'id': year,
          'year': year.toString(),
          'isCurrent': year == 2024,
        };
      });
    } catch (e) {
      print('Error getting seasons: $e');
      return [
        {'id': 2024, 'year': '2024', 'isCurrent': true},
        {'id': 2023, 'year': '2023', 'isCurrent': false},
        {'id': 2022, 'year': '2022', 'isCurrent': false},
      ];
    }
  }

// Obtener temporada específica por año
  Future<List<Race>> getSeasonByYear(int year) async {
    try {
      // Primero obtener el ID de la temporada por año
      final seasonsResponse = await http.get(
        Uri.parse('$_baseUrl/my/sport/seasons'),
        headers: _headers,
      );

      if (seasonsResponse.statusCode == 200) {
        final seasonsData = json.decode(seasonsResponse.body);
        final seasons = seasonsData['data'] as List;

        // Buscar la temporada por año
        final season = seasons.firstWhere(
          (s) => s['name'] == year.toString(),
          orElse: () => seasons.first,
        );

        final seasonId = season['id'];

        // Obtener carreras de esa temporada
        final racesResponse = await http.get(
          Uri.parse('$_baseUrl/my/sport/seasons/$seasonId/rounds'),
          headers: _headers,
        );

        if (racesResponse.statusCode == 200) {
          final racesData = json.decode(racesResponse.body);
          return _parseRacesFromSportMonks(racesData);
        }
      }

      return _getMockRacesForYear(year);
    } catch (e) {
      print('Error getting season $year: $e');
      return _getMockRacesForYear(year);
    }
  }

// Obtener clasificación de una temporada específica
  Future<List<Driver>> getDriverStandingsByYear(int year) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/my/sport/standings/season/$year'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return _parseDriversFromSportMonks(data);
      }

      return _getMockDriversForYear(year);
    } catch (e) {
      print('Error getting standings for $year: $e');
      return _getMockDriversForYear(year);
    }
  }

// Mock data para años específicos
  List<Race> _getMockRacesForYear(int year) {
    final races = _getMockRaces();
    // Ajustar fechas al año solicitado
    return races.map((race) {
      return Race(
        id: '${race.id}_$year',
        name: race.name.replaceAll('2024', year.toString()),
        circuitName: race.circuitName,
        country: race.country,
        date: DateTime(year, race.date.month, race.date.day),
        round: race.round,
        url: race.url,
      );
    }).toList();
  }

  List<Driver> _getMockDriversForYear(int year) {
    final drivers = _getMockDrivers();
    // Ajustar datos según el año (campeones históricos)
    if (year == 2023) {
      return [
        Driver(
          id: 'max_verstappen_2023',
          code: 'VER',
          firstName: 'Max',
          lastName: 'Verstappen',
          nationality: 'Holandés',
          number: 1,
          team: 'Red Bull Racing',
        ),
        Driver(
          id: 'sergio_perez_2023',
          code: 'PER',
          firstName: 'Sergio',
          lastName: 'Pérez',
          nationality: 'Mexicano',
          number: 11,
          team: 'Red Bull Racing',
        ),
        Driver(
          id: 'lewis_hamilton_2023',
          code: 'HAM',
          firstName: 'Lewis',
          lastName: 'Hamilton',
          nationality: 'Británico',
          number: 44,
          team: 'Mercedes',
        ),
      ];
    } else if (year == 2022) {
      return [
        Driver(
          id: 'max_verstappen_2022',
          code: 'VER',
          firstName: 'Max',
          lastName: 'Verstappen',
          nationality: 'Holandés',
          number: 1,
          team: 'Red Bull Racing',
        ),
        Driver(
          id: 'charles_leclerc_2022',
          code: 'LEC',
          firstName: 'Charles',
          lastName: 'Leclerc',
          nationality: 'Monegasco',
          number: 16,
          team: 'Ferrari',
        ),
        Driver(
          id: 'sergio_perez_2022',
          code: 'PER',
          firstName: 'Sergio',
          lastName: 'Pérez',
          nationality: 'Mexicano',
          number: 11,
          team: 'Red Bull Racing',
        ),
      ];
    } else if (year == 2021) {
      return [
        Driver(
          id: 'max_verstappen_2021',
          code: 'VER',
          firstName: 'Max',
          lastName: 'Verstappen',
          nationality: 'Holandés',
          number: 33,
          team: 'Red Bull Racing',
        ),
        Driver(
          id: 'lewis_hamilton_2021',
          code: 'HAM',
          firstName: 'Lewis',
          lastName: 'Hamilton',
          nationality: 'Británico',
          number: 44,
          team: 'Mercedes',
        ),
        Driver(
          id: 'valtteri_bottas_2021',
          code: 'BOT',
          firstName: 'Valtteri',
          lastName: 'Bottas',
          nationality: 'Finlandés',
          number: 77,
          team: 'Mercedes',
        ),
      ];
    }

    return drivers;
  }

  // PARSERS - AJUSTA SEGÚN LA ESTRUCTURA REAL
  List<Race> _parseRacesFromSportMonks(Map<String, dynamic> data) {
    final List<Race> races = [];

    if (data['data'] != null) {
      final racesData = data['data'] as List;

      for (var raceData in racesData) {
        try {
          races.add(Race(
            id: raceData['id']?.toString() ?? '',
            name:
                raceData['name'] ?? raceData['stage']['name'] ?? 'Gran Premio',
            circuitName: raceData['venue']?['name'] ??
                raceData['stage']?['venue']?['name'] ??
                'Circuito',
            country: raceData['venue']?['country']?['name'] ??
                raceData['stage']?['venue']?['country']?['name'] ??
                'País',
            date: DateTime.parse(raceData['starting_at'] ??
                raceData['date'] ??
                DateTime.now().toString()),
            round: raceData['round']?.toString() ??
                raceData['stage']?['round']?.toString() ??
                '1',
            url: raceData['venue']?['website'] ??
                raceData['stage']?['venue']?['website'] ??
                '',
          ));
        } catch (e) {
          print('Error parsing race: $e - Data: $raceData');
        }
      }
    }

    return races;
  }

  List<Driver> _parseDriversFromSportMonks(Map<String, dynamic> data) {
    final List<Driver> drivers = [];

    if (data['data'] != null) {
      final standingsData = data['data'] as List;

      for (var standingData in standingsData) {
        try {
          final participant = standingData['participant'] ?? standingData;

          drivers.add(Driver(
            id: participant['id']?.toString() ?? '',
            code: _getDriverCode(participant['name'] ?? ''),
            firstName: _extractFirstName(participant['name'] ?? ''),
            lastName: _extractLastName(participant['name'] ?? ''),
            nationality: participant['country']?['name'] ??
                participant['nationality'] ??
                'Nacionalidad',
            number: _extractDriverNumber(participant),
            team: participant['meta']?['team'] ??
                standingData['constructor']?['name'] ??
                'Equipo',
          ));
        } catch (e) {
          print('Error parsing driver: $e');
        }
      }
    }

    return drivers;
  }

  List<Race> _parseFixturesToRaces(Map<String, dynamic> data) {
    // Similar a _parseRacesFromSportMonks pero para fixtures
    return _parseRacesFromSportMonks(data);
  }

  List<Driver> _parseRaceResults(Map<String, dynamic> data) {
    // Parsear resultados de carrera específica
    final List<Driver> results = [];

    if (data['data'] != null && data['data']['results'] != null) {
      final resultsData = data['data']['results'] as List;

      for (var resultData in resultsData) {
        try {
          final driver = resultData['driver'] ?? resultData['participant'];

          results.add(Driver(
            id: driver['id']?.toString() ?? '',
            code: _getDriverCode(driver['name'] ?? ''),
            firstName: _extractFirstName(driver['name'] ?? ''),
            lastName: _extractLastName(driver['name'] ?? ''),
            nationality: driver['country']?['name'] ?? 'Nacionalidad',
            number: _extractDriverNumber(driver),
            team: resultData['constructor']?['name'] ?? 'Equipo',
          ));
        } catch (e) {
          print('Error parsing race result: $e');
        }
      }
    }

    return results;
  }

  // HELPER FUNCTIONS
  String _getDriverCode(String fullName) {
    if (fullName.isEmpty) return 'DRV';

    // Extraer iniciales (ej: "Max Verstappen" -> "VER")
    final parts = fullName.split(' ');
    if (parts.length >= 2) {
      // Tomar las 3 primeras letras del apellido
      return parts.last.substring(0, 3).toUpperCase();
    }
    return fullName.substring(0, 3).toUpperCase();
  }

  String _extractFirstName(String fullName) {
    if (fullName.isEmpty) return 'Nombre';
    return fullName.split(' ').first;
  }

  String _extractLastName(String fullName) {
    if (fullName.isEmpty) return 'Apellido';
    final parts = fullName.split(' ');
    return parts.length > 1 ? parts.last : '';
  }

  int _extractDriverNumber(Map<String, dynamic> participant) {
    try {
      return participant['number'] ??
          participant['driver_number'] ??
          int.tryParse(participant['meta']?['number']?.toString() ?? '0') ??
          0;
    } catch (e) {
      return 0;
    }
  }

  // Datos mock de respaldo
  List<Race> _getMockRaces() {
    // ... (mantén tus datos mock)
    return [];
  }

  List<Driver> _getMockDrivers() {
    // ... (mantén tus datos mock)
    return [];
  }
}
