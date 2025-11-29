import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/learning_provider.dart';
import '../models/exercise.dart';
import '../utils/app_theme.dart';

/// 练习题页面
class ExercisePage extends StatefulWidget {
  final String lessonId;

  const ExercisePage({super.key, required this.lessonId});

  @override
  State<ExercisePage> createState() => _ExercisePageState();
}

class _ExercisePageState extends State<ExercisePage> {
  final TextEditingController _answerController = TextEditingController();
  Exercise? _currentExercise;
  int _currentExerciseIndex = 0;
  bool _isSubmitted = false;
  bool? _isCorrect;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<LearningProvider>(context, listen: false);
      final exercises = provider.getExercisesByLesson(widget.lessonId);
      if (exercises.isNotEmpty) {
        _loadExercise(0);
      }
    });
  }

  void _loadExercise(int index) {
    final provider = Provider.of<LearningProvider>(context, listen: false);
    final exercises = provider.getExercisesByLesson(widget.lessonId);
    if (index < exercises.length) {
      setState(() {
        _currentExercise = exercises[index];
        _currentExerciseIndex = index;
        _isSubmitted = false;
        _isCorrect = null;
        _answerController.clear();
      });
      provider.selectExercise(exercises[index]);
    }
  }

  void _submitAnswer() async {
    if (_currentExercise == null || _answerController.text.trim().isEmpty) return;

    final provider = Provider.of<LearningProvider>(context, listen: false);
    final isCorrect = await provider.submitExercise(
      _currentExercise!.id,
      _answerController.text,
    );

    setState(() {
      _isSubmitted = true;
      _isCorrect = isCorrect;
    });

    // 显示结果
    _showResultDialog(isCorrect);
  }

  void _showResultDialog(bool isCorrect) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            isCorrect ? '回答正确！' : '回答错误',
            style: TextStyle(
              color: isCorrect ? AppTheme.secondaryColor : AppTheme.accentColor,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '正确答案：${_currentExercise!.answer}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '解析：${_currentExercise!.explanation}',
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 8),
              Text(
                '获得积分：${_currentExercise!.points}',
                style: TextStyle(
                  color: AppTheme.secondaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _nextExercise();
              },
              child: const Text('下一题'),
            ),
          ],
        );
      },
    );
  }

  void _nextExercise() {
    final provider = Provider.of<LearningProvider>(context, listen: false);
    final exercises = provider.getExercisesByLesson(widget.lessonId);

    if (_currentExerciseIndex < exercises.length - 1) {
      _loadExercise(_currentExerciseIndex + 1);
    } else {
      // 所有问题完成，返回课程页面
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('恭喜完成所有练习题！'),
          backgroundColor: AppTheme.secondaryColor,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LearningProvider>(
      builder: (context, provider, child) {
        final exercises = provider.getExercisesByLesson(widget.lessonId);

        if (exercises.isEmpty) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('练习题'),
              backgroundColor: AppTheme.primaryColor,
            ),
            body: const Center(
              child: Text(
                '暂无练习题',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            ),
          );
        }

        if (_currentExercise == null) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('练习题'),
              backgroundColor: AppTheme.primaryColor,
            ),
            body: const Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: Text('练习题 ${_currentExerciseIndex + 1}/${exercises.length}'),
            backgroundColor: AppTheme.primaryColor,
            actions: [
              IconButton(
                icon: const Icon(Icons.list, color: Colors.white),
                onPressed: () => _showExerciseList(context, exercises),
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 题目类型标签
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getExerciseTypeColor(_currentExercise!.type),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _getExerciseTypeLabel(_currentExercise!.type),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // 题目内容
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '题目',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _currentExercise!.question,
                          style: const TextStyle(fontSize: 16),
                        ),

                        // 选择题选项
                        if (_currentExercise!.type == 'choice' &&
                            _currentExercise!.options != null) ...[
                          const SizedBox(height: 16),
                          ..._currentExercise!.options!.map((option) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: RadioListTile<String>(
                                title: Text(option),
                                value: option,
                                groupValue: _isSubmitted ? null : _answerController.text,
                                onChanged: _isSubmitted ? null : (value) {
                                  setState(() {
                                    _answerController.text = value!;
                                  });
                                },
                              ),
                            );
                          }).toList(),
                        ],
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // 答案输入区域
                if (_currentExercise!.type != 'choice') ...[
                  TextField(
                    controller: _answerController,
                    decoration: InputDecoration(
                      labelText: '请输入答案',
                      border: const OutlineInputBorder(),
                      prefixIcon: const Icon(Icons.edit),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _answerController.clear();
                        },
                      ),
                    ),
                    maxLines: _currentExercise!.type == 'code' ? 5 : 1,
                    readOnly: _isSubmitted,
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 14,
                    ),
                  ),
                ],

                const Spacer(),

                // 提交按钮
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isSubmitted ? null : _submitAnswer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text(
                      '提交答案',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // 进度指示器
                Row(
                  children: [
                    Expanded(
                      child: LinearProgressIndicator(
                        value: (_currentExerciseIndex + 1) / exercises.length,
                        backgroundColor: Colors.grey[300],
                        valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${_currentExerciseIndex + 1}/${exercises.length}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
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

  void _showExerciseList(BuildContext context, List<Exercise> exercises) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('练习题列表'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: exercises.length,
              itemBuilder: (context, index) {
                final exercise = exercises[index];
                final isCompleted = Provider.of<LearningProvider>(context, listen: false)
                    .userProgress
                    ?.exerciseScores
                    .containsKey(exercise.id) ?? false;

                return ListTile(
                  title: Text('题目 ${index + 1}'),
                  subtitle: Text(
                    exercise.type == 'choice' ? '选择题' :
                    exercise.type == 'code' ? '编程题' : '填空题',
                  ),
                  trailing: Icon(
                    isCompleted ? Icons.check_circle : Icons.circle_outlined,
                    color: isCompleted ? AppTheme.secondaryColor : Colors.grey,
                  ),
                  onTap: () {
                    Navigator.of(context).pop();
                    _loadExercise(index);
                  },
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('关闭'),
            ),
          ],
        );
      },
    );
  }

  Color _getExerciseTypeColor(String type) {
    switch (type) {
      case 'choice':
        return AppTheme.primaryColor;
      case 'code':
        return AppTheme.accentColor;
      case 'fill':
        return AppTheme.warningGradient.colors.first;
      default:
        return Colors.grey;
    }
  }

  String _getExerciseTypeLabel(String type) {
    switch (type) {
      case 'choice':
        return '选择题';
      case 'code':
        return '编程题';
      case 'fill':
        return '填空题';
      default:
        return '未知类型';
    }
  }
}