import 'package:flutter/material.dart';
import '../services/assembly_simulator.dart';
import '../utils/app_theme.dart';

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
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.code_rounded),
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
                color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: AppTheme.cardShadow,
                border: Border.all(
                  color: isDark
                      ? Colors.white10
                      : Colors.grey.withValues(alpha: 0.1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 标题栏
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.05)
                          : Colors.grey.withValues(alpha: 0.05),
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.terminal_rounded,
                          size: 18,
                          color: AppTheme.primaryColor,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Code Editor',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            fontFamily: 'monospace',
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            size: 20,
                          ),
                          onPressed: _clearCode,
                          tooltip: '清空代码',
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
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
                        fontSize: 15,
                        height: 1.6,
                        color: isDark
                            ? const Color(0xFFE0E0E0)
                            : const Color(0xFF333333),
                      ),
                      decoration: InputDecoration(
                        hintText:
                            '; 在此输入汇编代码...\n; 支持的指令:\n; MOV, ADD, SUB, INC, DEC, MUL, DIV\n; AND, OR, XOR, CMP, PRINT',
                        hintStyle: TextStyle(
                          color: isDark ? Colors.grey[700] : Colors.grey[400],
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.all(16),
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
              height: 56,
              child: ElevatedButton.icon(
                onPressed: _isExecuting ? null : _executeCode,
                icon: _isExecuting
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                    : const Icon(Icons.play_arrow_rounded, size: 28),
                label: Text(
                  _isExecuting ? 'EXECUTING...' : 'RUN CODE',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: Colors.white,
                  elevation: 4,
                  shadowColor: AppTheme.primaryColor.withValues(alpha: 0.4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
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
                color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: AppTheme.cardShadow,
                border: Border.all(
                  color: _executionResult != null
                      ? (_executionResult!['success']
                            ? AppTheme.secondaryColor.withValues(alpha: 0.5)
                            : AppTheme.accentColor.withValues(alpha: 0.5))
                      : (isDark
                            ? Colors.white10
                            : Colors.grey.withValues(alpha: 0.1)),
                  width: 1.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 结果标题栏
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: _executionResult != null
                          ? (_executionResult!['success']
                                ? AppTheme.secondaryColor.withValues(alpha: 0.1)
                                : AppTheme.accentColor.withValues(alpha: 0.1))
                          : (isDark
                                ? Colors.white.withValues(alpha: 0.05)
                                : Colors.grey.withValues(alpha: 0.05)),
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _executionResult != null
                              ? (_executionResult!['success']
                                    ? Icons.check_circle_rounded
                                    : Icons.error_rounded)
                              : Icons.terminal_rounded,
                          size: 20,
                          color: _executionResult != null
                              ? (_executionResult!['success']
                                    ? AppTheme.secondaryColor
                                    : AppTheme.accentColor)
                              : Colors.grey,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _executionResult != null
                              ? (_executionResult!['success']
                                    ? 'Execution Success'
                                    : 'Execution Failed')
                              : 'Output Console',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: _executionResult != null
                                ? (_executionResult!['success']
                                      ? AppTheme.secondaryColor
                                      : AppTheme.accentColor)
                                : Colors.grey,
                          ),
                        ),
                        const Spacer(),
                        if (_executionResult != null)
                          IconButton(
                            icon: const Icon(Icons.close_rounded, size: 20),
                            onPressed: () {
                              setState(() {
                                _executionResult = null;
                              });
                            },
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            color: Colors.grey,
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
                                  Icons.code_rounded,
                                  size: 64,
                                  color: isDark
                                      ? Colors.white10
                                      : Colors.grey[200],
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Ready to execute',
                                  style: TextStyle(
                                    color: Colors.grey[400],
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : SingleChildScrollView(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (_executionResult!['error'] != null) ...[
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: AppTheme.accentColor.withValues(
                                        alpha: 0.1,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: AppTheme.accentColor.withValues(
                                          alpha: 0.2,
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(
                                          Icons.error_outline_rounded,
                                          color: AppTheme.accentColor,
                                          size: 20,
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Text(
                                            _executionResult!['error'],
                                            style: const TextStyle(
                                              color: AppTheme.accentColor,
                                              fontFamily: 'monospace',
                                              fontSize: 13,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                ],

                                if (_executionResult!['output'] != null &&
                                    (_executionResult!['output'] as List)
                                        .isNotEmpty) ...[
                                  const Text(
                                    'Standard Output',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? Colors.black26
                                          : Colors.grey[100],
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children:
                                          (_executionResult!['output'] as List)
                                              .map(
                                                (output) => Text(
                                                  output.toString(),
                                                  style: TextStyle(
                                                    fontFamily: 'monospace',
                                                    fontSize: 14,
                                                    color: isDark
                                                        ? Colors.greenAccent
                                                        : Colors.green[700],
                                                  ),
                                                ),
                                              )
                                              .toList(),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                ],

                                const Text(
                                  'Registers',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                _buildRegistersTable(
                                  _executionResult!['registers'] != null
                                      ? Map<String, dynamic>.from(
                                          _executionResult!['registers'],
                                        )
                                      : null,
                                  isDark,
                                ),
                                const SizedBox(height: 20),

                                const Text(
                                  'Flags',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                _buildFlagsTable(
                                  _executionResult!['flags'] != null
                                      ? Map<String, dynamic>.from(
                                          _executionResult!['flags'],
                                        )
                                      : null,
                                  isDark,
                                ),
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

  Widget _buildRegistersTable(Map<String, dynamic>? registers, bool isDark) {
    if (registers == null || registers.isEmpty) {
      return const Text('No data', style: TextStyle(color: Colors.grey));
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: registers.entries.map((entry) {
        final value = entry.value ?? 0;
        final intValue = value is int ? value : 0;

        return Container(
          width: 100,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isDark
                  ? Colors.white10
                  : Colors.grey.withValues(alpha: 0.2),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                entry.key,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                intValue.toString(),
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                '0x${intValue.toRadixString(16).padLeft(4, '0').toUpperCase()}',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 10,
                  color: AppTheme.primaryColor.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildFlagsTable(Map<String, dynamic>? flags, bool isDark) {
    if (flags == null || flags.isEmpty) {
      return const Text('No data', style: TextStyle(color: Colors.grey));
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: flags.entries.map((entry) {
        final value = entry.value;
        final boolValue = value is bool ? value : false;

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: boolValue
                ? AppTheme.secondaryColor.withValues(alpha: 0.1)
                : (isDark
                      ? Colors.white.withValues(alpha: 0.05)
                      : Colors.grey[100]),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: boolValue
                  ? AppTheme.secondaryColor.withValues(alpha: 0.3)
                  : Colors.transparent,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                entry.key,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: boolValue ? AppTheme.secondaryColor : Colors.grey,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                boolValue ? '1' : '0',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontWeight: FontWeight.bold,
                  color: boolValue ? AppTheme.secondaryColor : Colors.grey,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
