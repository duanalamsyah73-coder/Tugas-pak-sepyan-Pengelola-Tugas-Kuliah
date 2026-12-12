
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  // Membuka database
  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('tugas_kuliah.db');
    return _database!;
  }

  // Membuat database
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final pathDatabase = join(dbPath, filePath);

    return await openDatabase(
      pathDatabase,
      version: 1,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _createDB,
    );
  }

  // Membuat tabel
  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE mata_kuliah (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama_mk TEXT NOT NULL,
        dosen TEXT,
        created_at TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE tugas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        mata_kuliah_id INTEGER NOT NULL,
        judul TEXT NOT NULL,
        deskripsi TEXT,
        tenggat TEXT NOT NULL,
        status TEXT NOT NULL DEFAULT 'Belum Dikerjakan',
        FOREIGN KEY (mata_kuliah_id)
          REFERENCES mata_kuliah(id)
          ON DELETE CASCADE
      )
    ''');
  }

  // =========================
  // CRUD MATA KULIAH
  // =========================

  // Tambah mata kuliah
  Future<int> tambahMataKuliah(Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert('mata_kuliah', data);
  }

  // Tampilkan semua mata kuliah
  Future<List<Map<String, dynamic>>> getMataKuliah() async {
    final db = await database;
    return await db.query('mata_kuliah', orderBy: 'nama_mk ASC');
  }

  // Edit mata kuliah
  Future<int> updateMataKuliah(
    int id,
    Map<String, dynamic> data,
  ) async {
    final db = await database;

    return await db.update(
      'mata_kuliah',
      data,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Hapus mata kuliah
  Future<int> hapusMataKuliah(int id) async {
    final db = await database;

    return await db.delete(
      'mata_kuliah',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // =========================
  // CRUD TUGAS
  // =========================

  // Tambah tugas
  Future<int> tambahTugas(Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert('tugas', data);
  }

  // Tampilkan semua tugas beserta nama mata kuliah
  Future<List<Map<String, dynamic>>> getTugas() async {
    final db = await database;

    return await db.rawQuery('''
      SELECT tugas.*, mata_kuliah.nama_mk
      FROM tugas
      INNER JOIN mata_kuliah
      ON tugas.mata_kuliah_id = mata_kuliah.id
      ORDER BY tugas.tenggat ASC
    ''');
  }

  // Tampilkan tugas berdasarkan ID
  Future<Map<String, dynamic>?> getTugasById(int id) async {
    final db = await database;

    final hasil = await db.query(
      'tugas',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (hasil.isEmpty) return null;
    return hasil.first;
  }

  // Tampilkan tugas terlambat
  Future<List<Map<String, dynamic>>> getTugasTerlambat() async {
    final db = await database;

    return await db.rawQuery('''
      SELECT tugas.*, mata_kuliah.nama_mk
      FROM tugas
      INNER JOIN mata_kuliah
      ON tugas.mata_kuliah_id = mata_kuliah.id
      WHERE DATE(tugas.tenggat) < DATE('now', 'localtime')
      AND tugas.status != 'Selesai'
      ORDER BY tugas.tenggat ASC
    ''');
  }

  // Edit tugas
  Future<int> updateTugas(
    int id,
    Map<String, dynamic> data,
  ) async {
    final db = await database;

    return await db.update(
      'tugas',
      data,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Ubah status tugas
  Future<int> updateStatusTugas(int id, String status) async {
    final db = await database;

    return await db.update(
      'tugas',
      {'status': status},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Hapus tugas
  Future<int> hapusTugas(int id) async {
    final db = await database;

    return await db.delete(
      'tugas',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
