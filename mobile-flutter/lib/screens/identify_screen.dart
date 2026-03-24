import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/api_service.dart';

class IdentifyScreen extends StatefulWidget {
  const IdentifyScreen({super.key});
  @override
  State<IdentifyScreen> createState() => _IdentifyScreenState();
}

class _IdentifyScreenState extends State<IdentifyScreen> {
  final _picker = ImagePicker();
  bool _loading = false;
  String? _imagePath;
  Map<String, dynamic>? _result;
  String? _error;

  Future<void> _pick(ImageSource source) async {
    final file = await _picker.pickImage(source: source, imageQuality: 80);
    if (file == null) return;
    setState(() { _imagePath = file.path; _result = null; _error = null; });
    await _analyze(file.path);
  }

  Future<void> _analyze(String path) async {
    setState(() { _loading = true; _error = null; });
    final result = await ApiService.identifyMaterial(path);
    setState(() {
      _loading = false;
      if (result != null) {
        _result = result;
      } else {
        _error = 'Erro ao analisar a imagem. Tente novamente.';
      }
    });
  }

  Color _confidenceColor(dynamic conf) {
    final v = (conf is double ? conf : double.tryParse(conf.toString()) ?? 0);
    if (v >= 0.7) return Colors.green;
    if (v >= 0.4) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Card(
            color: const Color(0xFF1B5E20),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Text('🔍', style: TextStyle(fontSize: 40)),
                  const SizedBox(height: 8),
                  Text('Identificar Material',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  const Text('Tire uma foto ou selecione da galeria',
                    style: TextStyle(color: Colors.white70, fontSize: 13), textAlign: TextAlign.center),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Camera buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _loading ? null : () => _pick(ImageSource.camera),
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Câmera'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _loading ? null : () => _pick(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Galeria'),
                ),
              ),
            ],
          ),

          // Image preview
          if (_imagePath != null) ...[
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.network('file://$_imagePath', height: 200, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 200, color: Colors.grey.shade100,
                  child: const Center(child: Icon(Icons.image, size: 60, color: Colors.grey)),
                ),
              ),
            ),
          ],

          // Loading
          if (_loading) ...[
            const SizedBox(height: 24),
            const Center(child: CircularProgressIndicator()),
            const SizedBox(height: 8),
            const Center(child: Text('Analisando com IA...', style: TextStyle(color: Colors.grey))),
          ],

          // Error
          if (_error != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(10)),
              child: Text('⚠️ $_error', style: const TextStyle(color: Color(0xFFC62828))),
            ),
          ],

          // Results
          if (_result != null) ...[
            const SizedBox(height: 20),
            _ResultCard(result: _result!, confidenceColor: _confidenceColor),
          ],
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  final Map<String, dynamic> result;
  final Color Function(dynamic) confidenceColor;

  const _ResultCard({required this.result, required this.confidenceColor});

  @override
  Widget build(BuildContext context) {
    final detections = (result['detections'] as List<dynamic>? ?? []);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Main result
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.category, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(width: 8),
                    Text('Resultado Principal',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
                const Divider(),
                _row('Categoria', result['category']?.toString() ?? 'Desconhecido'),
                _row('Material', result['material']?.toString() ?? '-'),
                if (result['confidence'] != null)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Confiança', style: TextStyle(color: Colors.grey)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: confidenceColor(result['confidence']).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: confidenceColor(result['confidence']).withOpacity(0.5)),
                        ),
                        child: Text(
                          '${((result['confidence'] as double? ?? 0) * 100).toStringAsFixed(0)}%',
                          style: TextStyle(color: confidenceColor(result['confidence']), fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                if (result['suggestion'] != null) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(8)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('💡 ', style: TextStyle(fontSize: 16)),
                        Expanded(child: Text(result['suggestion'].toString(),
                          style: const TextStyle(color: Color(0xFF1B5E20), fontSize: 13))),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),

        // All detections
        if (detections.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text('Todos os objetos detectados',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Colors.grey.shade600)),
          const SizedBox(height: 6),
          ...detections.map((d) => Card(
            margin: const EdgeInsets.only(bottom: 6),
            child: ListTile(
              dense: true,
              leading: CircleAvatar(
                radius: 16,
                backgroundColor: confidenceColor(d['confidence']).withOpacity(0.15),
                child: Text(
                  '${((d['confidence'] as double? ?? 0) * 100).toStringAsFixed(0)}%',
                  style: TextStyle(fontSize: 9, color: confidenceColor(d['confidence']), fontWeight: FontWeight.bold),
                ),
              ),
              title: Text(d['label']?.toString() ?? '', style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(d['category']?.toString() ?? ''),
            ),
          )),
        ],
      ],
    );
  }

  Widget _row(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    ),
  );
}
