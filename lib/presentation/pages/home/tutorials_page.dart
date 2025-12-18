import 'package:flutter/material.dart';

class TutorialsPage extends StatelessWidget {
  const TutorialsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tutoriais'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildTutorialCard(
            context,
            title: 'Como fazer vaso com garrafa PET',
            description: 'Transforme garrafas PET em vasos decorativos',
            category: 'DIY',
            difficulty: 2,
            estimatedTime: 30,
          ),
          const SizedBox(height: 16),
          _buildTutorialCard(
            context,
            title: 'Compostagem Doméstica',
            description: 'Aprenda a fazer compostagem em casa',
            category: 'Compostagem',
            difficulty: 3,
            estimatedTime: 60,
          ),
          const SizedBox(height: 16),
          _buildTutorialCard(
            context,
            title: 'Decoração com potes de vidro',
            description: 'Reaproveite potes de vidro na decoração',
            category: 'DIY',
            difficulty: 1,
            estimatedTime: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildTutorialCard(
    BuildContext context, {
    required String title,
    required String description,
    required String category,
    required int difficulty,
    required int estimatedTime,
  }) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: () {
          // Navegar para detalhes do tutorial
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      category,
                      style: const TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.favorite_border),
                    onPressed: () {
                      // Adicionar aos favoritos
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.timer, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    '$estimatedTime min',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                  const SizedBox(width: 16),
                  Icon(Icons.star, size: 16, color: Colors.orange),
                  const SizedBox(width: 4),
                  Text(
                    'Dificuldade: $difficulty/5',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

