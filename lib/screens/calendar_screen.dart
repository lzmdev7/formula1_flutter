import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/race.dart';
import '../services/sportmonks_service.dart';
import '../widgets/race_card.dart';
import 'season_selector_screen.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late Future<List<Race>> _racesFuture;
  List<Race> _allRaces = [];
  List<Race> _filteredRaces = [];
  String _filter = 'all';
  bool _isLoading = true;
  int _selectedYear = DateTime.now().year;

  @override
  void initState() {
    super.initState();
    _loadRaces();
  }

  Future<void> _loadRaces() async {
    setState(() => _isLoading = true);
    
    try {
      final service = SportMonksService();
      final races = await service.getSeasonByYear(_selectedYear);
      
      setState(() {
        _allRaces = races;
        _filteredRaces = races;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _selectSeason() async {
    final selectedYear = await showModalBottomSheet<int>(
      context: context,
      isScrollControlled: true,
      builder: (context) => SeasonSelectorScreen(
        onSeasonSelected: (year) => Navigator.pop(context, year),
        currentYear: _selectedYear,
      ),
    );
    
    if (selectedYear != null && selectedYear != _selectedYear) {
      setState(() {
        _selectedYear = selectedYear;
      });
      _loadRaces();
    }
  }

  void _filterRaces(String filter) {
    setState(() {
      _filter = filter;
      final now = DateTime.now();
      
      switch (filter) {
        case 'upcoming':
          _filteredRaces = _allRaces.where((race) => race.date.isAfter(now)).toList();
          break;
        case 'past':
          _filteredRaces = _allRaces.where((race) => race.date.isBefore(now)).toList();
          break;
        default:
          _filteredRaces = List.from(_allRaces);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: GestureDetector(
          onTap: _selectSeason,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Calendario $_selectedYear'),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_drop_down, size: 20),
            ],
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadRaces,
          ),
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: _selectSeason,
            tooltip: 'Cambiar temporada',
          ),
        ],
      ),
      body: Column(
        children: [
          // Estadísticas
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey[900],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem('Total', _allRaces.length.toString()),
                _buildStatItem(
                  'Próximas',
                  _allRaces.where((r) => r.date.isAfter(DateTime.now())).length.toString(),
                ),
                _buildStatItem(
                  'Completadas',
                  _allRaces.where((r) => r.date.isBefore(DateTime.now())).length.toString(),
                ),
              ],
            ),
          ),
          
          // Filtros
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Wrap(
              spacing: 8,
              children: [
                _buildFilterChip('Todas', 'all'),
                _buildFilterChip('Próximas', 'upcoming'),
                _buildFilterChip('Pasadas', 'past'),
              ],
            ),
          ),
          
          // Lista
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
                    onRefresh: _loadRaces,
                    child: _filteredRaces.isEmpty
                        ? const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.flag, size: 60, color: Colors.grey),
                                SizedBox(height: 16),
                                Text(
                                  'No hay carreras para mostrar',
                                  style: TextStyle(fontSize: 16, color: Colors.grey),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            itemCount: _filteredRaces.length,
                            itemBuilder: (context, index) {
                              final race = _filteredRaces[index];
                              final isPast = race.date.isBefore(DateTime.now());
                              
                              return Column(
                                children: [
                                  if (index == 0 && _filter == 'upcoming')
                                    _buildNextRaceBanner(race),
                                  
                                  RaceCard(
                                    race: race,
                                    showStatus: true,
                                    isPast: isPast,
                                    onTap: () {
                                      // TODO: Navegar a detalles de carrera
                                    },
                                  ),
                                  
                                  // Separador si hay cambio de mes
                                  if (index < _filteredRaces.length - 1)
                                    _buildMonthSeparator(race, _filteredRaces[index + 1]),
                                ],
                              );
                            },
                          ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildFilterChip(String label, String value) {
    return ChoiceChip(
      label: Text(label),
      selected: _filter == value,
      selectedColor: Colors.red,
      labelStyle: TextStyle(
        color: _filter == value ? Colors.white : Colors.black,
      ),
      onSelected: (selected) => _filterRaces(value),
    );
  }

  Widget _buildNextRaceBanner(Race race) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.red, Colors.red[800]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.flag, color: Colors.white, size: 30),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'PRÓXIMA CARRERA',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  race.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${race.circuitName} • ${DateFormat('dd MMM yyyy').format(race.date)}',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward, color: Colors.white),
        ],
      ),
    );
  }

  Widget _buildMonthSeparator(Race currentRace, Race nextRace) {
    final currentMonth = DateFormat('MMMM yyyy').format(currentRace.date);
    final nextMonth = DateFormat('MMMM yyyy').format(nextRace.date);
    
    if (currentMonth != nextMonth) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        margin: const EdgeInsets.symmetric(vertical: 8),
        color: Colors.grey[900],
        child: Row(
          children: [
            Text(
              nextMonth.toUpperCase(),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 14,
              ),
            ),
            const Spacer(),
            Text(
              '${_filteredRaces.where((r) => DateFormat('MMMM yyyy').format(r.date) == nextMonth).length} carreras',
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
      );
    }
    
    return const SizedBox.shrink();
  }
}