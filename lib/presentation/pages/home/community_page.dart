import 'package:flutter/material.dart';

class CommunityPage extends StatelessWidget {
  const CommunityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Comunidade'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle),
            onPressed: () {
              // Criar novo post
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildPost(
            userName: 'Maria Silva',
            content: 'Acabei de transformar garrafas PET em vasos! Ficou incrível! 🌱',
            imageUrl: null,
            likesCount: 15,
            commentsCount: 3,
            timeAgo: '2h',
          ),
          const SizedBox(height: 16),
          _buildPost(
            userName: 'João Santos',
            content: 'Dica: sempre lave as embalagens antes de reciclar. Isso ajuda muito no processo! ♻️',
            imageUrl: null,
            likesCount: 28,
            commentsCount: 5,
            timeAgo: '5h',
          ),
          const SizedBox(height: 16),
          _buildPost(
            userName: 'Ana Costa',
            content: 'Compartilhando meu projeto de compostagem caseira!',
            imageUrl: null,
            likesCount: 42,
            commentsCount: 8,
            timeAgo: '1d',
          ),
        ],
      ),
    );
  }

  Widget _buildPost({
    required String userName,
    required String content,
    String? imageUrl,
    required int likesCount,
    required int commentsCount,
    required String timeAgo,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.green,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        timeAgo,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(content),
            if (imageUrl != null) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  imageUrl,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.favorite_border),
                  onPressed: () {},
                ),
                Text('$likesCount'),
                const SizedBox(width: 16),
                IconButton(
                  icon: const Icon(Icons.comment),
                  onPressed: () {},
                ),
                Text('$commentsCount'),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.share),
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

