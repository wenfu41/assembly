/// 用户学习进度模型
class UserProgress {
  final String userId;
  final Set<String> completedLessons; // 已完成的课程ID
  final Map<String, int> exerciseScores; // 练习题得分 <exerciseId, score>
  final Set<String> completedChallenges; // 已完成的挑战ID
  final int totalPoints; // 总积分
  final int streak; // 连续学习天数
  final DateTime lastStudyDate; // 最后学习日期

  UserProgress({
    required this.userId,
    required this.completedLessons,
    required this.exerciseScores,
    required this.completedChallenges,
    required this.totalPoints,
    required this.streak,
    required this.lastStudyDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'completedLessons': completedLessons.toList(),
      'exerciseScores': exerciseScores,
      'completedChallenges': completedChallenges.toList(),
      'totalPoints': totalPoints,
      'streak': streak,
      'lastStudyDate': lastStudyDate.toIso8601String(),
    };
  }

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    return UserProgress(
      userId: json['userId'],
      completedLessons: Set<String>.from(json['completedLessons']),
      exerciseScores: Map<String, int>.from(json['exerciseScores']),
      completedChallenges: Set<String>.from(json['completedChallenges']),
      totalPoints: json['totalPoints'],
      streak: json['streak'],
      lastStudyDate: DateTime.parse(json['lastStudyDate']),
    );
  }

  // 计算学习进度百分比
  double getProgressPercentage(int totalLessons) {
    if (totalLessons == 0) return 0.0;
    return (completedLessons.length / totalLessons) * 100;
  }

  // 更新连续学习天数
  UserProgress updateStreak() {
    final now = DateTime.now();
    final difference = now.difference(lastStudyDate).inDays;

    int newStreak = streak;
    if (difference == 1) {
      // 连续学习
      newStreak = streak + 1;
    } else if (difference > 1) {
      // 中断了
      newStreak = 1;
    }

    return UserProgress(
      userId: userId,
      completedLessons: completedLessons,
      exerciseScores: exerciseScores,
      completedChallenges: completedChallenges,
      totalPoints: totalPoints,
      streak: newStreak,
      lastStudyDate: now,
    );
  }
}
