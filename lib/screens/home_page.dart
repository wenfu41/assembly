import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/learning_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/stat_card.dart';
import '../widgets/lesson_card.dart';
import '../widgets/challenge_banner.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

/// 首页
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<LearningProvider>(
          builder: (context, provider, child) {
            return CustomScrollView(
              slivers: [
                // 顶部标题栏
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '汇编语言学习',
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '从零开始,掌握底层编程',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: AppTheme.textSecondary),
                        ),
                      ],
                    ),
                  ),
                ),

                // 学习统计卡片
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: StatCard(
                            title: '学习天数',
                            value: '${provider.userProgress?.streak ?? 0}',
                            icon: Icons.local_fire_department,
                            gradient: AppTheme.dangerGradient,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: StatCard(
                            title: '总积分',
                            value: '${provider.userProgress?.totalPoints ?? 0}',
                            icon: Icons.stars,
                            gradient: AppTheme.warningGradient,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 20)),

                // 学习进度
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '学习进度',
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 20),
                            _buildProgressItem(
                              context,
                              '课程完成',
                              provider.getLessonProgress(),
                              AppTheme.primaryColor,
                            ),
                            const SizedBox(height: 12),
                            _buildProgressItem(
                              context,
                              '练习完成',
                              provider.getExerciseProgress(),
                              AppTheme.secondaryColor,
                            ),
                            const SizedBox(height: 12),
                            _buildProgressItem(
                              context,
                              '挑战完成',
                              provider.getChallengeProgress(),
                              AppTheme.accentColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 20)),

                // 今日挑战
                if (provider.todayChallenge != null)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: ChallengeBanner(
                        challenge: provider.todayChallenge!,
                      ),
                    ),
                  ),

                const SliverToBoxAdapter(child: SizedBox(height: 20)),

                // 课程分类标题
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '推荐课程',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/lesson_detail');
                          },
                          child: const Text('查看全部'),
                        ),
                      ],
                    ),
                  ),
                ),

                // 课程列表
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final lessons = provider.lessons.take(5).toList();
                        if (index >= lessons.length) return null;

                        final lesson = lessons[index];
                        return AnimationConfiguration.staggeredList(
                          position: index,
                          duration: const Duration(milliseconds: 375),
                          child: SlideAnimation(
                            verticalOffset: 50.0,
                            child: FadeInAnimation(
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: LessonCard(
                                  lesson: lesson,
                                  isCompleted: provider.isLessonCompleted(
                                    lesson.id,
                                  ),
                                  onTap: () {
                                    provider.selectLesson(lesson);
                                    Navigator.pushNamed(
                                      context,
                                      '/lesson_detail',
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      childCount: provider.lessons.length > 5
                          ? 5
                          : provider.lessons.length,
                    ),
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 20)),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(context),
    );
  }

  Widget _buildProgressItem(
    BuildContext context,
    String label,
    double progress,
    Color color,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: Theme.of(context).textTheme.bodyMedium),
            Text(
              '${progress.toStringAsFixed(0)}%',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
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

  Widget _buildBottomNavigationBar(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppTheme.primaryColor,
      unselectedItemColor: Colors.grey,
      backgroundColor: Colors.white,
      elevation: 8,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: '首页',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.school),
          label: '课程',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.quiz),
          label: '练习',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.emoji_events),
          label: '挑战',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: '我的',
        ),
      ],
      onTap: (index) {
        switch (index) {
          case 0: // 首页 - 当前页面
            break;
          case 1: // 课程
            Navigator.pushNamed(context, '/lesson_detail');
            break;
          case 2: // 练习
            // 获取第一个课程的ID用于练习页面
            final provider = Provider.of<LearningProvider>(context, listen: false);
            final lessons = provider.lessons;
            if (lessons.isNotEmpty) {
              Navigator.pushNamed(
                context,
                '/exercise_page',
                arguments: {'lessonId': lessons.first.id},
              );
            }
            break;
          case 3: // 挑战
            Navigator.pushNamed(context, '/challenge_page');
            break;
          case 4: // 我的
            Navigator.pushNamed(context, '/profile_page');
            break;
        }
      },
    );
  }
}
