import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/learning_provider.dart';
import '../models/challenge.dart';
import '../utils/app_theme.dart';
import '../services/assembly_simulator.dart';

/// 挑战页面
class ChallengePage extends StatefulWidget {
  final Challenge challenge;

  const ChallengePage({super.key, required this.challenge});

  @override
  State<ChallengePage> createState() => _ChallengePageState();
}

class _ChallengePageState extends State<ChallengePage> {
  late TextEditingController _codeController;
  final AssemblySimulator _simulator = AssemblySimulator();
  Map<String, dynamic>? _executionResult;
  bool _isExecuting = false;
  bool _isCompleted = false;

  @override
  void initState() {
    super.initState();
    _codeController = TextEditingController(text: widget.challenge.code);
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('每日挑战'), elevation: 0),
      body: Column(
        children: [
          // 挑战信息
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: _getLevelGradient(widget.challenge.level),
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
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
                        color: Colors.white.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '难度 ${widget.challenge.level}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Spacer(),
                    const Icon(Icons.stars, color: Colors.white),
                    const SizedBox(width: 4),
                    Text(
                      '${widget.challenge.reward}分',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  widget.challenge.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.challenge.description,
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.flag, color: Colors.white, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '期望输出: ${widget.challenge.expectedOutput}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // 代码编辑区
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF282A36)
                    : const Color(0xFFF6F8FA),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isDark
                      ? const Color(0xFF44475A)
                      : const Color(0xFFE1E4E8),
                  width: 2,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 标题栏
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF1E1F29)
                          : const Color(0xFFE8EAF6),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.code, size: 20),
                        SizedBox(width: 8),
                        Text(
                          '代码编辑器',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // 代码输入框
                  Expanded(
                    child: TextField(
                      controller: _codeController,
                      maxLines: null,
                      expands: true,
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 14,
                        height: 1.5,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                      decoration: const InputDecoration(
                        hintText: '在此编写汇编代码...',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.all(16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 执行按钮
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      setState(() {
                        _codeController.text = widget.challenge.code;
                        _executionResult = null;
                        _isCompleted = false;
                      });
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('重置'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    onPressed: _isExecuting ? null : _executeCode,
                    icon: _isExecuting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          )
                        : const Icon(Icons.play_arrow),
                    label: Text(_isExecuting ? '执行中...' : '运行代码'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.secondaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 执行结果
          if (_executionResult != null)
            Container(
              margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _isCompleted
                    ? AppTheme.secondaryColor.withOpacity(0.1)
                    : AppTheme.accentColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _isCompleted
                      ? AppTheme.secondaryColor
                      : AppTheme.accentColor,
                  width: 2,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        _isCompleted ? Icons.check_circle : Icons.info,
                        color: _isCompleted
                            ? AppTheme.secondaryColor
                            : AppTheme.accentColor,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _isCompleted ? '挑战完成!' : '继续努力',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: _isCompleted
                              ? AppTheme.secondaryColor
                              : AppTheme.accentColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _isCompleted
                        ? '恭喜你完成了这个挑战!获得 ${widget.challenge.reward} 积分'
                        : '输出结果与期望不符,请检查代码',
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  /// 执行代码
  void _executeCode() async {
    setState(() {
      _isExecuting = true;
    });

    await Future.delayed(const Duration(milliseconds: 500));

    final result = _simulator.execute(_codeController.text);
    final isSuccess = result['success'] == true;

    // 简单验证:检查是否有输出或错误
    final isCompleted = isSuccess && result['error'] == null;

    if (isCompleted && mounted) {
      final provider = Provider.of<LearningProvider>(context, listen: false);
      await provider.completeChallenge(
        widget.challenge.id,
        widget.challenge.reward,
      );
    }

    setState(() {
      _executionResult = result;
      _isCompleted = isCompleted;
      _isExecuting = false;
    });
  }

  /// 获取难度等级对应的渐变色
  List<Color> _getLevelGradient(int level) {
    switch (level) {
      case 1:
        return [Colors.green, Colors.lightGreen];
      case 2:
        return [Colors.blue, Colors.lightBlue];
      case 3:
        return [Colors.orange, Colors.deepOrange];
      case 4:
        return [Colors.red, Colors.redAccent];
      default:
        return [AppTheme.primaryColor, AppTheme.secondaryColor];
    }
  }
}
