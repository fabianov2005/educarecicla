import 'package:flutter/material.dart';
import '../services/api_service.dart';

class ContentsScreen extends StatefulWidget {
  const ContentsScreen({super.key});
  @override
  State<ContentsScreen> createState() => _ContentsScreenState();
}

class _ContentsScreenState extends State<ContentsScreen> {
  List<dynamic> _contents = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await ApiService.getContents();
    setState(() { _contents = data; _loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _load,
        child: _loading
          ? const Center(child: CircularProgressIndicator())
          : _contents.isEmpty
            ? _empty()
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _contents.length,
                itemBuilder: (_, i) => _ContentCard(item: _contents[i]),
              ),
      ),
    );
  }

  Widget _empty() => Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('📚', style: TextStyle(fontSize: 48)),
        const SizedBox(height: 12),
        Text('Nenhum conteúdo disponível',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey)),
      ],
    ),
  );
}

class _ContentCard extends StatelessWidget {
  final dynamic item;
  const _ContentCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 120,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
              ),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
            ),
            child: Center(
              child: Text(
                _emoji(item['category']?.toString()),
                style: const TextStyle(fontSize: 48),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (item['category'] != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E7D32).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(item['category'].toString(),
                      style: const TextStyle(color: Color(0xFF2E7D32), fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                const SizedBox(height: 6),
                Text(item['title']?.toString() ?? 'Sem título',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                if (item['description'] != null) ...[
                  const SizedBox(height: 4),
                  Text(item['description'].toString(),
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                    maxLines: 2, overflow: TextOverflow.ellipsis),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _emoji(String? cat) {
    switch (cat?.toLowerCase()) {
      case 'plastico': case 'plástico': return '🧴';
      case 'papel': return '📄';
      case 'vidro': return '🫙';
      case 'metal': return '🥫';
      case 'organico': case 'orgânico': return '🌿';
      default: return '♻️';
    }
  }
}
