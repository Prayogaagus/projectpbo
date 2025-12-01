import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';

import 'models/mahasiswa.dart';
import 'models/matakuliah.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('matakuliah.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getApplicationDocumentsDirectory();
    final path = join(dbPath.path, fileName);
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE matakuliah (
        id TEXT PRIMARY KEY,
        namaMatkul TEXT NOT NULL,
        dosen TEXT NOT NULL,
        sks INTEGER NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE mahasiswa (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        nim TEXT NOT NULL,
        semester INTEGER NOT NULL,
        mataKuliahId TEXT NOT NULL,
        FOREIGN KEY (mataKuliahId) REFERENCES matakuliah(id)
      )
    ''');
  }

  Future<void> insertMataKuliah(MataKuliah mataKuliah) async {
    final db = await database;
    await db.insert(
      'matakuliah',
      mataKuliah.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<MataKuliah>> getAllMataKuliah() async {
    final db = await database;
    final maps = await db.query('matakuliah');
    return maps.map((map) => MataKuliah.fromMap(map)).toList();
  }

  Future<void> insertMahasiswa(Mahasiswa mahasiswa, String mataKuliahId) async {
    final db = await database;
    await db.insert(
      'mahasiswa',
      mahasiswa.toMap()..['mataKuliahId'] = mataKuliahId,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Mahasiswa>> getMahasiswaByMataKuliah(String mataKuliahId) async {
    final db = await database;
    final maps = await db.query(
      'mahasiswa',
      where: 'mataKuliahId = ?',
      whereArgs: [mataKuliahId],
    );
    return maps.map((map) => Mahasiswa.fromMap(map)).toList();
  }

  Future<void> updateMahasiswa(Mahasiswa mahasiswa, String mataKuliahId) async {
    final db = await database;
    await db.update(
      'mahasiswa',
      mahasiswa.toMap()..['mataKuliahId'] = mataKuliahId,
      where: 'id = ?',
      whereArgs: [mahasiswa.id],
    );
  }

  Future<void> deleteMahasiswa(int id) async {
    final db = await database;
    await db.delete(
      'mahasiswa',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> close() async {
    final db = await database;
    db.close();
  }
}
