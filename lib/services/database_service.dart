import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user_progress.dart';

/// 数据库服务类
/// 负责管理本地数据库的创建、读取和写入
class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  static Database? _database;

  factory DatabaseService() {
    return _instance;
  }

  DatabaseService._internal();

  /// 获取数据库实例
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  /// 初始化数据库
  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'assembly_learning.db');

    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  /// 创建数据库表
  Future<void> _onCreate(Database db, int version) async {
    // 用户进度表
    await db.execute('''
      CREATE TABLE user_progress(
        userId TEXT PRIMARY KEY,
        completedLessons TEXT,
        exerciseScores TEXT,
        completedChallenges TEXT,
        totalPoints INTEGER,
        streak INTEGER,
        lastStudyDate TEXT
      )
    ''');

    // 练习记录表
    await db.execute('''
      CREATE TABLE exercise_records(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        exerciseId TEXT,
        userAnswer TEXT,
        isCorrect INTEGER,
        score INTEGER,
        timestamp TEXT
      )
    ''');

    // 挑战记录表
    await db.execute('''
      CREATE TABLE challenge_records(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        challengeId TEXT,
        completed INTEGER,
        score INTEGER,
        completedDate TEXT
      )
    ''');
  }

  /// 保存用户进度
  Future<void> saveUserProgress(UserProgress progress) async {
    final db = await database;

    await db.insert('user_progress', {
      'userId': progress.userId,
      'completedLessons': progress.completedLessons.join(','),
      'exerciseScores': progress.exerciseScores.entries
          .map((e) => '${e.key}:${e.value}')
          .join(','),
      'completedChallenges': progress.completedChallenges.join(','),
      'totalPoints': progress.totalPoints,
      'streak': progress.streak,
      'lastStudyDate': progress.lastStudyDate.toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  /// 获取用户进度
  Future<UserProgress?> getUserProgress(String userId) async {
    final db = await database;

    final List<Map<String, dynamic>> maps = await db.query(
      'user_progress',
      where: 'userId = ?',
      whereArgs: [userId],
    );

    if (maps.isEmpty) return null;

    final map = maps.first;

    // 解析 completedLessons
    final completedLessons = map['completedLessons'] as String;
    final lessonsSet = completedLessons.isEmpty
        ? <String>{}
        : completedLessons.split(',').toSet();

    // 解析 exerciseScores
    final exerciseScoresStr = map['exerciseScores'] as String;
    final scoresMap = <String, int>{};
    if (exerciseScoresStr.isNotEmpty) {
      for (var entry in exerciseScoresStr.split(',')) {
        final parts = entry.split(':');
        if (parts.length == 2) {
          scoresMap[parts[0]] = int.parse(parts[1]);
        }
      }
    }

    // 解析 completedChallenges
    final completedChallenges = map['completedChallenges'] as String;
    final challengesSet = completedChallenges.isEmpty
        ? <String>{}
        : completedChallenges.split(',').toSet();

    return UserProgress(
      userId: map['userId'],
      completedLessons: lessonsSet,
      exerciseScores: scoresMap,
      completedChallenges: challengesSet,
      totalPoints: map['totalPoints'],
      streak: map['streak'],
      lastStudyDate: DateTime.parse(map['lastStudyDate']),
    );
  }

  /// 记录练习结果
  Future<void> recordExercise({
    required String exerciseId,
    required String userAnswer,
    required bool isCorrect,
    required int score,
  }) async {
    final db = await database;

    await db.insert('exercise_records', {
      'exerciseId': exerciseId,
      'userAnswer': userAnswer,
      'isCorrect': isCorrect ? 1 : 0,
      'score': score,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// 记录挑战完成情况
  Future<void> recordChallenge({
    required String challengeId,
    required bool completed,
    required int score,
  }) async {
    final db = await database;

    await db.insert('challenge_records', {
      'challengeId': challengeId,
      'completed': completed ? 1 : 0,
      'score': score,
      'completedDate': DateTime.now().toIso8601String(),
    });
  }

  /// 获取练习历史记录
  Future<List<Map<String, dynamic>>> getExerciseHistory() async {
    final db = await database;
    return await db.query(
      'exercise_records',
      orderBy: 'timestamp DESC',
      limit: 50,
    );
  }

  /// 获取挑战历史记录
  Future<List<Map<String, dynamic>>> getChallengeHistory() async {
    final db = await database;
    return await db.query(
      'challenge_records',
      orderBy: 'completedDate DESC',
      limit: 30,
    );
  }

  /// 清空所有数据
  Future<void> clearAllData() async {
    final db = await database;
    await db.delete('user_progress');
    await db.delete('exercise_records');
    await db.delete('challenge_records');
  }
}
