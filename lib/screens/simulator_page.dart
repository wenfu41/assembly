import 'package:flutter/material.dart';
import '../services/assembly_simulator.dart';
import '../utils/app_theme.dart';

/// 汇编模拟器页面
class SimulatorPage extends StatefulWidget {
  const SimulatorPage({super.key});

  @override
  State<SimulatorPage> createState() => _SimulatorPageState();
}

class _SimulatorPageState extends State<SimulatorPage> {
  final TextEditingController _codeController = TextEditingController();
  final AssemblySimulator _simulator = AssemblySimulator();

  Map<String, dynamic>? _executionResult;
  bool _isExecuting = false;

  @override
  void initState() {
    super.initState();
    // 默认示例代码
    _codeController.text = '''MOV AX, 100
MOV BX, 50
ADD AX, BX
PRINT AX''';
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  void _executeCode() {
    setState(() {
      _isExecuting = true;
    });

    // 模拟执行延迟
    Future.delayed(const Duration(milliseconds: 500), () {
      final result = _simulator.execute(_codeController.text);
      setState(() {
        _executionResult = result;
        _isExecuting = false;
      });
    });
  }

  void _clearCode() {
    setState(() {
      _codeController.clear();
      _executionResult = null;
    });
  }

  void _loadExample(String example) {
    setState(() {
      _codeController.text = example;
      _executionResult = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('汇编模拟器'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.code),
            onSelected: _loadExample,
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'MOV AX, 10\nMOV BX, 20\nADD AX, BX\nPRINT AX',
                child: Text('示例1: 简单加法'),
              ),
              const PopupMenuItem(
                value:
                    'MOV AX, 100\nMOV BX, 200\nXOR AX, BX\nXOR BX, AX\nXOR AX, BX\nPRINT AX\nPRINT BX',
                child: Text('示例2: 交换数值'),
              ),
              const PopupMenuItem(
                value: 'MOV AX, 5\nMOV BX, 3\nMUL BX\nPRINT AX',
                child: Text('示例3: 乘法运算'),
              ),
              const PopupMenuItem(
                value: 'MOV AX, 1100B\nMOV BX, 1010B\nAND AX, BX\nPRINT AX',
                child: Text('示例4: 位运算'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // 代码编辑区
          Expanded(
            flex: 2,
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
                    child: Row(
                      children: [
                        const Icon(Icons.code, size: 20),
                        const SizedBox(width: 8),
                        const Text(
                          '代码编辑器',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          icon: const Icon(Icons.clear, size: 20),
                          onPressed: _clearCode,
                          tooltip: '清空代码',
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
                        hintText:
                            '在此输入汇编代码...\n\n支持的指令:\nMOV, ADD, SUB, INC, DEC, MUL, DIV\nAND, OR, XOR, CMP, PRINT',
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
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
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
          ),

          const SizedBox(height: 16),

          // 执行结果区
          Expanded(
            flex: 3,
            child: Container(
              margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF282A36)
                    : const Color(0xFFF6F8FA),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _executionResult != null
                      ? (_executionResult!['success']
                            ? AppTheme.secondaryColor
                            : AppTheme.accentColor)
                      : (isDark
                            ? const Color(0xFF44475A)
                            : const Color(0xFFE1E4E8)),
                  width: 2,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 结果标题栏
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _executionResult != null
                          ? (_executionResult!['success']
                                ? AppTheme.secondaryColor.withOpacity(0.1)
                                : AppTheme.accentColor.withOpacity(0.1))
                          : (isDark
                                ? const Color(0xFF1E1F29)
                                : const Color(0xFFE8EAF6)),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _executionResult != null
                              ? (_executionResult!['success']
                                    ? Icons.check_circle
                                    : Icons.error)
                              : Icons.terminal,
                          size: 20,
                          color: _executionResult != null
                              ? (_executionResult!['success']
                                    ? AppTheme.secondaryColor
                                    : AppTheme.accentColor)
                              : null,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _executionResult != null
                              ? (_executionResult!['success'] ? '执行成功' : '执行失败')
                              : '执行结果',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: _executionResult != null
                                ? (_executionResult!['success']
                                      ? AppTheme.secondaryColor
                                      : AppTheme.accentColor)
                                : null,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // 结果内容
                  Expanded(
                    child: _executionResult == null
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.play_circle_outline,
                                  size: 64,
                                  color: Colors.grey[400],
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  '点击"运行代码"查看结果',
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : SingleChildScrollView(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (_executionResult!['error'] != null) ...[
                                  // 错误信息
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: AppTheme.accentColor.withOpacity(
                                        0.1,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(
                                          Icons.error_outline,
                                          color: AppTheme.accentColor,
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Text(
                                            _executionResult!['error'],
                                            style: const TextStyle(
                                              color: AppTheme.accentColor,
                                              fontFamily: 'monospace',
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                ],
                                // 输出
                                if (_executionResult!['output'] != null &&
                                    (_executionResult!['output'] as List)
                                        .isNotEmpty) ...[
                                  const Text(
                                    '输出:',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: AppTheme.secondaryColor
                                          .withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children:
                                          (_executionResult!['output'] as List)
                                              .map(
                                                (output) => Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 2,
                                                      ),
                                                  child: Text(
                                                    output.toString(),
                                                    style: const TextStyle(
                                                      fontFamily: 'monospace',
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                ),
                                              )
                                              .toList(),
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                ],
                                // 寄存器状态
                                const Text(
                                  '寄存器状态:',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                _buildRegistersTable(
                                  _executionResult!['registers'],
                                ),
                                const SizedBox(height: 16),
                                // 标志位
                                const Text(
                                  '标志位:',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                _buildFlagsTable(_executionResult!['flags']),
                              ],
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRegistersTable(Map<String, dynamic> registers) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: registers.entries.map((entry) {
          return Container(
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  SizedBox(
                    width: 40,
                    child: Text(
                      entry.key,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      '${entry.value} (0x${(entry.value as int).toRadixString(16).padLeft(4, '0').toUpperCase()})',
                      style: const TextStyle(fontFamily: 'monospace'),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFlagsTable(Map<String, dynamic> flags) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Wrap(
        children: flags.entries.map((entry) {
          return Container(
            width: MediaQuery.of(context).size.width / 2 - 24,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.grey[300]!),
                right: BorderSide(color: Colors.grey[300]!),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Text(
                    entry.key,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontFamily: 'monospace',
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: (entry.value as bool)
                          ? AppTheme.secondaryColor
                          : Colors.grey[300],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      (entry.value as bool) ? '1' : '0',
                      style: TextStyle(
                        color: (entry.value as bool)
                            ? Colors.white
                            : Colors.black,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
