import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/learning_provider.dart';
import '../models/lesson.dart';
import '../utils/app_theme.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

/// 课程详情页（简化版）
class LessonDetailPage extends StatelessWidget {
  const LessonDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LearningProvider>(
      builder: (context, provider, child) {
        final lesson = provider.currentLesson;

        if (lesson == null) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('课程详情'),
              backgroundColor: AppTheme.primaryColor,
            ),
            body: const Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        final isCompleted = provider.isLessonCompleted(lesson.id);

        return Scaffold(
          appBar: AppBar(
            title: Text(lesson.title),
            backgroundColor: AppTheme.primaryColor,
            actions: [
              IconButton(
                icon: const Icon(Icons.bookmark_border),
                onPressed: () {
                  // 收藏功能
                },
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 课程信息
                Row(
                  children: [
                    Icon(
                      Icons.category,
                      color: AppTheme.getDifficultyColor(lesson.difficulty),
                      size: 40,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            lesson.title,
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '分类: ${lesson.category}',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '课程描述',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        lesson.description,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // 底部按钮
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            '/exercise_page',
                            arguments: {'lessonId': lesson.id},
                          );
                        },
                        icon: const Icon(Icons.quiz),
                        label: const Text('开始练习'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.secondaryColor,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: isCompleted
                            ? null
                            : () async {
                                await provider.completeLesson(lesson.id);
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('恭喜完成本课程!获得10积分'),
                                      backgroundColor: AppTheme.secondaryColor,
                                    ),
                                  );
                                }
                              },
                        icon: Icon(isCompleted ? Icons.check : Icons.book),
                        label: Text(isCompleted ? '已完成' : '标记完成'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isCompleted ? Colors.grey : AppTheme.primaryColor,
                          foregroundColor: Colors.white,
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
}