import 'package:flutter/foundation.dart';
import '../models/lesson.dart';
import '../models/exercise.dart';
import '../models/challenge.dart';
import '../models/user_progress.dart';
import '../services/database_service.dart';
import '../services/storage_service.dart';
import '../data/lessons_data.dart';
import '../data/exercises_data.dart';
import '../data/challenges_data.dart';

/// 学习进度状态管理
class LearningProvider with ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();
  final StorageService _storageService = StorageService();

  // 当前用户ID
  String _userId = 'default_user';

  // 用户进度
  UserProgress? _userProgress;

  // 课程列表
  List<Lesson> _lessons = [];

  // 练习题列表
  List<Exercise> _exercises = [];

  // 挑战列表
  List<Challenge> _challenges = [];

  // 当前选中的课程
  Lesson? _currentLesson;

  // 当前选中的练习
  Exercise? _currentExercise;

  // 当前的挑战
  Challenge? _todayChallenge;

  // Getters
  String get userId => _userId;
  UserProgress? get userProgress => _userProgress;
  List<Lesson> get lessons => _lessons;
  List<Exercise> get exercises => _exercises;
  List<Challenge> get challenges => _challenges;
  Lesson? get currentLesson => _currentLesson;
  Exercise? get currentExercise => _currentExercise;
  Challenge? get todayChallenge => _todayChallenge;

  /// 初始化
  Future<void> initialize() async {
    // 先初始化存储服务
    await _storageService.init();

    // 加载数据
    _lessons = LessonsData.getLessons();
    _exercises = ExercisesData.getExercises();
    _challenges = ChallengesData.getChallenges();

    // 加载用户进度
    await loadUserProgress();

    // 设置今日挑战
    _setTodayChallenge();

    notifyListeners();
  }

  /// 加载用户进度
  Future<void> loadUserProgress() async {
    _userProgress = await _dbService.getUserProgress(_userId);

    // 如果没有进度记录,创建新的
    if (_userProgress == null) {
      _userProgress = UserProgress(
        userId: _userId,
        completedLessons: {},
        exerciseScores: {},
        completedChallenges: {},
        totalPoints: 0,
        streak: 0,
        lastStudyDate: DateTime.now(),
      );
      await _dbService.saveUserProgress(_userProgress!);
    } else {
      // 更新连续学习天数
      _userProgress = _userProgress!.updateStreak();
      await _dbService.saveUserProgress(_userProgress!);
    }

    notifyListeners();
  }

  /// 设置今日挑战
  void _setTodayChallenge() {
    final today = DateTime.now();
    final todayStr = '${today.year}-${today.month}-${today.day}';

    try {
      // 检查是否已经设置过今日挑战
      final lastChallengeDate = _storageService.getString(
        StorageService.keyLastChallengeDate,
      );

      if (lastChallengeDate != todayStr) {
        // 随机选择一个挑战
        if (_challenges.isNotEmpty) {
          final index = today.day % _challenges.length;
          _todayChallenge = _challenges[index];
          _storageService.setString(
            StorageService.keyLastChallengeDate,
            todayStr,
          );
        }
      } else {
        // 使用之前的挑战
        if (_challenges.isNotEmpty) {
          final index = today.day % _challenges.length;
          _todayChallenge = _challenges[index];
        }
      }
    } catch (e) {
      // 如果存储服务出错，设置默认挑战
      if (_challenges.isNotEmpty) {
        final index = today.day % _challenges.length;
        _todayChallenge = _challenges[index];
      }
    }
  }

  /// 选择课程
  void selectLesson(Lesson lesson) {
    _currentLesson = lesson;
    notifyListeners();
  }

  /// 完成课程
  Future<void> completeLesson(String lessonId) async {
    if (_userProgress == null) return;

    final newCompletedLessons = Set<String>.from(
      _userProgress!.completedLessons,
    )..add(lessonId);

    _userProgress = UserProgress(
      userId: _userProgress!.userId,
      completedLessons: newCompletedLessons,
      exerciseScores: _userProgress!.exerciseScores,
      completedChallenges: _userProgress!.completedChallenges,
      totalPoints: _userProgress!.totalPoints + 10, // 完成课程奖励10分
      streak: _userProgress!.streak,
      lastStudyDate: DateTime.now(),
    );

    await _dbService.saveUserProgress(_userProgress!);
    notifyListeners();
  }

  /// 选择练习题
  void selectExercise(Exercise exercise) {
    _currentExercise = exercise;
    notifyListeners();
  }

  /// 提交练习答案
  Future<bool> submitExercise(String exerciseId, String answer) async {
    if (_userProgress == null) return false;

    final exercise = _exercises.firstWhere((e) => e.id == exerciseId);
    final isCorrect =
        exercise.answer.trim().toUpperCase() == answer.trim().toUpperCase();
    final score = isCorrect ? exercise.points : 0;

    // 记录练习结果
    await _dbService.recordExercise(
      exerciseId: exerciseId,
      userAnswer: answer,
      isCorrect: isCorrect,
      score: score,
    );

    // 更新用户进度
    final newScores = Map<String, int>.from(_userProgress!.exerciseScores);
    newScores[exerciseId] = score;

    _userProgress = UserProgress(
      userId: _userProgress!.userId,
      completedLessons: _userProgress!.completedLessons,
      exerciseScores: newScores,
      completedChallenges: _userProgress!.completedChallenges,
      totalPoints: _userProgress!.totalPoints + score,
      streak: _userProgress!.streak,
      lastStudyDate: DateTime.now(),
    );

    await _dbService.saveUserProgress(_userProgress!);
    notifyListeners();

    return isCorrect;
  }

  /// 完成挑战
  Future<void> completeChallenge(String challengeId, int score) async {
    if (_userProgress == null) return;

    // 记录挑战结果
    await _dbService.recordChallenge(
      challengeId: challengeId,
      completed: true,
      score: score,
    );

    // 更新用户进度
    final newCompletedChallenges = Set<String>.from(
      _userProgress!.completedChallenges,
    )..add(challengeId);

    _userProgress = UserProgress(
      userId: _userProgress!.userId,
      completedLessons: _userProgress!.completedLessons,
      exerciseScores: _userProgress!.exerciseScores,
      completedChallenges: newCompletedChallenges,
      totalPoints: _userProgress!.totalPoints + score,
      streak: _userProgress!.streak,
      lastStudyDate: DateTime.now(),
    );

    await _dbService.saveUserProgress(_userProgress!);
    notifyListeners();
  }

  /// 获取课程完成百分比
  double getLessonProgress() {
    if (_userProgress == null || _lessons.isEmpty) return 0.0;
    return (_userProgress!.completedLessons.length / _lessons.length) * 100;
  }

  /// 获取练习完成百分比
  double getExerciseProgress() {
    if (_userProgress == null || _exercises.isEmpty) return 0.0;
    return (_userProgress!.exerciseScores.length / _exercises.length) * 100;
  }

  /// 获取挑战完成百分比
  double getChallengeProgress() {
    if (_userProgress == null || _challenges.isEmpty) return 0.0;
    return (_userProgress!.completedChallenges.length / _challenges.length) *
        100;
  }

  /// 获取总体进度
  double getTotalProgress() {
    return (getLessonProgress() +
            getExerciseProgress() +
            getChallengeProgress()) /
        3;
  }

  /// 按分类获取课程
  List<Lesson> getLessonsByCategory(String category) {
    return _lessons.where((lesson) => lesson.category == category).toList();
  }

  /// 获取课程的练习题
  List<Exercise> getExercisesByLesson(String lessonId) {
    return _exercises
        .where((exercise) => exercise.lessonId == lessonId)
        .toList();
  }

  /// 检查课程是否已完成
  bool isLessonCompleted(String lessonId) {
    return _userProgress?.completedLessons.contains(lessonId) ?? false;
  }

  /// 检查挑战是否已完成
  bool isChallengeCompleted(String challengeId) {
    return _userProgress?.completedChallenges.contains(challengeId) ?? false;
  }
}
