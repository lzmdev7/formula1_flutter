import 'package:flutter/material.dart';
import '../services/sportmonks_service.dart';

class SeasonSelectorScreen extends StatefulWidget {
  final Function(int) onSeasonSelected;
  final int currentYear;
  
  const SeasonSelectorScreen({
    super.key,
    required this.onSeasonSelected,
    required this.currentYear,
  });

  @override
  State<SeasonSelectorScreen> createState() => _SeasonSelectorScreenState();
}

class _SeasonSelectorScreenState extends State<SeasonSelectorScreen> {
  late Future<List<Map<String, dynamic>>> _seasonsFuture;
  List<Map<String, dynamic>> _seasons = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSeasons();
  }

  Future<void> _loadSeasons() async {
    setState(() => _isLoading = true);
    
    try {
      final service = SportMonksService();
      final seasons = await service.getAvailableSeasons();
      
      setState(() {
        _seasons = seasons;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Seleccionar Temporada'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadSeasons,
              child: ListView(
                children: [
                  // Temporada actual destacada
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Card(
                      color: Colors.red.withOpacity(0.1),
                      child: ListTile(
                        leading: const Icon(Icons.star, color: Colors.red),
                        title: const Text(
                          'Temporada Actual',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text('Año ${widget.currentYear}'),
                        trailing: widget.currentYear == DateTime.now().year
                            ? Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Text(
                                  'ACTUAL',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              )
                            : null,
                        onTap: () {
                          widget.onSeasonSelected(widget.currentYear);
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ),
                  
                  // Lista de temporadas
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      'Temporadas Anteriores',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  
                  ..._seasons.where((s) => s['year'] != widget.currentYear.toString()).map((season) {
                    final year = int.tryParse(season['year']?.toString() ?? '0') ?? 0;
                    final isCurrent = season['isCurrent'] == true;
                    
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: _getYearColor(year),
                          child: Text(
                            season['year'].toString().substring(2),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        title: Text('Temporada ${season['year']}'),
                        subtitle: Text(_getSeasonSubtitle(year)),
                        trailing: isCurrent
                            ? const Icon(Icons.star_border, color: Colors.amber)
                            : const Icon(Icons.history),
                        onTap: () {
                          widget.onSeasonSelected(year);
                          Navigator.pop(context);
                        },
                      ),
                    );
                  }).toList(),
                  
                  // Estadísticas
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Estadísticas',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _buildStatItem(
                                  'Temporadas',
                                  _seasons.length.toString(),
                                ),
                                _buildStatItem(
                                  'Años',
                                  '${_seasons.last['year']}-${_seasons.first['year']}',
                                ),
                                _buildStatItem(
                                  'Datos',
                                  'Disponibles',
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.red,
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

  Color _getYearColor(int year) {
    final colors = [
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
    ];
    return colors[year % colors.length];
  }

  String _getSeasonSubtitle(int year) {
    final champions = {
      2023: 'Campeón: Max Verstappen',
      2022: 'Campeón: Max Verstappen',
      2021: 'Campeón: Max Verstappen',
      2020: 'Campeón: Lewis Hamilton',
      2019: 'Campeón: Lewis Hamilton',
      2018: 'Campeón: Lewis Hamilton',
      2017: 'Campeón: Lewis Hamilton',
      2016: 'Campeón: Nico Rosberg',
    };
    
    return champions[year] ?? 'Temporada $year';
  }
}