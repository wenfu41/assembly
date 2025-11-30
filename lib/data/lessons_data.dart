import '../models/lesson.dart';

/// 课程数据
class LessonsData {
  static List<Lesson> getLessons() {
    return [
      // 基础知识
      Lesson(
        id: 'lesson_001',
        title: '汇编语言简介',
        description: '了解什么是汇编语言,它的特点和应用场景',
        difficulty: 1,
        category: '基础知识',
        keywords: ['汇编', '机器语言', '低级语言'],
        content: '''
# 汇编语言简介

## 什么是汇编语言?

汇编语言(Assembly Language)是一种低级编程语言,它使用助记符来表示机器指令。每一条汇编指令几乎都对应一条机器指令。

## 汇编语言的特点

1. **接近硬件**: 汇编语言直接操作寄存器和内存
2. **执行效率高**: 生成的代码体积小,运行速度快
3. **可移植性差**: 不同的CPU架构有不同的汇编语言
4. **开发难度大**: 需要深入了解计算机硬件结构

## 应用场景

- 操作系统内核开发
- 设备驱动程序
- 嵌入式系统
- 性能关键代码优化
- 逆向工程

## 8086处理器

本教程主要讲解基于Intel 8086处理器的汇编语言,这是学习汇编的经典平台。

8086是16位处理器,具有:
- 14个16位寄存器
- 1MB内存寻址能力
- 分段内存管理

让我们开始学习之旅吧!
''',
      ),

      Lesson(
        id: 'lesson_002',
        title: '寄存器详解',
        description: '学习8086处理器的各种寄存器及其用途',
        difficulty: 2,
        category: '基础知识',
        keywords: ['寄存器', 'AX', 'BX', 'CX', 'DX'],
        content: '''
# 寄存器详解

## 通用寄存器

8086有4个16位通用寄存器:

### AX (累加器)
- 用于算术运算
- 可分为AH(高8位)和AL(低8位)

### BX (基址寄存器)
- 常用于存储内存地址
- 可分为BH和BL

### CX (计数器)
- 用于循环计数
- 可分为CH和CL

### DX (数据寄存器)
- 用于I/O操作和乘除法
- 可分为DH和DL

## 索引寄存器

- **SI** (源索引): 字符串操作的源地址
- **DI** (目的索引): 字符串操作的目的地址

## 指针寄存器

- **SP** (栈指针): 指向栈顶
- **BP** (基址指针): 访问栈中的数据

## 段寄存器

- **CS** (代码段): 存储代码
- **DS** (数据段): 存储数据
- **SS** (栈段): 存储栈
- **ES** (附加段): 额外的数据段

## 标志寄存器

包含多个标志位:
- **ZF** (零标志): 结果为0时置1
- **SF** (符号标志): 结果为负时置1
- **CF** (进位标志): 有进位时置1
- **OF** (溢出标志): 有溢出时置1
''',
      ),

      Lesson(
        id: 'lesson_003',
        title: 'MOV指令 - 数据传送',
        description: '学习最基本的数据传送指令',
        difficulty: 1,
        category: '基本指令',
        keywords: ['MOV', '数据传送', '立即数'],
        content: '''
# MOV指令 - 数据传送

## 指令格式

```
MOV 目的操作数, 源操作数
```

## 功能

将源操作数的值复制到目的操作数中。

## 示例

### 1. 立即数到寄存器
```asm
MOV AX, 100    ; AX = 100
MOV BX, 50     ; BX = 50
```

### 2. 寄存器到寄存器
```asm
MOV CX, AX     ; CX = AX的值
MOV DX, BX     ; DX = BX的值
```

### 3. 十六进制数
```asm
MOV AX, 0FFH   ; AX = 255 (十六进制FF)
MOV BX, 10H    ; BX = 16
```

### 4. 二进制数
```asm
MOV CX, 1010B  ; CX = 10 (二进制1010)
```

## 注意事项

1. 不能直接在两个内存操作数之间传送数据
2. 不能直接给段寄存器赋立即数
3. 源操作数和目的操作数的大小必须匹配
''',
      ),

      Lesson(
        id: 'lesson_004',
        title: '算术运算指令',
        description: '学习加减乘除等算术运算指令',
        difficulty: 2,
        category: '基本指令',
        keywords: ['ADD', 'SUB', 'MUL', 'DIV', '算术运算'],
        content: '''
# 算术运算指令

## ADD - 加法指令

```asm
ADD AX, 10     ; AX = AX + 10
ADD BX, CX     ; BX = BX + CX
```

## SUB - 减法指令

```asm
SUB AX, 5      ; AX = AX - 5
SUB DX, BX     ; DX = DX - BX
```

## INC - 自增指令

```asm
INC AX         ; AX = AX + 1
INC CX         ; CX = CX + 1
```

## DEC - 自减指令

```asm
DEC BX         ; BX = BX - 1
DEC DX         ; DX = DX - 1
```

## MUL - 无符号乘法

```asm
MOV AX, 10
MOV BX, 5
MUL BX         ; AX = AX * BX = 50
```

结果存储在DX:AX中(32位结果)

## DIV - 无符号除法

```asm
MOV AX, 50
MOV BX, 5
DIV BX         ; AX = 50 / 5 = 10, DX = 余数
```

## 示例程序

```asm
; 计算 (10 + 20) * 3
MOV AX, 10
ADD AX, 20     ; AX = 30
MOV BX, 3
MUL BX         ; AX = 90
```
''',
      ),

      Lesson(
        id: 'lesson_005',
        title: '逻辑运算指令',
        description: '学习AND、OR、XOR等逻辑运算',
        difficulty: 2,
        category: '基本指令',
        keywords: ['AND', 'OR', 'XOR', 'NOT', '逻辑运算'],
        content: '''
# 逻辑运算指令

## AND - 按位与

```asm
MOV AX, 1100B
MOV BX, 1010B
AND AX, BX     ; AX = 1000B
```

用途:
- 清零特定位
- 提取特定位

## OR - 按位或

```asm
MOV AX, 1100B
MOV BX, 0011B
OR AX, BX      ; AX = 1111B
```

用途:
- 置位特定位

## XOR - 按位异或

```asm
MOV AX, 1100B
MOV BX, 1010B
XOR AX, BX     ; AX = 0110B
```

用途:
- 翻转特定位
- 快速清零(XOR AX, AX)

## NOT - 按位取反

```asm
MOV AX, 1100B
NOT AX         ; AX = 0011B (16位取反)
```

## 实用技巧

### 1. 快速清零
```asm
XOR AX, AX     ; AX = 0 (比MOV AX, 0更快)
```

### 2. 判断奇偶
```asm
MOV AX, 5
AND AX, 1      ; 如果AX=1则为奇数,AX=0则为偶数
```

### 3. 交换两个数(不用临时变量)
```asm
XOR AX, BX
XOR BX, AX
XOR AX, BX     ; AX和BX的值互换
```
''',
      ),

      Lesson(
        id: 'lesson_006',
        title: '比较和跳转指令',
        description: '学习CMP比较指令和条件跳转',
        difficulty: 3,
        category: '控制流程',
        keywords: ['CMP', 'JMP', 'JE', 'JNE', '条件跳转'],
        content: '''
# 比较和跳转指令

## CMP - 比较指令

```asm
CMP AX, BX     ; 比较AX和BX,设置标志位
```

CMP指令执行减法但不保存结果,只影响标志位。

## 无条件跳转

```asm
JMP label      ; 无条件跳转到label
```

## 条件跳转

### 相等/不等
```asm
JE  label      ; 相等则跳转 (ZF=1)
JNE label      ; 不等则跳转 (ZF=0)
```

### 大于/小于(无符号)
```asm
JA  label      ; 大于则跳转
JB  label      ; 小于则跳转
JAE label      ; 大于等于则跳转
JBE label      ; 小于等于则跳转
```

### 大于/小于(有符号)
```asm
JG  label      ; 大于则跳转
JL  label      ; 小于则跳转
JGE label      ; 大于等于则跳转
JLE label      ; 小于等于则跳转
```

## 示例:找最大值

```asm
; 比较AX和BX,将较大值存入AX
CMP AX, BX
JGE done       ; 如果AX >= BX,跳过
MOV AX, BX     ; 否则AX = BX
done:
```

## 示例:循环

```asm
MOV CX, 10     ; 循环10次
loop_start:
  ; 循环体
  DEC CX
  JNZ loop_start  ; CX不为0则继续循环
```
''',
      ),

      // 高级主题课程
      Lesson(
        id: 'lesson_007',
        title: '栈操作',
        description: '学习栈的概念和PUSH、POP指令',
        difficulty: 3,
        category: '高级主题',
        keywords: ['栈', 'PUSH', 'POP', 'SP'],
        content: '''
# 栈操作

## 什么是栈?

栈是一种后进先出(LIFO)的数据结构,在汇编语言中用于:
- 保存临时数据
- 函数调用和返回
- 保护寄存器值

## 栈指针

- **SP**(Stack Pointer): 指向栈顶
- 栈向下增长(地址递减)

## PUSH指令 - 入栈

```asm
PUSH AX        ; 将AX压入栈
PUSH BX        ; 将BX压入栈
```

执行过程:
1. SP = SP - 2
2. 将数据存入[SP]

## POP指令 - 出栈

```asm
POP BX         ; 从栈中弹出到BX
POP AX         ; 从栈中弹出到AX
```

执行过程:
1. 从[SP]读取数据
2. SP = SP + 2

## 示例:保护寄存器

```asm
; 保存寄存器
PUSH AX
PUSH BX

; 使用寄存器
MOV AX, 100
MOV BX, 200
ADD AX, BX

; 恢复寄存器
POP BX
POP AX
```

## 注意事项

1. PUSH和POP必须配对使用
2. 出栈顺序与入栈顺序相反
3. 不要让栈溢出
''',
      ),

      Lesson(
        id: 'lesson_008',
        title: '子程序调用',
        description: '学习CALL和RET指令,掌握子程序编写',
        difficulty: 3,
        category: '高级主题',
        keywords: ['CALL', 'RET', '子程序', '函数'],
        content: '''
# 子程序调用

## CALL指令 - 调用子程序

```asm
CALL 子程序名
```

执行过程:
1. 将返回地址压入栈
2. 跳转到子程序

## RET指令 - 返回

```asm
RET
```

执行过程:
1. 从栈中弹出返回地址
2. 跳转到返回地址

## 示例:简单子程序

```asm
; 主程序
MOV AX, 10
MOV BX, 20
CALL ADD_PROC    ; 调用加法子程序
; AX现在包含结果

; 加法子程序
ADD_PROC:
  ADD AX, BX
  RET
```

## 带参数的子程序

```asm
; 计算平方
; 输入: AX = 数值
; 输出: AX = 平方值
SQUARE:
  PUSH BX        ; 保护BX
  MOV BX, AX
  MUL BX         ; AX = AX * BX
  POP BX         ; 恢复BX
  RET
```

## 最佳实践

1. 保护使用的寄存器
2. 明确输入输出参数
3. 添加注释说明
''',
      ),

      Lesson(
        id: 'lesson_009',
        title: '循环结构',
        description: '学习LOOP指令和循环编程技巧',
        difficulty: 2,
        category: '控制流程',
        keywords: ['LOOP', 'CX', '循环'],
        content: '''
# 循环结构

## LOOP指令

```asm
LOOP 标号
```

执行过程:
1. CX = CX - 1
2. 如果CX != 0,跳转到标号
3. 如果CX = 0,继续执行

## 简单循环示例

```asm
MOV CX, 10        ; 循环10次
MOV AX, 0
LOOP_START:
  INC AX          ; AX自增
  LOOP LOOP_START ; CX自减并判断
; 循环结束,AX = 10
```

## 数组求和

```asm
MOV CX, 5         ; 5个元素
MOV AX, 0         ; 累加器
MOV SI, 0         ; 索引

SUM_LOOP:
  ADD AX, [SI]    ; 累加
  ADD SI, 2       ; 下一个元素
  LOOP SUM_LOOP
```

## 嵌套循环

```asm
MOV CX, 3         ; 外层循环3次
OUTER:
  PUSH CX         ; 保存外层计数
  MOV CX, 4       ; 内层循环4次
  INNER:
    ; 循环体
    LOOP INNER
  POP CX          ; 恢复外层计数
  LOOP OUTER
```

## 其他循环方式

使用条件跳转:
```asm
MOV CX, 10
LOOP_START:
  ; 循环体
  DEC CX
  JNZ LOOP_START  ; CX不为0则继续
```
''',
      ),

      Lesson(
        id: 'lesson_010',
        title: '字符串操作',
        description: '学习字符串处理指令',
        difficulty: 4,
        category: '高级主题',
        keywords: ['MOVSB', 'CMPSB', 'SI', 'DI'],
        content: '''
# 字符串操作

## 字符串指令

8086提供专门的字符串操作指令:
- **MOVSB**: 移动字节
- **MOVSW**: 移动字
- **CMPSB**: 比较字节
- **SCASB**: 扫描字节

## 方向标志DF

- DF = 0: 正向(地址递增)
- DF = 1: 反向(地址递减)
- CLD: 清除DF
- STD: 设置DF

## 字符串复制

```asm
CLD              ; 正向
MOV SI, SOURCE   ; 源地址
MOV DI, DEST     ; 目标地址
MOV CX, 10       ; 字节数
REP MOVSB        ; 重复移动
```

## 字符串比较

```asm
CLD
MOV SI, STR1
MOV DI, STR2
MOV CX, 10
REPE CMPSB       ; 相等则重复
; ZF=1表示相等
```

## 字符串搜索

```asm
CLD
MOV DI, STRING
MOV AL, 'A'      ; 查找字符
MOV CX, 100      ; 最大长度
REPNE SCASB      ; 不等则重复
; CX包含剩余长度
```
''',
      ),

      Lesson(
        id: 'lesson_011',
        title: '位移操作',
        description: '学习移位和循环移位指令',
        difficulty: 3,
        category: '基本指令',
        keywords: ['SHL', 'SHR', 'ROL', 'ROR'],
        content: '''
# 位移操作

## 逻辑左移 SHL

```asm
SHL AX, 1        ; AX左移1位
SHL BX, CL       ; BX左移CL位
```

效果:
- 左移1位 = 乘以2
- 最高位进入CF

## 逻辑右移 SHR

```asm
SHR AX, 1        ; AX右移1位
```

效果:
- 右移1位 = 除以2
- 最低位进入CF

## 算术右移 SAR

保留符号位的右移:
```asm
SAR AX, 1        ; 算术右移
```

## 循环移位 ROL/ROR

```asm
ROL AX, 1        ; 左循环移位
ROR AX, 1        ; 右循环移位
```

## 实用示例

### 快速乘法
```asm
; AX * 8 = AX << 3
SHL AX, 1
SHL AX, 1
SHL AX, 1
```

### 提取位
```asm
; 提取AX的第3-5位
SHR AX, 3        ; 右移3位
AND AX, 7        ; 保留低3位
```

### 位交换
```asm
; 交换AX的高低字节
ROL AX, 8
```
''',
      ),

      Lesson(
        id: 'lesson_012',
        title: '中断处理',
        description: '了解中断的概念和INT指令',
        difficulty: 4,
        category: '高级主题',
        keywords: ['INT', '中断', 'BIOS', 'DOS'],
        content: '''
# 中断处理

## 什么是中断?

中断是一种机制,允许程序:
- 调用系统服务
- 响应硬件事件
- 处理异常情况

## INT指令

```asm
INT 中断号
```

常用中断:
- INT 10H: BIOS视频服务
- INT 16H: BIOS键盘服务
- INT 21H: DOS系统调用

## BIOS视频服务示例

```asm
; 设置光标位置
MOV AH, 02H      ; 功能号
MOV BH, 0        ; 页号
MOV DH, 10       ; 行
MOV DL, 20       ; 列
INT 10H
```

## DOS系统调用示例

```asm
; 显示字符
MOV AH, 02H      ; 功能号
MOV DL, 'A'      ; 字符
INT 21H

; 读取字符
MOV AH, 01H
INT 21H
; AL包含读取的字符
```

## 自定义中断处理

虽然在现代系统中较少使用,但了解中断机制对理解操作系统很重要。

## 注意事项

1. 不同中断有不同的功能号
2. 参数通过寄存器传递
3. 返回值也在寄存器中
''',
      ),

      Lesson(
        id: 'lesson_013',
        title: '寻址方式',
        description: '掌握8086的多种内存寻址方式',
        difficulty: 4,
        category: '基础知识',
        keywords: ['寻址', '偏移地址', '基址', '变址'],
        content: '''
# 寻址方式

8086提供了灵活的内存寻址方式,用于定位操作数。

## 1. 立即寻址
操作数直接包含在指令中。
```asm
MOV AX, 1234H    ; 1234H是立即数
```

## 2. 寄存器寻址
操作数在寄存器中。
```asm
MOV AX, BX       ; 源和目的都是寄存器
```

## 3. 直接寻址
直接给出内存地址(偏移量)。
```asm
MOV AX, [1000H]  ; 将地址1000H处的内容送入AX
```

## 4. 寄存器间接寻址
地址存放在BX, SI, DI或BP中。
```asm
MOV AX, [BX]     ; 地址在BX中
MOV AX, [SI]     ; 地址在SI中
```

## 5. 寄存器相对寻址
寄存器内容加上一个偏移量。
```asm
MOV AX, [BX+10]  ; 地址 = BX + 10
MOV AX, [SI+2]   ; 地址 = SI + 2
```
常用于访问数组元素或结构体成员。

## 6. 基址变址寻址
结合基址寄存器(BX/BP)和变址寄存器(SI/DI)。
```asm
MOV AX, [BX+SI]  ; 地址 = BX + SI
```
常用于二维数组访问。

## 7. 相对基址变址寻址
基址 + 变址 + 偏移量。
```asm
MOV AX, [BX+SI+10] ; 地址 = BX + SI + 10
```

## 默认段寄存器
- BX, SI, DI, 立即数 -> 默认使用 **DS** 段
- BP -> 默认使用 **SS** 段
''',
      ),

      Lesson(
        id: 'lesson_014',
        title: '标志寄存器详解',
        description: '深入理解状态标志和控制标志',
        difficulty: 3,
        category: '基础知识',
        keywords: ['FLAGS', 'CF', 'ZF', 'SF', 'OF'],
        content: '''
# 标志寄存器 (FLAGS)

标志寄存器包含反映处理器状态和控制处理器行为的位。

## 状态标志 (Status Flags)
受算术和逻辑运算影响。

1. **CF (Carry Flag) 进位标志**
   - 无符号运算产生进位或借位时置1。
   - 示例: `MOV AL, 0FFH` -> `ADD AL, 1` -> CF=1

2. **ZF (Zero Flag) 零标志**
   - 运算结果为0时置1。
   - 示例: `SUB AX, AX` -> ZF=1

3. **SF (Sign Flag) 符号标志**
   - 运算结果最高位为1(负数)时置1。
   - 示例: `MOV AL, -1` -> SF=1

4. **OF (Overflow Flag) 溢出标志**
   - 有符号运算结果超出范围时置1。
   - 示例: `MOV AL, 127` -> `ADD AL, 1` -> OF=1 (结果变成-128)

5. **PF (Parity Flag) 奇偶标志**
   - 结果低8位中1的个数为偶数时置1。

6. **AF (Auxiliary Carry Flag) 辅助进位标志**
   - 低4位向高4位有进位时置1(用于BCD码运算)。

## 控制标志 (Control Flags)
控制CPU行为。

1. **DF (Direction Flag) 方向标志**
   - 控制串操作指令的方向。
   - DF=0: 地址递增 (CLD指令)
   - DF=1: 地址递减 (STD指令)

2. **IF (Interrupt Flag) 中断允许标志**
   - IF=1: 响应可屏蔽中断 (STI指令)
   - IF=0: 禁止中断 (CLI指令)

3. **TF (Trap Flag) 陷阱标志**
   - 用于单步调试。
''',
      ),

      Lesson(
        id: 'lesson_015',
        title: '伪指令与程序结构',
        description: '了解汇编程序的组织结构和常用伪指令',
        difficulty: 3,
        category: '基础知识',
        keywords: ['伪指令', 'SEGMENT', 'DB', 'DW', 'ASSUME'],
        content: '''
# 伪指令与程序结构

伪指令(Directive)是给汇编器看的指令,不产生机器码,用于定义数据、分配存储空间等。

## 数据定义伪指令

- **DB** (Define Byte): 定义字节(8位)
  ```asm
  DATA1 DB 10H, 20H
  STR1  DB 'Hello', '\$'
  ```

- **DW** (Define Word): 定义字(16位)
  ```asm
  DATA2 DW 1234H
  ```

- **DD** (Define Double Word): 定义双字(32位)

- **DUP**: 重复操作符
  ```asm
  BUF DB 100 DUP(0)  ; 定义100个字节的缓冲区,初值为0
  ```

## 段定义伪指令

汇编程序通常包含代码段、数据段和堆栈段。

```asm
; 数据段
DATA SEGMENT
    MSG DB 'Hello World\$'
DATA ENDS

; 堆栈段
STACK SEGMENT
    DB 100 DUP(?)
STACK ENDS

; 代码段
CODE SEGMENT
    ASSUME CS:CODE, DS:DATA, SS:STACK
    
START:
    ; 初始化DS
    MOV AX, DATA
    MOV DS, AX
    
    ; 程序代码
    MOV DX, OFFSET MSG
    MOV AH, 09H
    INT 21H
    
    ; 退出程序
    MOV AH, 4CH
    INT 21H
    
CODE ENDS
END START
```

## 其他常用伪指令

- **EQU**: 定义常量
  ```asm
  COUNT EQU 100
  ```
- **ORG**: 指定偏移地址
  ```asm
  ORG 100H  ; 程序从100H开始(COM文件)
  ```
- **PROC / ENDP**: 定义子程序
''',
      ),

      Lesson(
        id: 'lesson_016',
        title: '端口输入输出',
        description: '学习IN和OUT指令,与外设交互',
        difficulty: 4,
        category: '高级主题',
        keywords: ['IN', 'OUT', '端口', 'I/O'],
        content: '''
# 端口输入输出

CPU通过I/O端口与外部设备(如键盘、显示器、定时器)通信。8086支持64K个8位端口。

## IN指令 - 从端口读

将端口的数据读入累加器(AL或AX)。

```asm
IN AL, port8     ; 从8位端口地址读取字节到AL
IN AX, port8     ; 从8位端口地址读取字到AX
IN AL, DX        ; 从DX指向的端口读取字节到AL
IN AX, DX        ; 从DX指向的端口读取字到AX
```

注意:
- 端口地址0-255可以直接指定。
- 端口地址大于255必须先存入DX寄存器。

## OUT指令 - 向端口写

将累加器(AL或AX)的数据写入端口。

```asm
OUT port8, AL    ; 将AL写入8位端口地址
OUT port8, AX    ; 将AX写入8位端口地址
OUT DX, AL       ; 将AL写入DX指向的端口
OUT DX, AX       ; 将AX写入DX指向的端口
```

## 示例: CMOS RAM操作

CMOS RAM包含系统时间等信息,通过端口70H(索引)和71H(数据)访问。

```asm
; 读取秒数(索引00H)
MOV AL, 00H
OUT 70H, AL      ; 选择索引00H
IN AL, 71H       ; 读取数据
; AL现在包含秒数(BCD码)
```

## 示例: 扬声器发声

PC扬声器通过端口61H控制。

```asm
IN AL, 61H       ; 读取当前状态
OR AL, 03H       ; 设置位0和1为1(开启扬声器和定时器门)
OUT 61H, AL      ; 写入状态,开启发声

; 延时...

AND AL, 0FCH     ; 清除位0和1
OUT 61H, AL      ; 关闭发声
```
''',
      ),
    ];
  }

  /// 获取课程分类列表
  static List<String> getCategories() {
    return ['基础知识', '基本指令', '控制流程', '高级主题'];
  }
}
