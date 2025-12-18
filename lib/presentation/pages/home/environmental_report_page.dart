import 'package:flutter/material.dart';

class EnvironmentalReportPage extends StatelessWidget {
  const EnvironmentalReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Relatório Ambiental'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Região: São Paulo',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Taxa de Reciclagem',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: 0.45,
                      backgroundColor: Colors.grey[300],
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
                    ),
                    const SizedBox(height: 4),
                    const Text('45%', style: TextStyle(fontSize: 14)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Impacto Positivo',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildImpactCard(
              icon: Icons.cloud_done,
              title: 'CO₂ Economizado',
              value: '100.5 kg',
              color: Colors.green,
            ),
            const SizedBox(height: 12),
            _buildImpactCard(
              icon: Icons.water_drop,
              title: 'Água Economizada',
              value: '500 L',
              color: Colors.blue,
            ),
            const SizedBox(height: 12),
            _buildImpactCard(
              icon: Icons.bolt,
              title: 'Energia Economizada',
              value: '200 kWh',
              color: Colors.orange,
            ),
            const SizedBox(height: 12),
            _buildImpactCard(
              icon: Icons.work,
              title: 'Empregos Criados',
              value: '10',
              color: Colors.purple,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImpactCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Card(
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(title),
        trailing: Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ),
    );
  }
}

