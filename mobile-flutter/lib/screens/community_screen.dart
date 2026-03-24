import 'package:flutter/material.dart';
import '../services/api_service.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});
  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  List<dynamic> _posts = [];
  bool _loading = true;

  @override
  void initState() { super.initState(); _load(); }

  Future<void> _load() async {
    final data = await ApiService.getFeed();
    setState(() { _posts = data; _loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _load,
        child: _loading
          ? const Center(child: CircularProgressIndicator())
          : _posts.isEmpty
            ? Center(
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const Text('💬', style: TextStyle(fontSize: 48)),
                  const SizedBox(height: 12),
                  Text('Nenhuma publicação ainda', style: TextStyle(color: Colors.grey.shade600)),
                ]),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _posts.length,
                itemBuilder: (_, i) => _PostCard(post: _posts[i]),
              ),
      ),
    );
  }
}

class _PostCard extends StatelessWidget {
  final dynamic post;
  const _PostCard({required this.post});

  @override
  Widget build(BuildContext context) {
    final username = post['username']?.toString() ?? 'Usuário';
    final content  = post['content']?.toString()  ?? '';
    final date     = post['createdAt']?.toString() ?? '';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: const Color(0xFF2E7D32).withOpacity(0.15),
                  child: Text(username[0].toUpperCase(),
                    style: const TextStyle(color: Color(0xFF2E7D32), fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(username, style: const TextStyle(fontWeight: FontWeight.bold)),
                    if (date.isNotEmpty)
                      Text(date.length > 10 ? date.substring(0, 10) : date,
                        style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
                  ],
                ),
              ],
            ),
            if (content.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(content, style: const TextStyle(fontSize: 14, height: 1.5)),
            ],
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.favorite_border, size: 16, color: Colors.grey.shade400),
                const SizedBox(width: 4),
                Text(post['likesCount']?.toString() ?? '0',
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
                const SizedBox(width: 16),
                Icon(Icons.comment_outlined, size: 16, color: Colors.grey.shade400),
                const SizedBox(width: 4),
                Text(post['commentsCount']?.toString() ?? '0',
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
