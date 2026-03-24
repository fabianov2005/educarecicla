import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../services/api_service.dart';

class ShellScreen extends StatelessWidget {
  final Widget child;
  final String location;

  const ShellScreen({super.key, required this.child, required this.location});

  int _currentIndex() {
    if (location.startsWith('/contents'))    return 0;
    if (location.startsWith('/identify'))    return 1;
    if (location.startsWith('/community'))   return 2;
    if (location.startsWith('/leaderboard')) return 3;
    if (location.startsWith('/impact'))      return 4;
    return 1;
  }

  void _navigate(BuildContext context, int index) {
    const routes = ['/contents', '/identify', '/community', '/leaderboard', '/impact'];
    context.go(routes[index]);
  }

  Future<void> _logout(BuildContext context) async {
    await ApiService.logout();
    if (context.mounted) context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Text('♻️ ', style: TextStyle(fontSize: 20)),
            Text('EducaRecicla', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Sair',
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex(),
        onTap: (i) => _navigate(context, i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF2E7D32),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.article_outlined), activeIcon: Icon(Icons.article), label: 'Conteúdo'),
          BottomNavigationBarItem(icon: Icon(Icons.camera_alt_outlined), activeIcon: Icon(Icons.camera_alt), label: 'Identificar'),
          BottomNavigationBarItem(icon: Icon(Icons.forum_outlined), activeIcon: Icon(Icons.forum), label: 'Comunidade'),
          BottomNavigationBarItem(icon: Icon(Icons.leaderboard_outlined), activeIcon: Icon(Icons.leaderboard), label: 'Ranking'),
          BottomNavigationBarItem(icon: Icon(Icons.public_outlined), activeIcon: Icon(Icons.public), label: 'Impacto'),
        ],
      ),
    );
  }
}
