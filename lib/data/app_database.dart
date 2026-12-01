import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../data/seed_questions.dart';
import '../models/models.dart';

/// Penyimpanan lokal berbasis SQLite.
///
/// - Desktop (Windows/Linux/macOS) memakai sqflite_common_ffi.
/// - Android/iOS memakai sqflite bawaan.
class AppDatabase {
  AppDatabase._();
  static final AppDatabase instance = AppDatabase._();

  Database? _db;

  /// Paksa sqflite jalan tanpa isolate (dipakai di widget test supaya
  /// tidak bergantung pada event loop nyata di luar fake-async zone).
  static bool forceNoIsolate = false;

  /// Path database alternatif (dipakai test: in-memory supaya test file
  /// yang jalan paralel tidak saling mengunci file DB yang sama).
  static String? pathOverride;

  static const _dbName = 'cpns_trainer.db';
  static const _dbVersion = 1;

  Future<Database> get database async => _db ??= await _open();

  Future<Database> _open() async {
    if (forceNoIsolate) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfiNoIsolate;
    } else if (!Platform.isAndroid && !Platform.isIOS) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }

    final path = pathOverride ?? p.join(await getDatabasesPath(), _dbName);

    final db = await openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
      onConfigure: (db) => db.execute('PRAGMA foreign_keys = ON'),
    );
    // Sinkronkan bank soal: soal baru di seed_questions.dart ikut masuk
    // ke DB yang sudah ada (tanpa menghapus riwayat jawaban lama).
    await _syncSeed(db);
    return db;
  }

  /// Insert soal dari seed yang belum ada di DB (dicocokkan dari teks soal).
  Future<void> _syncSeed(Database db) async {
    final rows = await db.query('questions', columns: ['question']);
    final existing =
        rows.map((r) => r['question'] as String).toSet();

    final missing =
        seedQuestions.where((q) => !existing.contains(q.question));
    if (missing.isEmpty) return;

    final batch = db.batch();
    for (final q in missing) {
      batch.insert('questions', q.toMap());
    }
    await batch.commit(noResult: true);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE questions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        category TEXT NOT NULL,
        question TEXT NOT NULL,
        options TEXT NOT NULL,
        answer_index INTEGER NOT NULL,
        explanation TEXT NOT NULL,
        difficulty TEXT NOT NULL DEFAULT 'sedang'
      )
    ''');

    await db.execute('''
      CREATE TABLE attempts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        question_id INTEGER NOT NULL,
        category TEXT NOT NULL,
        selected_index INTEGER NOT NULL,
        is_correct INTEGER NOT NULL,
        answered_at TEXT NOT NULL,
        FOREIGN KEY (question_id) REFERENCES questions (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE sessions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        category TEXT NOT NULL,
        mode TEXT NOT NULL,
        total INTEGER NOT NULL,
        correct INTEGER NOT NULL,
        wrong INTEGER NOT NULL,
        skipped INTEGER NOT NULL,
        score REAL NOT NULL,
        elapsed_seconds INTEGER NOT NULL,
        finished_at TEXT NOT NULL
      )
    ''');

    await db.execute(
        'CREATE INDEX idx_attempts_question ON attempts (question_id)');
    await db.execute(
        'CREATE INDEX idx_questions_category ON questions (category)');

    // Seed bank soal awal.
    final batch = db.batch();
    for (final q in seedQuestions) {
      batch.insert('questions', q.toMap());
    }
    await batch.commit(noResult: true);
  }

  // =========================== Questions ===========================

  Future<int> countQuestions({String? category}) async {
    final db = await database;
    final result = await db.rawQuery(
      category == null
          ? 'SELECT COUNT(*) AS c FROM questions'
          : 'SELECT COUNT(*) AS c FROM questions WHERE category = ?',
      category == null ? null : [category],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// Ambil [limit] soal (acak) untuk kategori tertentu, atau semua kategori
  /// bila [category] null.
  Future<List<Question>> fetchQuestions({
    String? category,
    int limit = 10,
  }) async {
    final db = await database;
    final rows = await db.query(
      'questions',
      where: category == null ? null : 'category = ?',
      whereArgs: category == null ? null : [category],
      orderBy: 'RANDOM()',
      limit: limit,
    );
    return rows.map(Question.fromMap).toList();
  }

  Future<Question?> getQuestion(int id) async {
    final db = await database;
    final rows = await db.query('questions', where: 'id = ?', whereArgs: [id]);
    if (rows.isEmpty) return null;
    return Question.fromMap(rows.first);
  }

  // =========================== Attempts ===========================

  Future<void> saveAttempt({
    required int questionId,
    required String category,
    required int selectedIndex,
    required bool isCorrect,
  }) async {
    final db = await database;
    await db.insert('attempts', {
      'question_id': questionId,
      'category': category,
      'selected_index': selectedIndex,
      'is_correct': isCorrect ? 1 : 0,
      'answered_at': DateTime.now().toIso8601String(),
    });
  }

  Future<Stats> stats() async {
    final db = await database;
    final agg = await db.rawQuery(
      'SELECT COUNT(*) AS answered, COALESCE(SUM(is_correct), 0) AS correct '
      'FROM attempts',
    );
    final answered = (agg.first['answered'] as int?) ?? 0;
    final correct = (agg.first['correct'] as int?) ?? 0;
    final total = await countQuestions();
    return Stats(
      answered: answered,
      correct: correct,
      totalQuestions: total,
    );
  }

  /// Akurasi per kategori untuk halaman progres.
  Future<Map<String, Stats>> statsByCategory() async {
    final db = await database;
    final rows = await db.rawQuery('''
      SELECT q.category AS category,
             COUNT(a.id) AS answered,
             COALESCE(SUM(a.is_correct), 0) AS correct
      FROM questions q
      LEFT JOIN attempts a ON a.question_id = q.id
      GROUP BY q.category
    ''');

    final result = <String, Stats>{};
    for (final row in rows) {
      final category = row['category'] as String;
      result[category] = Stats(
        answered: (row['answered'] as int?) ?? 0,
        correct: (row['correct'] as int?) ?? 0,
        totalQuestions: await countQuestions(category: category),
      );
    }
    return result;
  }

  // =========================== Sessions ===========================

  Future<int> saveSession(QuizResult result) async {
    final db = await database;
    return db.insert('sessions', {
      'category': result.category,
      'mode': result.mode,
      'total': result.total,
      'correct': result.correct,
      'wrong': result.wrong,
      'skipped': result.skipped,
      'score': result.score,
      'elapsed_seconds': result.elapsed.inSeconds,
      'finished_at': DateTime.now().toIso8601String(),
    });
  }

  Future<List<Map<String, dynamic>>> recentSessions({int limit = 10}) async {
    final db = await database;
    return db.query('sessions', orderBy: 'finished_at DESC', limit: limit);
  }

  /// Reset seluruh riwayat (soal tetap).
  Future<void> resetProgress() async {
    final db = await database;
    await db.delete('attempts');
    await db.delete('sessions');
  }
}
