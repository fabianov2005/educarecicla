import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../../domain/entities/waste_material.dart';
import '../../bloc/waste_recognition/waste_recognition_bloc.dart';

class WasteRecognitionPage extends StatelessWidget {
  const WasteRecognitionPage({super.key});

  Future<void> _pickImage(BuildContext context, ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      context.read<WasteRecognitionBloc>().add(
            RecognizeFromImage(pickedFile.path),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reconhecer Resíduo'),
      ),
      body: BlocBuilder<WasteRecognitionBloc, WasteRecognitionState>(
        builder: (context, state) {
          if (state is WasteRecognitionLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is WasteRecognitionSuccess) {
            return _buildResult(context, state.material);
          }

          if (state is WasteRecognitionError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      context.read<WasteRecognitionBloc>().add(
                            const RecognizeFromImage(''),
                          );
                    },
                    child: const Text('Tentar Novamente'),
                  ),
                ],
              ),
            );
          }

          return _buildInitialState(context);
        },
      ),
    );
  }

  Widget _buildInitialState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.camera_alt,
            size: 100,
            color: Colors.green,
          ),
          const SizedBox(height: 24),
          const Text(
            'Reconhecer Resíduo',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Capture uma foto ou escaneie o código de barras',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 48),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: () => _pickImage(context, ImageSource.camera),
                icon: const Icon(Icons.camera),
                label: const Text('Câmera'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              ElevatedButton.icon(
                onPressed: () => _pickImage(context, ImageSource.gallery),
                icon: const Icon(Icons.photo_library),
                label: const Text('Galeria'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildResult(BuildContext context, WasteMaterial material) {
    return SingleChildScrollView(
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
                    'Material Identificado',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ListTile(
                    leading: const Icon(Icons.category, color: Colors.green),
                    title: const Text('Tipo'),
                    subtitle: Text(_getMaterialTypeName(material.type)),
                  ),
                  ListTile(
                    leading: const Icon(Icons.label, color: Colors.blue),
                    title: const Text('Nome'),
                    subtitle: Text(material.name),
                  ),
                  ListTile(
                    leading: const Icon(Icons.description, color: Colors.orange),
                    title: const Text('Descrição'),
                    subtitle: Text(material.description),
                  ),
                  if (material.confidence != null)
                    ListTile(
                      leading: const Icon(Icons.verified, color: Colors.purple),
                      title: const Text('Confiança'),
                      subtitle: Text('${(material.confidence! * 100).toStringAsFixed(1)}%'),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const WasteRecognitionPage(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
            ),
            child: const Text('Reconhecer Outro Material'),
          ),
        ],
      ),
    );
  }

  String _getMaterialTypeName(MaterialType type) {
    switch (type) {
      case MaterialType.plasticPet:
        return 'Plástico PET';
      case MaterialType.plasticPp:
        return 'Plástico PP';
      case MaterialType.plasticPe:
        return 'Plástico PE';
      case MaterialType.glass:
        return 'Vidro';
      case MaterialType.cardboard:
        return 'Papelão';
      case MaterialType.aluminum:
        return 'Alumínio';
      case MaterialType.steel:
        return 'Aço';
      case MaterialType.longLifePackaging:
        return 'Embalagem Longa Vida';
      case MaterialType.organic:
        return 'Orgânico';
      case MaterialType.other:
        return 'Outro';
    }
  }
}

