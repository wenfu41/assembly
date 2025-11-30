import 'package:flutter/material.dart';
import 'package:flutter_highlight/flutter_highlight.dart';
import 'package:flutter_highlight/themes/monokai-sublime.dart';
import 'package:flutter_highlight/themes/github.dart';

/// 代码高亮工具类
class CodeHighlighter {
  /// 汇编语言高亮配置
  static Map<String, TextStyle> assemblyTheme(bool isDark) {
    final baseTheme = isDark ? monokaiSublimeTheme : githubTheme;

    return {
      ...baseTheme,
      'comment': TextStyle(
        color: isDark ? Colors.grey[500] : Colors.grey[600],
        fontStyle: FontStyle.italic,
      ),
      'keyword': TextStyle(
        color: isDark ? const Color(0xFFFF79C6) : const Color(0xFF0000FF),
        fontWeight: FontWeight.bold,
      ),
      'register': TextStyle(
        color: isDark ? const Color(0xFF8BE9FD) : const Color(0xFF008080),
        fontWeight: FontWeight.w600,
      ),
      'number': TextStyle(
        color: isDark ? const Color(0xFFBD93F9) : const Color(0xFF098658),
      ),
      'string': TextStyle(
        color: isDark ? const Color(0xFFF1FA8C) : const Color(0xFFa31515),
      ),
    };
  }

  /// 高亮汇编代码
  static Widget highlightAssembly(String code, {bool isDark = false}) {
    return HighlightView(
      code,
      language: 'x86asm',
      theme: assemblyTheme(isDark),
      padding: const EdgeInsets.all(16),
      textStyle: const TextStyle(
        fontFamily: 'monospace',
        fontSize: 14,
        height: 1.5,
      ),
    );
  }

  /// 创建代码编辑器
  static Widget codeEditor({
    required TextEditingController controller,
    required bool isDark,
    String? hint,
    int maxLines = 10,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF282A36) : const Color(0xFFF6F8FA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? const Color(0xFF44475A) : const Color(0xFFE1E4E8),
        ),
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        style: TextStyle(
          fontFamily: 'monospace',
          fontSize: 14,
          height: 1.5,
          color: isDark ? Colors.white : Colors.black87,
        ),
        decoration: InputDecoration(
          hintText: hint ?? '在此输入汇编代码...',
          hintStyle: TextStyle(
            color: isDark ? Colors.grey[600] : Colors.grey[400],
            fontFamily: 'monospace',
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(16),
        ),
      ),
    );
  }

  /// 语法关键字列表
  static const List<String> keywords = [
    'MOV',
    'ADD',
    'SUB',
    'MUL',
    'DIV',
    'INC',
    'DEC',
    'AND',
    'OR',
    'XOR',
    'NOT',
    'SHL',
    'SHR',
    'CMP',
    'JMP',
    'JE',
    'JNE',
    'JG',
    'JL',
    'JGE',
    'JLE',
    'PUSH',
    'POP',
    'CALL',
    'RET',
    'LOOP',
    'INT',
    'NOP',
  ];

  /// 寄存器列表
  static const List<String> registers = [
    'AX',
    'BX',
    'CX',
    'DX',
    'AH',
    'AL',
    'BH',
    'BL',
    'CH',
    'CL',
    'DH',
    'DL',
    'SI',
    'DI',
    'BP',
    'SP',
    'CS',
    'DS',
    'SS',
    'ES',
    'IP',
    'FLAGS',
  ];

  /// 检查是否是关键字
  static bool isKeyword(String word) {
    return keywords.contains(word.toUpperCase());
  }

  /// 检查是否是寄存器
  static bool isRegister(String word) {
    return registers.contains(word.toUpperCase());
  }

  /// 获取语法提示
  static List<String> getSuggestions(String input) {
    final upperInput = input.toUpperCase();
    final suggestions = <String>[];

    // 添加匹配的关键字
    for (var keyword in keywords) {
      if (keyword.startsWith(upperInput)) {
        suggestions.add(keyword);
      }
    }

    // 添加匹配的寄存器
    for (var register in registers) {
      if (register.startsWith(upperInput)) {
        suggestions.add(register);
      }
    }

    return suggestions;
  }
}
