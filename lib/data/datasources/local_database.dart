import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import '../models/waste_material_dto.dart';
import '../models/tutorial_dto.dart';
import '../models/collection_point_dto.dart';

class LocalDatabase {
  static final LocalDatabase _instance = LocalDatabase._internal();
  static Database? _database;

  factory LocalDatabase() {
    return _instance;
  }

  LocalDatabase._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, 'educarecicla.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Tabela de materiais reconhecidos
    await db.execute('''
      CREATE TABLE waste_materials (
        id TEXT PRIMARY KEY,
        type TEXT NOT NULL,
        name TEXT NOT NULL,
        description TEXT NOT NULL,
        confidence REAL,
        identified_at TEXT,
        created_at TEXT NOT NULL
      )
    ''');

    // Tabela de tutoriais favoritos
    await db.execute('''
      CREATE TABLE favorite_tutorials (
        id TEXT PRIMARY KEY,
        tutorial_id TEXT NOT NULL,
        user_id TEXT NOT NULL,
        saved_at TEXT NOT NULL
      )
    ''');

    // Tabela de pontos de coleta
    await db.execute('''
      CREATE TABLE collection_points (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        address TEXT NOT NULL,
        latitude REAL NOT NULL,
        longitude REAL NOT NULL,
        accepted_materials TEXT NOT NULL,
        phone TEXT,
        email TEXT,
        website TEXT,
        cached_at TEXT NOT NULL
      )
    ''');

    // Tabela de relatórios ambientais
    await db.execute('''
      CREATE TABLE environmental_reports (
        id TEXT PRIMARY KEY,
        region TEXT NOT NULL,
        latitude REAL NOT NULL,
        longitude REAL NOT NULL,
        recycling_rate REAL NOT NULL,
        report_date TEXT NOT NULL,
        cached_at TEXT NOT NULL
      )
    ''');

    // Índices
    await db.execute('CREATE INDEX idx_waste_materials_created_at ON waste_materials(created_at)');
    await db.execute('CREATE INDEX idx_favorite_tutorials_user_id ON favorite_tutorials(user_id)');
    await db.execute('CREATE INDEX idx_collection_points_location ON collection_points(latitude, longitude)');
  }

  // Waste Materials
  Future<void> insertWasteMaterial(WasteMaterialDto material) async {
    final db = await database;
    await db.insert(
      'waste_materials',
      {
        'id': material.id,
        'type': material.type,
        'name': material.name,
        'description': material.description,
        'confidence': material.confidence,
        'identified_at': material.identifiedAt,
        'created_at': DateTime.now().toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getWasteMaterials({int limit = 50}) async {
    final db = await database;
    return await db.query(
      'waste_materials',
      orderBy: 'created_at DESC',
      limit: limit,
    );
  }

  // Favorite Tutorials
  Future<void> insertFavoriteTutorial(String userId, String tutorialId) async {
    final db = await database;
    await db.insert(
      'favorite_tutorials',
      {
        'id': '${userId}_$tutorialId',
        'tutorial_id': tutorialId,
        'user_id': userId,
        'saved_at': DateTime.now().toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> removeFavoriteTutorial(String userId, String tutorialId) async {
    final db = await database;
    await db.delete(
      'favorite_tutorials',
      where: 'user_id = ? AND tutorial_id = ?',
      whereArgs: [userId, tutorialId],
    );
  }

  Future<List<String>> getFavoriteTutorialIds(String userId) async {
    final db = await database;
    final results = await db.query(
      'favorite_tutorials',
      where: 'user_id = ?',
      whereArgs: [userId],
      columns: ['tutorial_id'],
    );
    return results.map((row) => row['tutorial_id'] as String).toList();
  }

  // Collection Points
  Future<void> insertCollectionPoint(CollectionPointDto point) async {
    final db = await database;
    await db.insert(
      'collection_points',
      {
        'id': point.id,
        'name': point.name,
        'address': point.address,
        'latitude': point.latitude,
        'longitude': point.longitude,
        'accepted_materials': point.acceptedMaterials.join(','),
        'phone': point.phone,
        'email': point.email,
        'website': point.website,
        'cached_at': DateTime.now().toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getCollectionPoints({
    double? latitude,
    double? longitude,
    double? radiusKm,
  }) async {
    final db = await database;
    if (latitude != null && longitude != null && radiusKm != null) {
      // Busca por proximidade (simplificado)
      return await db.query(
        'collection_points',
        where: '''
          ABS(latitude - ?) < ? AND ABS(longitude - ?) < ?
        ''',
        whereArgs: [latitude, radiusKm / 111.0, longitude, radiusKm / 111.0],
      );
    }
    return await db.query('collection_points');
  }

  Future<void> clearCache() async {
    final db = await database;
    await db.delete('waste_materials');
    await db.delete('collection_points');
    await db.delete('environmental_reports');
  }
}

