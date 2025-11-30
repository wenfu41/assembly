/// 简单的 8086 汇编语言模拟器
/// 支持基本的寄存器操作和简单指令
class AssemblySimulator {
  // 通用寄存器 (16位)
  Map<String, int> registers = {
    'AX': 0,
    'BX': 0,
    'CX': 0,
    'DX': 0,
    'SI': 0,
    'DI': 0,
    'BP': 0,
    'SP': 0,
  };

  // 段寄存器
  Map<String, int> segmentRegisters = {'CS': 0, 'DS': 0, 'SS': 0, 'ES': 0};

  // 标志寄存器
  Map<String, bool> flags = {
    'ZF': false, // 零标志
    'SF': false, // 符号标志
    'CF': false, // 进位标志
    'OF': false, // 溢出标志
  };

  // 内存 (简化版,只有256字节)
  List<int> memory = List.filled(256, 0);

  // 输出缓冲区
  List<String> output = [];

  /// 重置模拟器
  void reset() {
    registers.updateAll((key, value) => 0);
    segmentRegisters.updateAll((key, value) => 0);
    flags.updateAll((key, value) => false);
    memory = List.filled(256, 0);
    output.clear();
  }

  /// 执行汇编代码
  /// 返回执行结果和输出
  Map<String, dynamic> execute(String code) {
    try {
      reset();

      // 分割代码行
      List<String> lines = code
          .split('\n')
          .map((line) => line.trim())
          .where((line) => line.isNotEmpty && !line.startsWith(';'))
          .toList();

      // 逐行执行
      for (var line in lines) {
        _executeLine(line);
      }

      return {
        'success': true,
        'registers': Map.from(registers),
        'flags': Map.from(flags),
        'output': List.from(output),
        'error': null,
      };
    } catch (e) {
      return {
        'success': false,
        'registers': Map.from(registers),
        'flags': Map.from(flags),
        'output': List.from(output),
        'error': e.toString(),
      };
    }
  }

  /// 执行单行指令
  void _executeLine(String line) {
    // 移除注释
    if (line.contains(';')) {
      line = line.substring(0, line.indexOf(';')).trim();
    }

    if (line.isEmpty) return;

    // 解析指令和操作数
    List<String> parts = line.split(RegExp(r'[\s,]+'));
    String instruction = parts[0].toUpperCase();

    switch (instruction) {
      case 'MOV':
        _executeMov(parts);
        break;
      case 'ADD':
        _executeAdd(parts);
        break;
      case 'SUB':
        _executeSub(parts);
        break;
      case 'INC':
        _executeInc(parts);
        break;
      case 'DEC':
        _executeDec(parts);
        break;
      case 'MUL':
        _executeMul(parts);
        break;
      case 'DIV':
        _executeDiv(parts);
        break;
      case 'AND':
        _executeAnd(parts);
        break;
      case 'OR':
        _executeOr(parts);
        break;
      case 'XOR':
        _executeXor(parts);
        break;
      case 'CMP':
        _executeCmp(parts);
        break;
      case 'PRINT':
        _executePrint(parts);
        break;
      default:
        throw Exception('未知指令: $instruction');
    }
  }

  /// MOV 指令 - 数据传送
  void _executeMov(List<String> parts) {
    if (parts.length < 3) throw Exception('MOV 指令参数不足');

    String dest = parts[1].toUpperCase();
    String src = parts[2].toUpperCase();

    int value = _getValue(src);
    _setValue(dest, value);
  }

  /// ADD 指令 - 加法
  void _executeAdd(List<String> parts) {
    if (parts.length < 3) throw Exception('ADD 指令参数不足');

    String dest = parts[1].toUpperCase();
    String src = parts[2].toUpperCase();

    int destValue = _getValue(dest);
    int srcValue = _getValue(src);
    int result = (destValue + srcValue) & 0xFFFF; // 16位限制

    _setValue(dest, result);
    _updateFlags(result);
  }

  /// SUB 指令 - 减法
  void _executeSub(List<String> parts) {
    if (parts.length < 3) throw Exception('SUB 指令参数不足');

    String dest = parts[1].toUpperCase();
    String src = parts[2].toUpperCase();

    int destValue = _getValue(dest);
    int srcValue = _getValue(src);
    int result = (destValue - srcValue) & 0xFFFF;

    _setValue(dest, result);
    _updateFlags(result);
  }

  /// INC 指令 - 自增
  void _executeInc(List<String> parts) {
    if (parts.length < 2) throw Exception('INC 指令参数不足');

    String reg = parts[1].toUpperCase();
    int value = _getValue(reg);
    int result = (value + 1) & 0xFFFF;

    _setValue(reg, result);
    _updateFlags(result);
  }

  /// DEC 指令 - 自减
  void _executeDec(List<String> parts) {
    if (parts.length < 2) throw Exception('DEC 指令参数不足');

    String reg = parts[1].toUpperCase();
    int value = _getValue(reg);
    int result = (value - 1) & 0xFFFF;

    _setValue(reg, result);
    _updateFlags(result);
  }

