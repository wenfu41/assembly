import '../models/challenge.dart';

/// 每日挑战数据
class ChallengesData {
  static List<Challenge> getChallenges() {
    return [
      Challenge(
        id: 'challenge_001',
        title: '简单加法',
        description: '编写代码计算两个数的和',
        level: 1,
        reward: 50,
        date: DateTime.now(),
        code: '''MOV AX, 25
MOV BX, 35
; 请在下面添加代码,将AX和BX的和存入CX
''',
        expectedOutput: 'CX = 60',
      ),

      Challenge(
        id: 'challenge_002',
        title: '数值交换',
        description: '不使用第三个寄存器,交换AX和BX的值',
        level: 2,
        reward: 100,
        date: DateTime.now(),
        code: '''MOV AX, 100
MOV BX, 200
; 请使用XOR指令交换AX和BX的值
''',
        expectedOutput: 'AX = 200, BX = 100',
      ),

      Challenge(
        id: 'challenge_003',
        title: '找最大值',
        description: '比较三个数,找出最大值',
        level: 2,
        reward: 100,
        date: DateTime.now(),
        code: '''MOV AX, 45
MOV BX, 78
MOV CX, 56
; 请编写代码,将三个数中的最大值存入DX
''',
        expectedOutput: 'DX = 78',
      ),

      Challenge(
        id: 'challenge_004',
        title: '计算阶乘',
        description: '计算5的阶乘(5! = 5×4×3×2×1)',
        level: 3,
        reward: 150,
        date: DateTime.now(),
        code: '''MOV CX, 5
MOV AX, 1
; 请编写循环代码计算5!
''',
        expectedOutput: 'AX = 120',
      ),

      Challenge(
        id: 'challenge_005',
        title: '位操作',
        description: '将AX的第3位(从0开始)置1,其他位不变',
        level: 2,
        reward: 100,
        date: DateTime.now(),
        code: '''MOV AX, 10100000B
; 请使用OR指令将第3位置1
''',
        expectedOutput: 'AX = 10101000B',
      ),

      Challenge(
        id: 'challenge_006',
        title: '判断奇偶',
        description: '判断AX中的数是奇数还是偶数',
        level: 1,
        reward: 50,
        date: DateTime.now(),
        code: '''MOV AX, 17
; 请使用AND指令判断奇偶
; 如果是奇数,BX=1; 如果是偶数,BX=0
''',
        expectedOutput: 'BX = 1',
      ),

      Challenge(
        id: 'challenge_007',
        title: '求平均值',
        description: '计算三个数的平均值',
        level: 2,
        reward: 100,
        date: DateTime.now(),
        code: '''MOV AX, 10
MOV BX, 20
MOV CX, 30
; 请计算平均值并存入DX
''',
        expectedOutput: 'DX = 20',
      ),

      Challenge(
        id: 'challenge_008',
        title: '位计数',
        description: '计算AX中有多少个1',
        level: 3,
        reward: 150,
        date: DateTime.now(),
        code: '''MOV AX, 1011B
; 请计算AX中1的个数,结果存入CX
''',
        expectedOutput: 'CX = 3',
      ),

      Challenge(
        id: 'challenge_009',
        title: '范围检查',
        description: '检查AX的值是否在10到100之间',
        level: 2,
        reward: 100,
        date: DateTime.now(),
        code: '''MOV AX, 50
; 如果AX在[10,100]范围内,BX=1,否则BX=0
''',
        expectedOutput: 'BX = 1',
      ),

      Challenge(
        id: 'challenge_010',
        title: '斐波那契数列',
        description: '计算斐波那契数列的第6项',
        level: 4,
        reward: 200,
        date: DateTime.now(),
        code: '''MOV CX, 6
; 计算第6个斐波那契数(1,1,2,3,5,8)
; 结果存入AX
''',
        expectedOutput: 'AX = 8',
      ),

      Challenge(
        id: 'challenge_011',
        title: '绝对值',
        description: '计算AX的绝对值',
        level: 2,
        reward: 100,
        date: DateTime.now(),
        code: '''MOV AX, -15
; 请计算AX的绝对值,结果存入AX
''',
        expectedOutput: 'AX = 15',
      ),

      Challenge(
        id: 'challenge_012',
        title: '最大公约数',
        description: '使用辗转相除法求最大公约数',
        level: 4,
        reward: 200,
        date: DateTime.now(),
        code: '''MOV AX, 48
MOV BX, 18
; 请计算AX和BX的最大公约数,结果存入CX
''',
        expectedOutput: 'CX = 6',
      ),

      Challenge(
        id: 'challenge_013',
        title: '数组求和',
        description: '计算5个数的总和',
        level: 3,
        reward: 150,
        date: DateTime.now(),
        code: '''MOV AX, 10
MOV BX, 20
MOV CX, 30
MOV DX, 40
MOV SI, 50
; 请计算总和,结果存入DI
''',
        expectedOutput: 'DI = 150',
      ),

      Challenge(
        id: 'challenge_014',
        title: '二进制转换',
        description: '将十进制数转换为二进制表示',
        level: 3,
        reward: 150,
        date: DateTime.now(),
        code: '''MOV AX, 13
; 请将AX转换为二进制并分析
''',
        expectedOutput: 'AX = 1101B',
      ),

      Challenge(
        id: 'challenge_015',
        title: '综合运算',
        description: '计算复杂表达式: (A+B)*(C-D)',
        level: 3,
        reward: 150,
        date: DateTime.now(),
        code: '''MOV AX, 10  ; A
MOV BX, 5   ; B
MOV CX, 20  ; C
MOV DX, 8   ; D
; 请计算(A+B)*(C-D),结果存入SI
''',
        expectedOutput: 'SI = 180',
      ),
    ];
  }

  /// 按难度等级获取挑战
  static List<Challenge> getChallengesByLevel(int level) {
    return getChallenges()
        .where((challenge) => challenge.level == level)
        .toList();
  }

  /// 获取今日挑战
  static Challenge getTodayChallenge() {
    final challenges = getChallenges();
    final today = DateTime.now();
    final index = today.day % challenges.length;
    return challenges[index];
  }
}
