import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:cinema_booking_app/app/data/models/user_model.dart';
import 'package:cinema_booking_app/app/data/models/theater_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('cinema_booking.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const realType = 'REAL NOT NULL';

    await db.execute('''
      CREATE TABLE users (
        id $idType,
        fullName $textType,
        email $textType UNIQUE,
        password $textType
      )
    ''');

    await db.execute('''
      CREATE TABLE theaters (
        id $idType,
        name $textType,
        city $textType,
        latitude $realType,
        longitude $realType
      )
    ''');

    // Insert sample theaters
    await _insertSampleTheaters(db);
  }

  Future _insertSampleTheaters(Database db) async {
    final theaters = [
      {'name': 'XI CINEMA', 'city': 'MEDAN', 'latitude': 3.5952, 'longitude': 98.6722},
      {'name': 'PONDOK KELAPA 21', 'city': 'MEDAN', 'latitude': 3.5840, 'longitude': 98.6750},
      {'name': 'CGV', 'city': 'MEDAN', 'latitude': 3.6000, 'longitude': 98.6800},
      {'name': 'CINEPOLIS', 'city': 'MEDAN', 'latitude': 3.5900, 'longitude': 98.6700},
      {'name': 'CP MALL', 'city': 'MEDAN', 'latitude': 3.5850, 'longitude': 98.6680},
      {'name': 'HERMES', 'city': 'MEDAN', 'latitude': 3.5920, 'longitude': 98.6760},
    ];

    for (var theater in theaters) {
      await db.insert('theaters', theater);
    }
  }

  // User operations
  Future<int> createUser(UserModel user) async {
    final db = await instance.database;
    return await db.insert('users', user.toMap());
  }

  Future<UserModel?> getUserByEmail(String email) async {
    final db = await instance.database;
    final maps = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );

    if (maps.isNotEmpty) {
      return UserModel.fromMap(maps.first);
    }
    return null;
  }

  Future<UserModel?> loginUser(String email, String password) async {
    final db = await instance.database;
    final maps = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );

    if (maps.isNotEmpty) {
      return UserModel.fromMap(maps.first);
    }
    return null;
  }

  // Theater operations
  Future<List<TheaterModel>> getTheatersByCity(String city) async {
    final db = await instance.database;
    final maps = await db.query(
      'theaters',
      where: 'city = ?',
      whereArgs: [city],
    );

    return maps.map((map) => TheaterModel.fromMap(map)).toList();
  }

  Future<List<String>> getCities() async {
    final db = await instance.database;
    final maps = await db.rawQuery('SELECT DISTINCT city FROM theaters');
    return maps.map((map) => map['city'] as String).toList();
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}