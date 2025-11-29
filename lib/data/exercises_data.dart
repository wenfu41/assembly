import '../models/exercise.dart';

/// 练习题数据
class ExercisesData {
  static List<Exercise> getExercises() {
    return [
      // 课程1的练习题
      Exercise(
        id: 'ex_001',
        lessonId: 'lesson_001',
        question: '汇编语言是一种什么级别的编程语言?',
        type: 'choice',
        options: ['高级语言', '低级语言', '中级语言', '脚本语言'],
        answer: '低级语言',
        explanation: '汇编语言是低级语言,它直接对应机器指令,非常接近硬件。',
        points: 10,
      ),
      // 添加更多基础练习题
      Exercise(
        id: 'ex_001_1',
        lessonId: 'lesson_001',
        question: 'MOV指令的源操作数可以是以下哪些类型？',
        type: 'choice',
        options: ['立即数', '寄存器', '内存地址', '寄存器间接'],
        answer: '立即数',
        explanation: 'MOV指令支持多种寻址方式：1.立即数到寄存器；2.直接寻址到内存；3.寄存器间接寻址；4.寄存器相对寻址。',
        points: 8,
      ),
      Exercise(
        id: 'ex_001_2',
        lessonId: 'lesson_001',
        question: '在8086中，哪个指令用于将数据从内存传送到寄存器？',
        type: 'choice',
        options: ['MOV', 'PUSH', 'POP', 'LEA', 'LODS', 'STOS'],
        answer: 'MOV',
        explanation: 'MOV指令是最基本的数据传送指令，用于将数据从内存或寄存器传送到目标寄存器。PUSH/POP用于栈操作。',
        points: 8,
      ),
      Exercise(
        id: 'ex_001_3',
        lessonId: 'lesson_001',
        question: '什么指令用于算术加法操作？',
        type: 'choice',
        options: ['ADD', 'SUB', 'INC', 'DEC', 'MUL', 'DIV'],
        answer: 'ADD, SUB, INC, DEC',
        explanation: 'ADD用于加法，SUB用于减法，INC/DEC用于自增自减，MUL/DIV用于乘除法。',
        points: 12,
      ),
      Exercise(
        id: 'ex_001_4',
        lessonId: 'lesson_001',
        question: '如何使用AND指令进行按位操作？',
        type: 'choice',
        options: ['与操作', '或操作', '取反操作'],
        answer: '与操作',
        explanation: 'AND用于按位与操作，OR用于按位或操作，NOT用于按位取反。',
        points: 15,
      ),
      Exercise(
        id: 'ex_001_5',
        lessonId: 'lesson_001',
        question: '标志位ZF和SF的作用是什么？',
        type: 'choice',
        options: ['记录运算结果', '影响后续指令'],
        answer: '记录运算结果',
        explanation: 'ZF(零标志)记录运算结果是否为0，SF(符号标志)记录结果是否为负数。',
        points: 8,
      ),
      Exercise(
        id: 'ex_001_6',
        lessonId: 'lesson_001',
        question: '什么指令用于条件跳转？',
        type: 'choice',
        options: ['JMP', 'JE', 'JNE', 'JG', 'JL', 'JGE', 'JLE', 'JC', 'JNC'],
        answer: 'JMP, JE, JNE',
        explanation: 'JMP是无条件跳转，JE/JNE是相等/不等跳转，其他为有符号跳转。',
        points: 10,
      ),

      Exercise(
        id: 'ex_002',
        lessonId: 'lesson_001',
        question: '8086处理器是几位处理器?',
        type: 'choice',
        options: ['8位', '16位', '32位', '64位'],
        answer: '16位',
        explanation: '8086是Intel推出的16位处理器,它的寄存器和数据总线都是16位的。',
        points: 10,
      ),

      // 课程2的练习题
      Exercise(
        id: 'ex_003',
        lessonId: 'lesson_002',
        question: 'AX寄存器可以分为哪两个8位寄存器?',
        type: 'fill',
        answer: 'AH和AL',
        explanation: 'AX可以分为AH(高8位)和AL(低8位)两个8位寄存器。',
        points: 15,
      ),

      Exercise(
        id: 'ex_004',
        lessonId: 'lesson_002',
        question: '哪个寄存器通常用作循环计数器?',
        type: 'choice',
        options: ['AX', 'BX', 'CX', 'DX'],
        answer: 'CX',
        explanation: 'CX寄存器(Counter)通常用作循环计数器。',
        points: 10,
      ),

      Exercise(
        id: 'ex_005',
        lessonId: 'lesson_002',
        question: 'SP寄存器的作用是什么?',
        type: 'choice',
        options: ['指向栈顶', '存储数据', '计数', '存储地址'],
        answer: '指向栈顶',
        explanation: 'SP(Stack Pointer)是栈指针寄存器,用于指向栈顶位置。',
        points: 10,
      ),

      // 课程3的练习题
      Exercise(
        id: 'ex_006',
        lessonId: 'lesson_003',
        question: '执行 MOV AX, 100 后,AX的值是多少?',
        type: 'fill',
        answer: '100',
        explanation: 'MOV指令将立即数100传送到AX寄存器中。',
        points: 10,
      ),

      Exercise(
        id: 'ex_007',
        lessonId: 'lesson_003',
        question: '执行以下指令后,BX的值是多少?\nMOV AX, 50\nMOV BX, AX',
        type: 'fill',
        answer: '50',
        explanation: '第一条指令将50传送到AX,第二条指令将AX的值(50)传送到BX。',
        points: 15,
      ),

      Exercise(
        id: 'ex_008',
        lessonId: 'lesson_003',
        question: 'MOV AX, 0FFH 中的FFH表示什么?',
        type: 'choice',
        options: ['十进制255', '十六进制FF', '二进制11111111', '以上都对'],
        answer: '以上都对',
        explanation: '0FFH是十六进制表示,等于十进制255,二进制11111111。',
        points: 15,
      ),

      // 课程4的练习题
      Exercise(
        id: 'ex_009',
        lessonId: 'lesson_004',
        question: '执行以下指令后,AX的值是多少?\nMOV AX, 10\nADD AX, 20',
        type: 'fill',
        answer: '30',
        explanation: 'AX初始值为10,加上20后结果为30。',
        points: 10,
      ),

      Exercise(
        id: 'ex_010',
        lessonId: 'lesson_004',
        question: '执行以下指令后,BX的值是多少?\nMOV BX, 15\nINC BX\nINC BX',
        type: 'fill',
        answer: '17',
        explanation: 'BX初始值15,两次INC(自增)后变为17。',
        points: 15,
      ),

      Exercise(
        id: 'ex_011',
        lessonId: 'lesson_004',
        question: '执行以下指令后,AX的值是多少?\nMOV AX, 100\nMOV BX, 25\nSUB AX, BX',
        type: 'fill',
        answer: '75',
        explanation: 'AX = 100 - 25 = 75',
        points: 15,
      ),

      Exercise(
        id: 'ex_012',
        lessonId: 'lesson_004',
        question: 'MUL指令的结果存储在哪里?',
        type: 'choice',
        options: ['只在AX中', 'DX:AX中', '只在DX中', 'BX:AX中'],
        answer: 'DX:AX中',
        explanation: 'MUL指令的32位结果存储在DX:AX寄存器对中,高16位在DX,低16位在AX。',
        points: 15,
      ),

      // 课程5的练习题
      Exercise(
        id: 'ex_013',
        lessonId: 'lesson_005',
        question: '执行以下指令后,AX的值是多少?\nMOV AX, 1100B\nMOV BX, 1010B\nAND AX, BX',
        type: 'choice',
        options: ['1000B', '1110B', '0010B', '0100B'],
        answer: '1000B',
        explanation: 'AND按位与运算: 1100 AND 1010 = 1000',
        points: 20,
      ),

      Exercise(
        id: 'ex_014',
        lessonId: 'lesson_005',
        question: '快速将AX清零的最佳方法是什么?',
        type: 'choice',
        options: ['MOV AX, 0', 'SUB AX, AX', 'XOR AX, AX', 'AND AX, 0'],
        answer: 'XOR AX, AX',
        explanation: 'XOR AX, AX 是最快的清零方法,因为任何数与自己异或结果为0。',
        points: 15,
      ),

      Exercise(
        id: 'ex_015',
        lessonId: 'lesson_005',
        question: '执行以下指令后,AX的值是多少?\nMOV AX, 5\nAND AX, 1',
        type: 'fill',
        answer: '1',
        explanation: '5的二进制是101,与1(二进制001)进行AND运算,结果为1,可用于判断奇偶性。',
        points: 20,
      ),

      // 课程6的练习题
      Exercise(
        id: 'ex_016',
        lessonId: 'lesson_006',
        question: 'CMP指令会改变操作数的值吗?',
        type: 'choice',
        options: ['会', '不会', '有时会', '取决于操作数'],
        answer: '不会',
        explanation: 'CMP指令只是比较两个操作数并设置标志位,不会改变操作数的值。',
        points: 10,
      ),

      Exercise(
        id: 'ex_017',
        lessonId: 'lesson_006',
        question: 'JE指令在什么条件下跳转?',
        type: 'choice',
        options: ['两数相等', '两数不等', '第一个数大', '第一个数小'],
        answer: '两数相等',
        explanation: 'JE(Jump if Equal)在零标志位ZF=1时跳转,即两数相等时跳转。',
        points: 10,
      ),

      Exercise(
        id: 'ex_018',
        lessonId: 'lesson_006',
        question: '以下代码的作用是什么?\nCMP AX, BX\nJGE done\nMOV AX, BX\ndone:',
        type: 'choice',
        options: ['将AX和BX中较小的值存入AX', '将AX和BX中较大的值存入AX', '交换AX和BX的值', '比较AX和BX'],
        answer: '将AX和BX中较大的值存入AX',
        explanation: '如果AX>=BX则跳过赋值,否则将BX赋给AX,最终AX中是较大的值。',
        points: 20,
      ),
    ];
  }

  /// 按课程ID获取练习题
  static List<Exercise> getExercisesByLesson(String lessonId) {
    return getExercises()
        .where((exercise) => exercise.lessonId == lessonId)
        .toList();
  }

  /// 按题型获取练习题
  static List<Exercise> getExercisesByType(String type) {
    return getExercises().where((exercise) => exercise.type == type).toList();
  }
}
