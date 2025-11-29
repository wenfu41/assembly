import '../models/lesson.dart';

/// 更完整的汇编语言课程数据
class LessonsDataNew {
  static List<Lesson> getLessons() {
    return [
      // 基础知识
      Lesson(
        id: 'lesson_001',
        title: '汇编语言基础',
        description: '全面了解汇编语言的概念、特点、开发环境及基本语法结构，包含完整的学习内容和实际示例代码',
        difficulty: 1,
        category: '基础知识',
        keywords: ['汇编', '机器语言', '低级语言', 'CPU架构', '寄存器'],
        content: '''
# 汇编语言基础

## 1. 什么是汇编语言？

汇编语言(Assembly Language)是一种**低级编程语言**，它使用**助记符(Mnemonics)**来表示机器指令。每一条汇编指令几乎都对应一条机器指令。

### 汇编语言的特点

**✅ 优点：**
- **执行效率极高**: 直接控制CPU硬件，无中间层转换
- **代码体积最小**: 接近机器码，内存占用少
- **硬件控制力强**: 可以精确控制每一个CPU操作
- **实时性好**: 适用于实时系统和嵌入式开发
- **学习计算机原理**: 深入理解计算机工作原理

**❌ 缺点：**
- **可移植性差**: 不同CPU架构需要不同汇编代码
- **开发复杂**: 需要深入了解硬件架构
- **调试困难**: 错误定位和修复难度大
- **开发周期长**: 相比高级语言开发效率低

### 应用领域

🎯 **系统级开发:**
- 操作系统内核开发
- 设备驱动程序
- 嵌入式系统开发
- Bootloader开发

⚡ **性能优化应用:**
- 游戏引擎核心算法
- 音视频编解码
- 数据压缩算法
- 加密解密算法

🔧 **底层工具:**
- 逆向工程项目
- 安全漏洞分析
- 固件开发

## 2. 8086处理器架构

### CPU寄存器结构

**通用寄存器(16位):**
- **AX (累加器)**: 算术运算主寄存器，分为AH(高8位)和AL(低8位)
- **BX (基址寄存器)**: 内存寻址基址，分为BH和BL
- **CX (计数器)**: 循环和串操作计数，分为CH和CL
- **DX (数据寄存器)**: I/O操作和乘除法，分为DH和DL

**段寄存器:**
- **CS (代码段)**: 存储代码段地址
- **DS (数据段)**: 存储数据段地址
- **SS (栈段)**: 存储栈段地址
- **ES (附加段)**: 存储额外数据段地址

**指针寄存器:**
- **SP (栈指针)**: 指向栈顶位置
- **BP (基址指针)**: 访问栈中的数据

**索引寄存器:**
- **SI (源索引)**: 字符串操作源地址
- **DI (目的索引)**: 字符串操作目的地址
- **IP (指令指针)**: 指向下一条要执行的指令

### 内存寻址方式

8086支持多种内存寻址方式：

1. **立即寻址**: `MOV AX, 1234H` - 直接操作数
2. **直接寻址**: `MOV AX, [1234H]` - 直接内存地址
3. **寄存器寻址**: `MOV AX, BX` - 寄存器间接寻址
4. **寄存器相对**: `MOV AX, [BX+10H]` - 基址加偏移
5. **基址变址**: `MOV AX, [BX+SI]` - 基址加索引
6. **基址变址相对**: `MOV AX, [BX+SI+10H]` - 最灵活的寻址方式

### 标志寄存器(Flags)

- **ZF (零标志)**: 运算结果为0时置1
- **SF (符号标志)**: 运算结果为负时置1
- **CF (进位标志)**: 运算有进位时置1
- **OF (溢出标志)**: 运算溢出时置1
- **AF (辅助进位)**: BCD码运算辅助进位
- **PF (奇偶标志)**: 结果中1的个数为偶数时置1

## 3. 开发环境搭建

### Windows环境

**🔧 必需软件:**
- **MASM (Microsoft Macro Assembler)**: 微软官方汇编器
- **Visual Studio**: 集成开发环境
- **DOSBox**: DOS模拟器
- **DEBUG**: DOS调试工具

**📝 安装步骤:**
```bash
# 1. 安装DOSBox
choco install dosbox

# 2. 下载MASM
# 从微软官网或Visual Studio组件中获取

# 3. 设置环境变量
PATH=%PATH%;C:\\MASM\\bin
```

### Linux环境

**🔧 必需软件:**
- **NASM (Netwide Assembler)**: 跨平台开源汇编器
- **DOSBox**: DOS模拟器
- **GDB**: 调试工具

**📝 安装步骤:**
```bash
# Ubuntu/Debian
sudo apt-get update
sudo apt-get install nasm dosbox

# CentOS/RHEL
sudo yum install nasm dosbox

# 编译汇编代码
nasm -f bin -o program.com program.asm

# 在DOSBox中运行
dosbox program.com
```

## 4. 第一个汇编程序

### Hello World程序详解

```asm
; hello.asm - 第一个汇编程序
section .data                   ; 数据段开始
    hello_msg db 'Hello World!', 0    ; 定义字符串(以0结尾)
    msg_len equ $ - hello_msg            ; 计算字符串长度

section .text                   ; 代码段开始
    global _start                   ; 声明全局标号

_start:                             ; 程序入口点
    ; 设置DOS中断功能
    mov ah, 0x0E                 ; AH=0x0E = 显示字符串功能
    mov al, 1                      ; AL=1 = 文本模式

    ; 加载字符串地址
    lea dx, [hello_msg]           ; DX = hello_msg的地址

    ; 调用DOS中断
    int 0x21                       ; 调用DOS中断21h

    ; 程序退出
    mov ah, 0x4C                 ; AH=0x4C = 程序退出功能
    mov al, 0                      ; AL=0 = 正常退出
    int 0x21                       ; 再次调用DOS中断21h
```

### 程序解析

**第1步: 数据段定义**
- `section .data`: 定义数据段，存放变量和常量
- `hello_msg db 'Hello World!', 0`: 定义字符串，db表示字节，0表示字符串结束
- `msg_len equ $ - hello_msg`: 计算字符串长度，equ表示常量

**第2步: 代码段开始**
- `section .text`: 定义代码段，存放指令
- `global _start`: 声明程序入口点为全局符号

**第3步: 显示字符串**
- `mov ah, 0x0E`: 设置DOS功能号为显示字符串
- `mov al, 1`: 设置显示模式为文本模式
- `lea dx, [hello_msg]`: 加载字符串有效地址到DX寄存器
- `int 0x21`: 调用DOS系统中断服务

**第4步: 程序退出**
- `mov ah, 0x4C`: 设置DOS功能号为程序退出
- `mov al, 0`: 设置退出码为0(正常退出)
- `int 0x21`: 再次调用DOS中断

## 5. 汇编指令基础语法

### 基本指令格式
```asm
[label:] [mnemonic] [operand1] [, [operand2] [, operand3] [; comment]
```

### 数据传送指令

**MOV - 数据传送**
```asm
; 立即数到寄存器
MOV AX, 100                    ; AX = 100
MOV BX, 0xFF                 ; BX = 255

; 寄存器到寄存器
MOV CX, AX                     ; CX = AX的值
MOV DX, BX                     ; DX = BX的值

; 内存操作
MOV AX, [1234H]               ; AX = 内存地址1234H的内容
MOV [1234H], AX                ; 内存地址1234H = AX的值
```

**LEA - 有效地址传送**
```asm
; 加载有效地址
LEA SI, [buffer]             ; SI = buffer的地址
LEA DI, [array]              ; DI = array的地址
```

### XCHG - 交换指令
```asm
; 交换两个寄存器
XCHG AX, BX                    ; AX和BX的值互换
XCHG SI, DI                    ; SI和DI的值互换
```

## 6. 调试技巧

### DOSBox调试命令

```bash
# 启动调试模式
dosbox -debug program.com

# 常用调试命令
T 10           ; 跟踪执行10条指令
G 100           ; 跳转到地址100
D 100 200       ; 显示内存100-200的内容
R AX            ; 显示AX寄存器值
```

### 调试最佳实践

1. **注释清晰**: 为每个代码块添加说明注释
2. **变量命名**: 使用有意义的标号名称
3. **分步调试**: 一次跟踪几条指令
4. **检查标志**: 注意ZF、CF、SF等标志变化
5. **内存检查**: 确认内存访问地址正确

## 7. 学习建议

**📚 学习路径:**
1. **掌握基础**: 寄存器、内存、基本指令
2. **学习算术**: 加减乘除运算指令
3. **理解逻辑**: AND、OR、XOR、NOT等
4. **掌握流程**: 跳转、循环、子程序
5. **实践项目**: 完整的小程序开发

**💡 实践建议:**
- 从简单程序开始，逐步增加复杂度
- 多写注释，养成良好的代码习惯
- 使用调试器跟踪指令执行过程
- 理解每条指令的机器级操作

**⚠️ 常见错误:**
- 忘记段寄存器初始化
- 内存寻址错误导致访问越界
- 标志位使用不当
- 栈操作不平衡导致程序崩溃

---

现在你已经掌握了汇编语言的基础知识！

**下一步**: 让我们学习具体的数据传送指令和算术运算指令。

**实践练习**: 尝试修改Hello World程序，显示不同的消息内容。
''',
      ),