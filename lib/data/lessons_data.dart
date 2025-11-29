import '../models/lesson.dart';

/// 课程数据
class LessonsData {
  static List<Lesson> getLessons() {
    return [
      // 基础知识
      Lesson(
        id: 'lesson_001',
        title: '汇编语言基础',
        description: '全面了解汇编语言的概念、特点、开发环境及基本语法结构',
        difficulty: 1,
        category: '基础知识',
        keywords: ['汇编', '机器语言', '低级语言'],
        content: '''# 汇编语言基础

## 1. 什么是汇编语言？

汇编语言(Assembly Language)是一种低级编程语言，它使用助记符来表示机器指令。

## 2. 汇编语言的特点

### 优点：
- 执行效率极高：直接控制CPU硬件，无中间层转换
- 代码体积最小：接近机器码，内存占用少
- 硬件控制力强：可以精确控制每一个CPU操作
- 实时性好：适用于实时系统和嵌入式开发

### 缺点：
- 可移植性差：不同CPU架构需要不同汇编代码
- 开发复杂：需要深入了解硬件架构
- 调试困难：错误定位和修复难度大
- 开发周期长：相比高级语言开发效率低

## 3. 8086处理器架构

### CPU寄存器结构

通用寄存器(16位)：
- AX(累加器)：算术运算主寄存器，分为AH(高8位)和AL(低8位)
- BX(基址寄存器)：内存寻址基址，分为BH和BL
- CX(计数器)：循环和串操作计数，分为CH和CL
- DX(数据寄存器)：I/O操作和乘除法，分为DH和DL

段寄存器：
- CS(代码段)：存储代码段地址
- DS(数据段)：存储数据段地址
- SS(栈段)：存储栈段地址
- ES(附加段)：存储额外数据段地址

指针寄存器：
- SP(栈指针)：指向栈顶位置
- BP(基址指针)：访问栈中的数据
- IP(指令指针)：指向下一条要执行的指令
- SI(源索引)：字符串操作源地址
- DI(目的索引)：字符串操作目的地址

### 内存寻址方式

8086支持多种内存寻址方式：
1. 立即寻址：MOV AX, 1234H - 直接操作数
2. 直接寻址：MOV AX, [1234H] - 直接内存地址
3. 寄存器寻址：MOV AX, BX - 寄存器间接寻址
4. 寄存器相对：MOV AX, [BX+10H] - 基址加偏移
5. 基址变址：MOV AX, [BX+SI] - 基址加索引
6. 基址变址相对：MOV AX, [BX+SI+10H] - 最灵活的寻址方式

### 标志寄存器

- ZF(零标志)：运算结果为0时置1
- SF(符号标志)：运算结果为负时置1
- CF(进位标志)：运算有进位时置1
- OF(溢出标志)：运算溢出时置1
- AF(辅助进位)：BCD码运算辅助进位
- PF(奇偶标志)：结果中1的个数为偶数时置1

## 4. 开发环境搭建

### Windows环境
必需软件：
- MASM(Microsoft Macro Assembler)：微软官方汇编器
- Visual Studio：集成开发环境
- DOSBox：DOS模拟器
- DEBUG：DOS调试工具

### Linux环境
必需软件：
- NASM(Netwide Assembler)：跨平台开源汇编器
- DOSBox：DOS模拟器
- GDB：调试工具

## 5. 第一个汇编程序

### Hello World程序详解

```asm
; hello.asm - 第一个汇编程序
section .data                   ; 数据段开始
    hello_msg db "Hello World!", 0    ; 定义字符串(以0结尾)
    msg_len equ \$ - hello_msg            ; 计算字符串长度

section .text                   ; 代码段开始
    global _start                   ; 声明全局标号

_start:                             ; 程序入口点
    ; 设置DOS中断功能
    mov ah, 0x0E                 ; AH=0x0E = 显示字符串功能
    mov al, 1                      ; AL=1 = 文本模式
    lea dx, [hello_msg]           ; DX = hello_msg的地址
    int 0x21                       ; 调用DOS中断

    ; 程序退出
    mov ah, 0x4C                 ; AH=0x4C = 程序退出功能
    mov al, 0                      ; AL=0 = 正常退出
    int 0x21                       ; 再次调用DOS中断
```

现在你已经掌握了汇编语言的基础知识！
''',
      ),

      // 寄存器详解
      Lesson(
        id: 'lesson_002',
        title: '寄存器详解',
        description: '学习8086处理器的各种寄存器及其用途',
        difficulty: 2,
        category: '基础知识',
        keywords: ['寄存器', 'AX', 'BX', 'CX', 'DX'],
        content: '''# 寄存器详解

## 通用寄存器

8086有4个16位通用寄存器：

### AX (累加器/Accumulator)
- 用于算术运算的主要寄存器
- 可分为8位高8位寄存器：AH和AL
- AH：高8位部分
- AL：低8位部分
- 常见用途：加法、减法、逻辑运算、乘除法

### BX (基址寄存器/Base Register)
- 主要用于内存寻址的基址寄存器
- 可分为8位高8位寄存器：BH和BL
- BH：高8位部分
- BL：低8位部分
- 常见用途：循环计数、数据传输

### CX (计数器/Count Register)
- 专用于循环和串操作
- 可分为8位高8位寄存器：CH和CL
- CH：高8位部分
- CL：低8位部分
- 常见用途：循环控制、移位操作

### DX (数据寄存器/Data Register)
- 主要用于数据操作和I/O指令
- 可分为8位高8位寄存器：DH和DL
- DH：高8位部分
- DL：低8位部分
- 常见用途：I/O端口操作、乘除法运算

## 段寄存器

### CS (代码段/Code Segment)
- 存储当前执行的代码段地址
- 程序执行时IP指向的地址在CS段中

### DS (数据段/Data Segment)
- 存储程序使用的数据和变量
- 程序访问数据时需要设置正确的DS值

### SS (栈段/Stack Segment)
- 存储程序运行时的堆栈数据
- SP指向栈顶，BP用于访问栈内数据

### ES (附加段/Extra Segment)
- 用于访问额外的数据段
- 当需要访问第二个数据段时使用

## 指针寄存器

### IP (指令指针/Instruction Pointer)
- 存储下一条要执行的指令地址
- 程序执行时自动增加，指向下一条指令

### SP (栈指针/Stack Pointer)
- 指向栈顶位置
- PUSH操作使SP减少，POP操作使SP增加

### BP (基址指针/Base Pointer)
- 用于访问栈中的数据和参数
- 与SP配合使用，形成栈帧结构

### SI (源索引/Source Index)
- 用于字符串操作的源地址
- 与DS配合进行内存访问

### DI (目的索引/Destination Index)
- 用于字符串操作的目的地址
- 与DS配合进行内存访问

## 标志寄存器详解

8086有多个标志位，用于记录运算结果：

### ZF (零标志/Zero Flag)
- 运算结果为0时置位，结果不为0时清零

### SF (符号标志/Sign Flag)
- 运算结果为负数时置位，结果为正数时清零

### CF (进位标志/Carry Flag)
- 加法运算产生进位时置位，移位操作影响进位

### OF (溢出标志/Overflow Flag)
- 带符号运算超出范围时置位

### AF (辅助进位/Auxiliary Carry)
- BCD码运算时的辅助进位

### PF (奇偶标志/Parity Flag)
- 结果中1的个数为偶数时置位

现在你已经掌握了8086处理器的寄存器结构！
''',
      ),

      // MOV指令 - 数据传送
      Lesson(
        id: 'lesson_003',
        title: 'MOV指令 - 数据传送',
        description: '学习最基本的数据传送指令，包括立即寻址、直接寻址、寄存器寻址等多种寻址方式',
        difficulty: 1,
        category: '基本指令',
        keywords: ['MOV', '数据传送', '立即寻址', '直接寻址', '寄存器寻址'],
        content: '''# MOV指令详解

## 指令格式
```
[label:] [mnemonic] [operand1] [, [operand2] [, operand3]] [; comment]
```

## 基本数据传送方式

### 1. 立即数到寄存器
```
MOV AX, 100        ; AX = 100
MOV BX, 50         ; BX = 50
```

### 2. 寄存器到寄存器
```
MOV CX, AX          ; CX = AX的值
MOV DX, BX          ; DX = BX的值
```

### 3. 立即数到内存
```
MOV [1234H], AX    ; 内存地址1234H = AX的值
```

### 4. 内存到寄存器
```
MOV AX, [BX]        ; AX = BX指向的内存内容
```

### 5. 寄存器间接寻址
```
MOV AX, [BX]        ; AX = BX指向的内存内容
```

## 示例程序

### 简单的数据复制
```asm
; 立即数到寄存器
MOV AX, 100
MOV BX, AX

; 寄存器到寄存器
MOV CX, AX
MOV DX, BX

; 检查结果
CMP AX, BX
JE equal          ; 如果相等则跳转
```

## 应用场景

- 数据初始化
- 配置表赋值
- 数据结构复制
- 数据块传输

现在你已经掌握了基本的数据传送指令！
''',
      ),

      // 算术运算指令
      Lesson(
        id: 'lesson_004',
        title: '算术运算指令',
        description: '学习加减乘除等算术运算指令，包括ADD、SUB、INC、DEC、MUL、DIV等',
        difficulty: 2,
        category: '基本指令',
        keywords: ['ADD', 'SUB', 'MUL', 'DIV', 'INC', 'DEC', '算术运算'],
        content: '''# 算术运算指令详解

## 加减法指令

### ADD - 加法
```
ADD AX, 10        ; AX = AX + 10
ADD BX, CX          ; BX = BX + CX
```

### SUB - 减法
```
SUB AX, 5          ; AX = AX - 5
SUB BX, CX          ; BX = BX - CX
```

### INC - 自增1
```
INC AX             ; AX = AX + 1
INC CX             ; CX = CX + 1
```

### DEC - 自减1
```
DEC AX             ; AX = AX - 1
DEC CX             ; CX = CX - 1
```

## 乘除法指令

### MUL - 无符号乘法
```
MOV AX, 10
MOV BX, 5
MUL BX             ; AX = AX * BX
; 结果: DX = 高16位
;         AX = 低16位
```

### DIV - 无符号除法
```
MOV AX, 50
MOV BX, 10
DIV BX             ; AX = AX / BX
; 结果: AX = 商数
;         DX = 余数
```

## 标志位影响

- 加减法和乘除法会直接影响CF、OF、ZF、SF
- INC和DEC会影响OF、ZF、SF
- DIV操作会清零CF和OF

## 示例程序

### 计算 (10 + 20) * 3
```asm
MOV AX, 10
MOV BX, 20
ADD AX, BX         ; AX = 30
MOV BX, 3
MUL BX             ; AX = 90
```

现在你已经掌握了基本的算术运算指令！
''',
      ),

      // 逻辑运算指令
      Lesson(
        id: 'lesson_005',
        title: '逻辑运算指令',
        description: '学习AND、OR、XOR、NOT等逻辑运算指令，包括按位操作和标志位操作',
        difficulty: 2,
        category: '基本指令',
        keywords: ['AND', 'OR', 'XOR', 'NOT', '逻辑运算', '按位操作'],
        content: '''# 逻辑运算指令详解

## 按位逻辑运算

### AND - 按位与
```
MOV AX, 11001100B
AND AX, 10101010B      ; AX = 10100000B (保留第2、4、6位)
```

### OR - 按位或
```
MOV AX, 11001100B
OR AX, 00001100B       ; AX = 11001100B (设置第1、3位)
```

### XOR - 按位异或
```
MOV AX, 11001100B
XOR AX, 10101010B      ; AX = 01100110B (翻转第3位)
```

### NOT - 按位取反
```
MOV AX, 11001100B
NOT AX               ; AX = 00110011B (所有位取反)
```

## 移位操作

### SHL/SAL - 逻辑/算术左移
```
SHL AX, 1           ; AX = AX * 2 (逻辑左移)
SAL AX, 1           ; AX = AX * 2 (算术左移)
```

## 标志位影响

- 逻辑运算后ZF会根据结果设置
- 移位操作会影响CF和OF

## 应用场景

- 位掩码操作
- 快速清零
- 位状态检查
- 条件分支
- 加密算法

现在你已经掌握了逻辑运算和移位操作！
''',
      ),

      // 比较和跳转指令
      Lesson(
        id: 'lesson_006',
        title: '比较和跳转指令',
        description: '学习CMP比较指令和条件跳转指令，包括JE、JNE、JMP、JA、JB等',
        difficulty: 3,
        category: '控制流程',
        keywords: ['CMP', 'JMP', 'JE', 'JNE', '条件跳转'],
        content: '''# 比较和跳转指令详解

## 比较指令

### CMP - 比较
```
CMP AX, BX          ; 比较AX和BX，设置标志位
```

CMP不影响操作数，只影响标志位

## 无条件跳转

### JMP - 跳转
```
JMP label           ; 无条件跳转到label
```

## 条件跳转

### JE - 相等则跳转 (Jump if Equal)
```
CMP AX, BX
JE equal          ; 如果ZF=1则跳转
```

### JNE - 不等则跳转 (Jump if Not Equal)
```
CMP AX, BX
JNE not_equal      ; 如果ZF=0则跳转
```

### 有符号比较

### JA - 大于则跳转 (Jump if Above)
```
CMP AX, BX
JA above          ; 如果ZF=0且CF=0则跳转
```

### JB - 小于则跳转 (Jump if Below)
```
CMP AX, BX
JB below          ; 如果ZF=0且CF=1则跳转
```

## 示例程序

### 找最大值
```asm
; 找三个数中的最大值
MOV AX, [array]     ; AX = 第一个元素
MOV BX, AX         ; BX = AX (保存最大值)
MOV CX, [array+2]   ; CX = 第二个元素
CMP AX, CX
JA bigger          ; 如果第二个元素更大，跳转
MOV AX, CX         ; AX = CX
CMP AX, BX
JA bigger          ; 比较第三个元素
JMP done          ; AX为最大值，完成
```

### 循环示例

### 计数1到10
```asm
MOV CX, 10         ; 设置循环计数器
MOV AX, 1           ; 累加器，初始值为1

loop_start:
  ADD AX, 1         ; AX = AX + 1
  LOOP loop_start    ; CX--, 当CX不为0时继续循环
```

## 应用场景

- 条件分支
- 循环控制
- 数据验证
- 状态机实现

现在你已经掌握了比较和跳转指令！
''',
      ),

      // 高级主题
      Lesson(
        id: 'lesson_007',
        title: '高级主题和实战',
        description: '学习子程序、过程调用、宏定义等高级汇编语言特性，包含完整的实践项目示例',
        difficulty: 5,
        category: '高级主题',
        keywords: ['子程序', '过程调用', '宏定义', '高级主题'],
        content: '''# 高级主题和实战

## 子程序和过程调用

### 过程调用指令

### CALL - 调用过程
```
CALL procedure_name    ; 跳转到过程地址，保存返回地址
```

### RET - 从过程返回
```
RET                ; 返回到调用者的地址
```

### 子程序定义
```
procedure_name PROC NEAR
  ; 过程体
  ; 局部变量
  RET              ; 返回
procedure_name ENDP
```

### 参数传递方式

#### 寄存器传参
```
MOV AX, param1
CALL procedure_name     ; 第一个参数通过AX传递
```

#### 栈传参
```
PUSH param1       ; 参数入栈
CALL procedure_name
ADD SP, 2           ; 调整栈指针
; ...              ; 过程执行
POP param1        ; 恢复栈指针
```

### 实例：加法过程
```asm
section .text
  global _start

_add_numbers PROC NEAR
  ADD AX, [BP+4]     ; AX = AX + 第一个参数
  ADD AX, [BP+6]     ; AX = AX + 第二个参数
  RET
_add_numbers ENDP

_start:
  MOV AX, 10
  PUSH AX              ; 保存第一个参数
  MOV AX, 20
  PUSH AX              ; 保存第二个参数
  CALL _add_numbers    ; 调用加法过程
  ADD AX, 30        ; AX = 50 (10+20+30)
  ; 栈清理
  POP DX
  POP CX
```

## 宏定义

### 宏定义语法
```
macro_name MACRO param1, param2, ... paramN
  instruction_list
ENDM macro_name
```

### 示例：输入输出宏
```asm
PRINT_CHAR MACRO char
  MOV AH, 0x02
  MOV DL, char
  INT 0x21
  ENDM

_start:
  PRINT_CHAR 'A'
  PRINT_CHAR 'B'
  PRINT_CHAR 'C'
```

## 应用场景

- 模块化编程
- 代码重用
- 简化复杂操作
- 提高可读性

现在你已经掌握了汇编语言的高级特性！
''',
      ),
    ];
  }
}