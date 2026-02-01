import 'package:flutter/material.dart';
import 'package:formula1_flutter/screens/season_selector_screen.dart';

import '../models/driver.dart';
import '../services/sportmonks_service.dart';

class StandingsScreen extends StatefulWidget {
  const StandingsScreen({super.key});

  @override
  State<StandingsScreen> createState() => _StandingsScreenState();
}

class _StandingsScreenState extends State<StandingsScreen> {
  late Future<List<Driver>> _driversFuture;
  List<Driver> _drivers = [];
  bool _isLoading = true;
  String _activeTab = 'drivers';
  int _selectedYear = DateTime.now().year;

  @override
  void initState() {
    super.initState();
    _loadDrivers();
  }

  Future<void> _loadDrivers() async {
  setState(() => _isLoading = true);
  
  try {
    final service = SportMonksService();
    final drivers = await service.getDriverStandingsByYear(_selectedYear);
    
    setState(() {
      _drivers = drivers;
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
    _loadDrivers();
  }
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
        return Colors.grey[800]!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: GestureDetector(
            onTap: _selectSeason,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Clasificación $_selectedYear'),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_drop_down, size: 20),
              ],
            ),
          ),
          centerTitle: true,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.person), text: 'Pilotos'),
              Tab(icon: Icon(Icons.groups), text: 'Equipos'),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: _loadDrivers,
            ),
            IconButton(
              onPressed: _selectSeason, 
              icon: const Icon(Icons.history),
              tooltip: 'Seleccionar temporada',
            )
          ],
        ),
        body: TabBarView(
          children: [
            // PESTAÑA PILOTOS
            _buildDriversTab(),
            
            // PESTAÑA EQUIPOS (placeholder por ahora)
            _buildConstructorsTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildDriversTab() {
    return RefreshIndicator(
      onRefresh: _loadDrivers,
      child: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _drivers.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.emoji_events, size: 60, color: Colors.grey),
                      SizedBox(height: 16),
                      Text(
                        'No hay datos de clasificación',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                )
              : ListView.separated(
                  itemCount: _drivers.length,
                  separatorBuilder: (context, index) => Divider(
                    color: Colors.grey[800],
                    height: 1,
                  ),
                  itemBuilder: (context, index) {
                    final driver = _drivers[index];
                    final position = index + 1;
                    
                    return Container(
                      color: index % 2 == 0 ? Colors.grey[900] : Colors.black,
                      child: ListTile(
                        leading: SizedBox(
                          width: 40,
                          child: Center(
                            child: Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: _getPositionColor(position),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  position.toString(),
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: position <= 3 ? Colors.white : Colors.black,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        title: Row(
                          children: [
                            Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Center(
                                child: Text(
                                  driver.number.toString(),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    driver.fullName,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        driver.code,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        driver.nationality,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              driver.team,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.blue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.grey[800],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '${(250 - (position * 20)).toString()} PTS',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        onTap: () {
                          // TODO: Navegar a detalles del piloto
                        },
                      ),
                    );
                  },
                ),
    );
  }

  Widget _buildConstructorsTab() {
    // Agrupar pilotos por equipo
    final teams = <String, List<Driver>>{};
    for (var driver in _drivers) {
      teams.putIfAbsent(driver.team, () => []).add(driver);
    }

    final teamList = teams.entries.toList()
      ..sort((a, b) => b.value.length.compareTo(a.value.length));

    return ListView.builder(
      itemCount: teamList.length,
      itemBuilder: (context, index) {
        final entry = teamList[index];
        final teamName = entry.key;
        final drivers = entry.value;
        
        return Card(
          margin: const EdgeInsets.all(8),
          color: Colors.grey[900],
          child: ExpansionTile(
            leading: CircleAvatar(
              backgroundColor: _getTeamColor(teamName),
              child: Text(
                teamName.substring(0, 2),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            title: Text(
              teamName,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            subtitle: Text(
              '${drivers.length} pilotos • ${drivers.fold<int>(0, (sum, driver) => sum + 250)} puntos',
              style: const TextStyle(fontSize: 12),
            ),
            children: drivers.map((driver) {
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.red,
                  radius: 16,
                  child: Text(
                    driver.number.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                title: Text(driver.fullName),
                subtitle: Text('#${driver.code}'),
                trailing: Text(
                  driver.nationality,
                  style: const TextStyle(fontSize: 12),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }

  Color _getTeamColor(String teamName) {
    final colors = {
      'Red Bull': Colors.blue,
      'Mercedes': Colors.teal,
      'Ferrari': Colors.red,
      'McLaren': Colors.orange,
      'Aston Martin': Colors.green,
      'Alpine': Colors.pink,
      'Williams': Colors.blue,
      'AlphaTauri': Colors.white,
      'Alfa Romeo': Colors.red,
      'Haas': Colors.grey,
    };
    
    for (var entry in colors.entries) {
      if (teamName.contains(entry.key)) {
        return entry.value;
      }
    }
    
    return Colors.grey;
  }
}