  /// MUL 指令 - 乘法
  void _executeMul(List<String> parts) {
    if (parts.length < 2) throw Exception('MUL 指令参数不足');

    String src = parts[1].toUpperCase();
    int ax = registers['AX']!;
    int srcValue = _getValue(src);
    int result = ax * srcValue;

    // 结果存储在 DX:AX
    registers['AX'] = result & 0xFFFF;
    registers['DX'] = (result >> 16) & 0xFFFF;
  }

  /// DIV 指令 - 除法
  void _executeDiv(List<String> parts) {
    if (parts.length < 2) throw Exception('DIV 指令参数不足');

    String src = parts[1].toUpperCase();
    int dividend = (registers['DX']! << 16) | registers['AX']!;
    int divisor = _getValue(src);

    if (divisor == 0) throw Exception('除数不能为0');

    int quotient = dividend ~/ divisor;
    int remainder = dividend % divisor;

    registers['AX'] = quotient & 0xFFFF;
    registers['DX'] = remainder & 0xFFFF;
  }

  /// AND 指令 - 按位与
  void _executeAnd(List<String> parts) {
    if (parts.length < 3) throw Exception('AND 指令参数不足');

    String dest = parts[1].toUpperCase();
    String src = parts[2].toUpperCase();

    int destValue = _getValue(dest);
    int srcValue = _getValue(src);
    int result = destValue & srcValue;

    _setValue(dest, result);
    _updateFlags(result);
  }

  /// OR 指令 - 按位或
  void _executeOr(List<String> parts) {
    if (parts.length < 3) throw Exception('OR 指令参数不足');

    String dest = parts[1].toUpperCase();
    String src = parts[2].toUpperCase();

    int destValue = _getValue(dest);
    int srcValue = _getValue(src);
    int result = destValue | srcValue;

    _setValue(dest, result);
    _updateFlags(result);
  }

  /// XOR 指令 - 按位异或
  void _executeXor(List<String> parts) {
    if (parts.length < 3) throw Exception('XOR 指令参数不足');

    String dest = parts[1].toUpperCase();
    String src = parts[2].toUpperCase();

    int destValue = _getValue(dest);
    int srcValue = _getValue(src);
    int result = destValue ^ srcValue;

    _setValue(dest, result);
    _updateFlags(result);
  }

  /// CMP 指令 - 比较
  void _executeCmp(List<String> parts) {
    if (parts.length < 3) throw Exception('CMP 指令参数不足');

    String op1 = parts[1].toUpperCase();
    String op2 = parts[2].toUpperCase();

    int value1 = _getValue(op1);
    int value2 = _getValue(op2);
    int result = (value1 - value2) & 0xFFFF;

    _updateFlags(result);
  }

  /// PRINT 指令 - 输出寄存器值 (自定义指令,方便调试)
  void _executePrint(List<String> parts) {
    if (parts.length < 2) throw Exception('PRINT 指令参数不足');

    String reg = parts[1].toUpperCase();
    int value = _getValue(reg);
    output.add('$reg = $value (0x${value.toRadixString(16).toUpperCase()})');
  }

  /// 获取值 (寄存器或立即数)
  int _getValue(String operand) {
    operand = operand.toUpperCase();

    // 检查是否是寄存器
    if (registers.containsKey(operand)) {
      return registers[operand]!;
    }

    // 检查是否是段寄存器
    if (segmentRegisters.containsKey(operand)) {
      return segmentRegisters[operand]!;
    }

    // 解析立即数
    if (operand.endsWith('H')) {
      // 十六进制
      return int.parse(operand.substring(0, operand.length - 1), radix: 16);
    } else if (operand.endsWith('B')) {
      // 二进制
      return int.parse(operand.substring(0, operand.length - 1), radix: 2);
    } else {
      // 十进制
      return int.parse(operand);
    }
  }

  /// 设置值
  void _setValue(String operand, int value) {
    operand = operand.toUpperCase();
    value = value & 0xFFFF; // 确保是16位

    if (registers.containsKey(operand)) {
      registers[operand] = value;
    } else if (segmentRegisters.containsKey(operand)) {
      segmentRegisters[operand] = value;
    } else {
      throw Exception('未知的寄存器: $operand');
    }
  }

  /// 更新标志位
  void _updateFlags(int result) {
    result = result & 0xFFFF;

    // 零标志
    flags['ZF'] = result == 0;

    // 符号标志 (检查最高位)
    flags['SF'] = (result & 0x8000) != 0;

    // 进位标志 (简化处理)
    flags['CF'] = result > 0xFFFF;

    // 溢出标志 (简化处理)
    flags['OF'] = false;
  }

  /// 获取寄存器状态的字符串表示
  String getRegistersString() {
    StringBuffer sb = StringBuffer();
    sb.writeln('=== 通用寄存器 ===');
    registers.forEach((key, value) {
      sb.writeln(
        '$key = $value (0x${value.toRadixString(16).padLeft(4, '0').toUpperCase()})',
      );
    });
    sb.writeln('\n=== 标志位 ===');
    flags.forEach((key, value) {
      sb.writeln('$key = ${value ? 1 : 0}');
    });
    return sb.toString();
  }
}
