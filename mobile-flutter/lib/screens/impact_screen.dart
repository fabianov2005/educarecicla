import 'package:flutter/material.dart';
import '../services/api_service.dart';

class ImpactScreen extends StatefulWidget {
  const ImpactScreen({super.key});
  @override
  State<ImpactScreen> createState() => _ImpactScreenState();
}

class _ImpactScreenState extends State<ImpactScreen> {
  Map<String, dynamic>? _report;
  bool _loading = false;
  String? _error;

  // São Paulo default for quick demo
  final double _lat = -23.5505;
  final double _lon = -46.6333;

  @override
  void initState() { super.initState(); _load(); }

  Future<void> _load() async {
    setState(() { _loading = true; _error = null; });
    final data = await ApiService.getImpactReport(_lat, _lon);
    setState(() {
      _loading = false;
      if (data != null) {
        _report = data;
      } else {
        _error = 'Não foi possível carregar o relatório de impacto.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _load,
        child: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Text('🌍', style: TextStyle(fontSize: 48)),
                    const SizedBox(height: 12),
                    Text(_error!, textAlign: TextAlign.center, style: TextStyle(color: Colors.grey.shade600)),
                    const SizedBox(height: 16),
                    ElevatedButton(onPressed: _load, child: const Text('Tentar novamente')),
                  ]),
                ),
              )
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Header
                    Card(
                      color: const Color(0xFF1B5E20),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(children: [
                          const Text('🌍', style: TextStyle(fontSize: 40)),
                          const SizedBox(height: 8),
                          Text('Relatório de Impacto',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: Colors.white, fontWeight: FontWeight.bold)),
                          Text('Lat: $_lat  ·  Lon: $_lon',
                            style: const TextStyle(color: Colors.white60, fontSize: 12)),
                        ]),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Stats grid
                    if (_report != null) ...[
                      GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 1.4,
                        children: [
                          _StatCard('♻️', 'Pontos de Coleta', _report!['collectionPoints']?.toString() ?? '0'),
                          _StatCard('🏘️', 'Municípios', _report!['municipalitiesCount']?.toString() ?? '0'),
                          _StatCard('📦', 'Material Coletado', '${_report!['totalMaterialKg'] ?? 0} kg'),
                          _StatCard('🌱', 'CO₂ Evitado', '${_report!['co2Avoided'] ?? 0} kg'),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Collection points list
                      if (_report!['nearbyPoints'] != null) ...[
                        Text('Pontos próximos', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        ...(_report!['nearbyPoints'] as List<dynamic>? ?? []).map((p) => Card(
                          margin: const EdgeInsets.only(bottom: 6),
                          child: ListTile(
                            leading: const CircleAvatar(
                              backgroundColor: Color(0xFFE8F5E9),
                              child: Text('📍', style: TextStyle(fontSize: 18)),
                            ),
                            title: Text(p['name']?.toString() ?? 'Ponto', style: const TextStyle(fontWeight: FontWeight.w600)),
                            subtitle: Text(p['address']?.toString() ?? ''),
                          ),
                        )),
                      ],

                      // Raw report if no structured data
                      if (_report!['nearbyPoints'] == null) ...[
                        Card(child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Text(_report.toString(), style: const TextStyle(fontSize: 13)),
                        )),
                      ],
                    ],
                  ],
                ),
              ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String emoji;
  final String label;
  final String value;
  const _StatCard(this.emoji, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1B5E20))),
            Text(label, style: TextStyle(color: Colors.grey.shade600, fontSize: 11), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
