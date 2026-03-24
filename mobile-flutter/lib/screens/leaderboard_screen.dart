import 'package:flutter/material.dart';
import '../services/api_service.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});
  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  List<dynamic> _ranking = [];
  bool _loading = true;

  @override
  void initState() { super.initState(); _load(); }

  Future<void> _load() async {
    final data = await ApiService.getLeaderboard();
    setState(() { _ranking = data; _loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _load,
        child: _loading
          ? const Center(child: CircularProgressIndicator())
          : _ranking.isEmpty
            ? Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Text('🏆', style: TextStyle(fontSize: 48)),
                const SizedBox(height: 12),
                Text('Nenhum dado de ranking', style: TextStyle(color: Colors.grey.shade600)),
              ]))
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _ranking.length,
                itemBuilder: (_, i) => _RankCard(item: _ranking[i], position: i + 1),
              ),
      ),
    );
  }
}

class _RankCard extends StatelessWidget {
  final dynamic item;
  final int position;
  const _RankCard({required this.item, required this.position});

  String get _medal {
    if (position == 1) return '🥇';
    if (position == 2) return '🥈';
    if (position == 3) return '🥉';
    return '$position°';
  }

  Color get _bg {
    if (position == 1) return const Color(0xFFFFF9C4);
    if (position == 2) return const Color(0xFFF5F5F5);
    if (position == 3) return const Color(0xFFFBE9E7);
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    final username = item['username']?.toString() ?? 'Usuário';
    final points   = item['points']?.toString()   ?? '0';
    final level    = item['level']?.toString()     ?? '1';

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      color: _bg,
      child: ListTile(
        leading: SizedBox(
          width: 40,
          child: Center(
            child: Text(_medal, style: const TextStyle(fontSize: 22)),
          ),
        ),
        title: Text(username, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('Nível $level', style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text('$points pts',
              style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2E7D32), fontSize: 15)),
          ],
        ),
      ),
    );
  }
}
