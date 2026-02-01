import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formula1_flutter/widgets/driver_title.dart';

import '../models/race.dart';
import '../models/driver.dart';
import '../services/sportmonks_service.dart';
import '../theme/app_theme.dart';
import '../widgets/race_card.dart';
import 'calendar_screen.dart';
import 'standings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Race>> _upcomingRacesFuture;
  late Future<List<Driver>> _driverStandingsFuture;
  late Future<List<Driver>> _lastRaceResultsFuture;
  int _selectedIndex = 0;
  bool _apiConnected = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    final service = context.read<SportMonksService>();
    
    setState(() {
      _apiConnected = true;
      _upcomingRacesFuture = service.getUpcomingRaces().catchError((error) {
        setState(() => _apiConnected = false);
        return service.getCurrentSeason().then((races) {
          return races.where((race) => race.date.isAfter(DateTime.now())).toList();
        });
      });
      
      _driverStandingsFuture = service.getDriverStandings().catchError((error) {
        setState(() => _apiConnected = false);
        return service.getDriverStandings();
      });
      
      _lastRaceResultsFuture = service.getLastRaceResults().catchError((error) {
        return [];
      });
    });
  }

  final List<Widget> _screens = [
    const HomeContent(),
    const CalendarScreen(),
    const StandingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Fórmula 1',
          style: TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadData,
            tooltip: 'Actualizar datos',
          ),
        ],
      ),
      backgroundColor: AppTheme.backgroundColor,
      body: Column(
        children: [
          // Estado de conexión API
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _apiConnected 
                  ? AppTheme.successColor.withOpacity(0.1)
                  : AppTheme.warningColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _apiConnected 
                    ? AppTheme.successColor
                    : AppTheme.warningColor,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  _apiConnected ? Icons.wifi : Icons.wifi_off,
                  color: _apiConnected 
                      ? AppTheme.successColor
                      : AppTheme.warningColor,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _apiConnected 
                        ? 'Conectado a SportMonks API'
                        : 'Usando datos locales',
                    style: TextStyle(
                      color: _apiConnected 
                          ? AppTheme.successColor
                          : AppTheme.warningColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                if (!_apiConnected)
                  TextButton(
                    onPressed: _loadData,
                    child: const Text(
                      'Reintentar',
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: _screens[_selectedIndex],
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        backgroundColor: AppTheme.surfaceColor,
        selectedItemColor: AppTheme.primaryColor,
        unselectedItemColor: AppTheme.textLight,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today_outlined),
            activeIcon: Icon(Icons.calendar_today),
            label: 'Calendario',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.emoji_events_outlined),
            activeIcon: Icon(Icons.emoji_events),
            label: 'Clasificación',
          ),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final service = context.read<SportMonksService>();
    
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // PRÓXIMAS CARRERAS
            _buildSectionHeader(
              icon: Icons.flag,
              title: 'Próximas Carreras',
              color: AppTheme.raceUpcoming,
            ),
            const SizedBox(height: 12),
            FutureBuilder<List<Race>>(
              future: service.getUpcomingRaces(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                
                if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
                  return FutureBuilder<List<Race>>(
                    future: service.getCurrentSeason(),
                    builder: (context, seasonSnapshot) {
                      if (seasonSnapshot.hasData) {
                        final upcoming = seasonSnapshot.data!
                            .where((race) => race.date.isAfter(DateTime.now()))
                            .take(3)
                            .toList();
                        
                        if (upcoming.isEmpty) {
                          return _buildEmptyState(
                            icon: Icons.flag,
                            message: 'No hay carreras próximas',
                          );
                        }
                        
                        return Column(
                          children: upcoming.map((race) => RaceCard(
                            race: race,
                            showStatus: true,
                            isPast: false,
                            onTap: () {
                              // TODO: Navegar a detalles de carrera
                            },
                          )).toList(),
                        );
                      }
                      return _buildEmptyState(
                        icon: Icons.error_outline,
                        message: 'Error al cargar carreras',
                      );
                    },
                  );
                }
                
                final upcoming = snapshot.data!.take(3).toList();
                return Column(
                  children: upcoming.map((race) => RaceCard(
                    race: race,
                    showStatus: true,
                    isPast: false,
                    onTap: () {
                      // TODO: Navegar a detalles de carrera
                    },
                  )).toList(),
                );
              },
            ),
            
            const SizedBox(height: 30),
            
            // CLASIFICACIÓN ACTUAL
            _buildSectionHeader(
              icon: Icons.emoji_events,
              title: 'Clasificación de Pilotos',
              color: AppTheme.warningColor,
            ),
            const SizedBox(height: 12),
            FutureBuilder<List<Driver>>(
              future: service.getDriverStandings(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                
                if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
                  return _buildEmptyState(
                    icon: Icons.emoji_events,
                    message: 'Error al cargar clasificación',
                  );
                }
                
                final drivers = snapshot.data!.take(5).toList();
                return Column(
                  children: drivers.asMap().entries.map((entry) {
                    final index = entry.key;
                    final driver = entry.value;
                    
                    return DriverTile(
                      driver: driver,
                      position: index + 1,
                      showPoints: true,
                      onTap: () {
                        // TODO: Navegar a detalles del piloto
                      },
                    );
                  }).toList(),
                );
              },
            ),
            
            const SizedBox(height: 30),
            
            // ÚLTIMA CARRERA
            _buildSectionHeader(
              icon: Icons.timer,
              title: 'Última Carrera',
              color: AppTheme.raceCompleted,
            ),
            const SizedBox(height: 12),
            FutureBuilder<List<Driver>>(
              future: service.getLastRaceResults(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                
                if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
                  return _buildEmptyState(
                    icon: Icons.timer,
                    message: 'No hay datos de última carrera',
                  );
                }
                
                final podium = snapshot.data!.take(3).toList();
                return Container(
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceColor,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: podium.asMap().entries.map((entry) {
                      final index = entry.key;
                      final driver = entry.value;
                      final colors = [
                        Colors.yellow[700],
                        Colors.grey[400],
                        Colors.orange[800],
                      ];
                      
                      return Container(
                        decoration: BoxDecoration(
                          border: index < 2 
                              ? Border(
                                  bottom: BorderSide(
                                    color: AppTheme.backgroundColor,
                                    width: 1,
                                  ),
                                )
                              : null,
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: colors[index],
                            child: Text(
                              '${index + 1}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          title: Text(
                            driver.fullName,
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                          subtitle: Text(
                            driver.team,
                            style: const TextStyle(
                              color: AppTheme.textSecondary,
                            ),
                          ),
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.primaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '#${driver.code}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primaryColor,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                );
              },
            ),
            
            const SizedBox(height: 30),
            
            // ESTADÍSTICAS RÁPIDAS
            _buildSectionHeader(
              icon: Icons.bar_chart,
              title: 'Estadísticas Rápidas',
              color: AppTheme.infoColor,
            ),
            const SizedBox(height: 12),
            _buildQuickStats(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    required IconData icon,
    required String title,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String message,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Column(
          children: [
            Icon(
              icon,
              size: 48,
              color: AppTheme.textLight,
            ),
            const SizedBox(height: 12),
            Text(
              message,
              style: TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStats() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.5,
      children: [
        _buildStatCard(
          value: '23',
          label: 'Carreras\nesta temporada',
          color: AppTheme.primaryColor,
          icon: Icons.flag,
        ),
        _buildStatCard(
          value: '10',
          label: 'Equipos\nparticipantes',
          color: AppTheme.secondaryColor,
          icon: Icons.groups,
        ),
        _buildStatCard(
          value: '20',
          label: 'Pilotos\nen parrilla',
          color: AppTheme.accentColor,
          icon: Icons.person,
        ),
        _buildStatCard(
          value: '24',
          label: 'Países\nvisitados',
          color: AppTheme.successColor,
          icon: Icons.public,
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String value,
    required String label,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: color.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: color,
              size: 20,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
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