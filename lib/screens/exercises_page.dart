import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/learning_provider.dart';
import '../models/exercise.dart';
import '../utils/app_theme.dart';

class ExercisesPage extends StatefulWidget {
  final String? lessonId;
  final String? title;

  const ExercisesPage({super.key, this.lessonId, this.title});

  @override
  State<ExercisesPage> createState() => _ExercisesPageState();
}

class _ExercisesPageState extends State<ExercisesPage> {
  int _currentIndex = 0;
  String? _selectedAnswer;
  String _fillAnswer = '';
  bool? _isCorrect;
  bool _showExplanation = false;
  List<Exercise>? _randomExercises;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title ?? '练习题'),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Consumer<LearningProvider>(
        builder: (context, provider, child) {
          List<Exercise> exercises;

          if (widget.lessonId != null) {
            exercises = provider.getExercisesByLesson(widget.lessonId!);
          } else {
            if (_randomExercises == null) {
              final allExercises = List<Exercise>.from(provider.exercises);
              allExercises.shuffle();
              _randomExercises = allExercises.take(5).toList();
            }
            exercises = _randomExercises!;
          }

          if (exercises.isEmpty) {
            return _buildEmptyState();
          }

          final exercise = exercises[_currentIndex];

          return Column(
            children: [
              _buildProgressIndicator(exercises.length),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildQuestionCard(exercise, isDark),
                      const SizedBox(height: 24),
                      if (exercise.type == 'choice')
                        _buildChoiceOptions(exercise, isDark)
                      else
                        _buildFillInput(isDark),
                      const SizedBox(height: 32),
                      if (!_showExplanation)
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed:
                                _selectedAnswer != null ||
                                    _fillAnswer.isNotEmpty
                                ? () => _submitAnswer(exercise, provider)
                                : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.primaryColor,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 4,
                            ),
                            child: const Text(
                              '提交答案',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      if (_showExplanation) ...[
                        _buildResultCard(exercise, isDark),
                        const SizedBox(height: 24),
                        _buildNavigationButtons(exercises.length),
                      ],
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildProgressIndicator(int total) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Question ${_currentIndex + 1}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text('of $total', style: const TextStyle(color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: (_currentIndex + 1) / total,
              backgroundColor: Colors.grey.withValues(alpha: 0.2),
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppTheme.primaryColor,
              ),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionCard(Exercise exercise, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(24),
        boxShadow: AppTheme.cardShadow,
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.grey.withValues(alpha: 0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.secondaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  exercise.type == 'choice' ? '选择题' : '填空题',
                  style: const TextStyle(
                    color: AppTheme.secondaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.stars_rounded,
                      size: 16,
                      color: Colors.orange,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${exercise.points} Pts',
                      style: const TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            exercise.question,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChoiceOptions(Exercise exercise, bool isDark) {
    return Column(
      children: exercise.options!.map((option) {
        final isSelected = _selectedAnswer == option;
        Color? backgroundColor;
        Color? borderColor;
        Color? textColor;

        if (_showExplanation) {
          if (option == exercise.answer) {
            backgroundColor = AppTheme.secondaryColor.withValues(alpha: 0.1);
            borderColor = AppTheme.secondaryColor;
            textColor = AppTheme.secondaryColor;
          } else if (isSelected && option != exercise.answer) {
            backgroundColor = AppTheme.accentColor.withValues(alpha: 0.1);
            borderColor = AppTheme.accentColor;
            textColor = AppTheme.accentColor;
          }
        } else if (isSelected) {
          backgroundColor = AppTheme.primaryColor.withValues(alpha: 0.1);
          borderColor = AppTheme.primaryColor;
          textColor = AppTheme.primaryColor;
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            onTap: _showExplanation
                ? null
                : () {
                    setState(() {
                      _selectedAnswer = option;
                    });
                  },
            borderRadius: BorderRadius.circular(16),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color:
                    backgroundColor ??
                    (isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : Colors.white),
                border: Border.all(
                  color:
                      borderColor ??
                      (isDark
                          ? Colors.white10
                          : Colors.grey.withValues(alpha: 0.2)),
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      option,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: textColor,
                      ),
                    ),
                  ),
                  if (_showExplanation && option == exercise.answer)
                    const Icon(
                      Icons.check_circle_rounded,
                      color: AppTheme.secondaryColor,
                    ),
                  if (_showExplanation &&
                      isSelected &&
                      option != exercise.answer)
                    const Icon(
                      Icons.cancel_rounded,
                      color: AppTheme.accentColor,
                    ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildFillInput(bool isDark) {
    return TextField(
      enabled: !_showExplanation,
      onChanged: (value) {
        setState(() {
          _fillAnswer = value;
        });
      },
      decoration: InputDecoration(
        hintText: '请输入答案...',
        filled: true,
        fillColor: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : Colors.grey[100],
        prefixIcon: const Icon(Icons.edit_rounded),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.all(20),
      ),
      style: const TextStyle(fontSize: 16),
    );
  }

  void _submitAnswer(Exercise exercise, LearningProvider provider) async {
    final userAnswer = exercise.type == 'choice'
        ? _selectedAnswer!
        : _fillAnswer;
    final isCorrect = await provider.submitExercise(exercise.id, userAnswer);
    setState(() {
      _isCorrect = isCorrect;
      _showExplanation = true;
    });
  }

  Widget _buildResultCard(Exercise exercise, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _isCorrect!
            ? AppTheme.secondaryColor.withValues(alpha: 0.1)
            : AppTheme.accentColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: _isCorrect!
              ? AppTheme.secondaryColor.withValues(alpha: 0.3)
              : AppTheme.accentColor.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                _isCorrect! ? Icons.check_circle_rounded : Icons.cancel_rounded,
                color: _isCorrect!
                    ? AppTheme.secondaryColor
                    : AppTheme.accentColor,
                size: 28,
              ),
              const SizedBox(width: 12),
              Text(
                _isCorrect! ? '回答正确!' : '回答错误',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: _isCorrect!
                      ? AppTheme.secondaryColor
                      : AppTheme.accentColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            '正确答案',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            exercise.answer,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          const Text(
            '解析',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            exercise.explanation,
            style: const TextStyle(fontSize: 15, height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons(int total) {
    return Row(
      children: [
        if (_currentIndex > 0)
          Expanded(
            child: OutlinedButton(
              onPressed: () {
                setState(() {
                  _currentIndex--;
                  _resetState();
                });
              },
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text('上一题'),
            ),
          ),
        if (_currentIndex > 0 && _currentIndex < total - 1)
          const SizedBox(width: 16),
        if (_currentIndex < total - 1)
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _currentIndex++;
                  _resetState();
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text('下一题'),
            ),
          ),
        if (_currentIndex == total - 1)
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.secondaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text('完成练习'),
            ),
          ),
      ],
    );
  }

  void _resetState() {
    _selectedAnswer = null;
    _fillAnswer = '';
    _isCorrect = null;
    _showExplanation = false;
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.quiz_rounded, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            '暂无练习题',
            style: TextStyle(fontSize: 18, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }
}
