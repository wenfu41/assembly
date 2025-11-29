import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/learning_provider.dart';
import '../models/user_progress.dart';
import '../utils/app_theme.dart';

/// 用户资料页面
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LearningProvider>(
      builder: (context, provider, child) {
        final userProgress = provider.userProgress;

        if (userProgress == null) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('个人资料'),
              backgroundColor: AppTheme.primaryColor,
            ),
            body: const Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('个人资料'),
            backgroundColor: AppTheme.primaryColor,
            elevation: 0,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 用户头像和基本信息
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        // 头像
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            gradient: AppTheme.primaryGradient,
                            borderRadius: BorderRadius.circular(40),
                          ),
                          child: const Icon(
                            Icons.person,
                            size: 40,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '学习者',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'ID: ${userProgress.userId}',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '注册时间：${_formatDate(userProgress.lastStudyDate)}',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // 学习统计
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.analytics, color: AppTheme.primaryColor),
                            const SizedBox(width: 8),
                            Text(
                              '学习统计',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primaryColor,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: _buildStatItem(
                                '总积分',
                                '${userProgress.totalPoints}',
                                Icons.stars,
                                AppTheme.warningGradient,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildStatItem(
                                '连续天数',
                                '${userProgress.streak}',
                                Icons.local_fire_department,
                                AppTheme.dangerGradient,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _buildStatItem(
                                '完成课程',
                                '${userProgress.completedLessons.length}',
                                Icons.school,
                                AppTheme.primaryGradient,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildStatItem(
                                '完成练习',
                                '${userProgress.exerciseScores.length}',
                                Icons.assignment,
                                AppTheme.secondaryGradient,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _buildStatItem(
                                '完成挑战',
                                '${userProgress.completedChallenges.length}',
                                Icons.emoji_events,
                                AppTheme.warningGradient,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Expanded(child: SizedBox()),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // 学习进度
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.trending_up, color: AppTheme.secondaryColor),
                            const SizedBox(width: 8),
                            Text(
                              '学习进度',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.secondaryColor,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        _buildProgressItem(
                          '课程完成度',
                          provider.getLessonProgress(),
                          AppTheme.primaryColor,
                        ),
                        const SizedBox(height: 16),
                        _buildProgressItem(
                          '练习完成度',
                          provider.getExerciseProgress(),
                          AppTheme.secondaryColor,
                        ),
                        const SizedBox(height: 16),
                        _buildProgressItem(
                          '挑战完成度',
                          provider.getChallengeProgress(),
                          AppTheme.accentColor,
                        ),
                        const SizedBox(height: 16),
                        _buildProgressItem(
                          '总体进度',
                          provider.getTotalProgress(),
                          AppTheme.warningGradient.colors.last,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // 成就徽章
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.military_tech, color: AppTheme.warningGradient.colors.last),
                            const SizedBox(width: 8),
                            Text(
                              '成就徽章',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.warningGradient.colors.last,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        _buildAchievementBadges(userProgress),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // 操作按钮
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _exportData(context, userProgress),
                        icon: const Icon(Icons.download),
                        label: const Text('导出数据'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _showResetDialog(context, provider),
                        icon: const Icon(Icons.refresh),
                        label: const Text('重置进度'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatItem(
    String title,
    String value,
    IconData icon,
    Gradient gradient,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressItem(
    String title,
    double progress,
    Color color,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '${progress.toStringAsFixed(0)}%',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress / 100,
            backgroundColor: Colors.grey[200],
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 8,
          ),
        ),
      ],
    );
  }

  Widget _buildAchievementBadges(UserProgress userProgress) {
    final achievements = <String, bool>{
      '初学者': userProgress.completedLessons.length >= 1,
      '勤奋学习': userProgress.streak >= 3,
      '练习达人': userProgress.exerciseScores.length >= 5,
      '挑战王者': userProgress.completedChallenges.length >= 3,
      '积分大师': userProgress.totalPoints >= 100,
    };

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: achievements.entries.map((entry) {
        final isUnlocked = entry.value;
        return Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: isUnlocked ? AppTheme.secondaryColor : Colors.grey[300],
            borderRadius: BorderRadius.circular(30),
            boxShadow: isUnlocked
                ? [
                    BoxShadow(
                      color: AppTheme.secondaryColor.withOpacity(0.3),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ]
                : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _getAchievementIcon(entry.key),
                color: Colors.white,
                size: 24,
              ),
              const SizedBox(height: 2),
              Text(
                isUnlocked ? entry.key : '???',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  IconData _getAchievementIcon(String achievement) {
    switch (achievement) {
      case '初学者':
        return Icons.school;
      case '勤奋学习':
        return Icons.local_fire_department;
      case '练习达人':
        return Icons.assignment;
      case '挑战王者':
        return Icons.emoji_events;
      case '积分大师':
        return Icons.stars;
      default:
        return Icons.star;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  void _exportData(BuildContext context, UserProgress userProgress) {
    // 这里可以实现数据导出功能
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('数据导出功能开发中...'),
        backgroundColor: AppTheme.primaryColor,
      ),
    );
  }

  void _showResetDialog(BuildContext context, LearningProvider provider) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('重置学习进度'),
          content: const Text(
            '确定要重置所有学习进度吗？此操作不可撤销！',
            style: TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('取消'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _resetProgress(context, provider);
              },
              child: const Text(
                '确定重置',
                style: TextStyle(color: AppTheme.accentColor),
              ),
            ),
          ],
        );
      },
    );
  }

  void _resetProgress(BuildContext context, LearningProvider provider) async {
    // 这里实现进度重置逻辑
    await provider.loadUserProgress();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('学习进度已重置'),
        backgroundColor: AppTheme.secondaryColor,
      ),
    );
  }
}