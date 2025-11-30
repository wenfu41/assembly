# assembly_language

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

---

# 汇编语言学习 - Assembly Language Learning App

一个功能完整的汇编语言学习Android应用,基于Flutter开发,专注于8086汇编语言教学。

## 📱 项目简介

这是一款专为汇编语言初学者设计的移动学习应用,提供系统化的课程体系、丰富的练习题库、每日挑战任务以及功能完整的汇编模拟器。通过游戏化的学习方式,让枯燥的汇编语言学习变得有趣且高效。

## ✨ 核心功能

### 1. 📚 系统化课程
- **12个精心设计的课程**,涵盖从基础到高级的所有知识点
- **四大学习模块**:
  - 基础知识:汇编语言简介、寄存器详解
  - 基本指令:MOV、算术运算、逻辑运算、位移操作
  - 控制流程:比较跳转、循环结构
  - 高级主题:栈操作、子程序调用、字符串操作、中断处理
- **难度分级**:从入门到专家,循序渐进
- **Markdown格式**:支持代码高亮,阅读体验优秀

### 2. 💪 练习题库
- **18道精选练习题**,覆盖所有课程知识点
- **多种题型**:
  - 选择题:巩固理论知识
  - 填空题:强化实践能力
- **即时反馈**:答题后立即显示结果和详细解析
- **积分系统**:完成练习获得积分奖励
- **进度追踪**:自动记录学习进度

### 3. 🎯 每日挑战
- **15个编程挑战**,从简单到复杂
- **难度等级**:1-4级,适合不同水平的学习者
- **实战编程**:在模拟器中编写代码完成挑战
- **丰厚奖励**:完成挑战获得50-200积分
- **挑战类型**:
  - 基础运算:加法、交换、最大值
  - 算法实现:阶乘、斐波那契、最大公约数
  - 位操作:位计数、位设置、奇偶判断

### 4. 🖥️ 汇编模拟器
- **完整的8086模拟器**,支持实时代码执行
- **支持的指令**:
  - 数据传送:MOV
  - 算术运算:ADD, SUB, INC, DEC, MUL, DIV
  - 逻辑运算:AND, OR, XOR
  - 比较指令:CMP
  - 调试指令:PRINT(自定义)
- **可视化显示**:
  - 寄存器状态(AX, BX, CX, DX)
  - 标志位状态(ZF, SF, CF, OF)
  - 程序输出
- **代码示例**:内置多个示例程序
- **错误提示**:详细的错误信息帮助调试

### 5. 📊 学习统计
- **学习天数**:连续学习天数统计
- **总积分**:累计获得的积分
- **完成进度**:
  - 课程完成百分比
  - 练习完成百分比
  - 挑战完成百分比
- **数据持久化**:使用SQLite本地存储

## 🎨 界面设计

- **Material Design 3**:现代化的UI设计
- **精美动画**:流畅的页面切换和元素动画
- **渐变配色**:视觉效果出色
- **深色模式**:支持浅色和深色主题
- **响应式布局**:适配不同屏幕尺寸

## 🛠️ 技术栈

### 核心框架
- **Flutter 3.35.6**:跨平台移动应用开发框架
- **Dart**:编程语言

### 状态管理
- **Provider 6.1.1**:轻量级状态管理解决方案

### 本地存储
- **SQLite 2.3.0**:结构化数据存储
- **SharedPreferences 2.2.2**:键值对存储
- **PathProvider 2.1.1**:文件路径管理

### UI组件
- **GoogleFonts 6.1.0**:优质字体支持
- **FlutterMarkdown**:Markdown渲染
- **FlutterHighlight 0.7.0**:代码语法高亮
- **Animations 2.0.11**:高级动画效果
- **FlutterStaggeredAnimations 1.1.1**:交错动画
- **FlChart 0.66.0**:图表组件

### 工具库
- **Intl 0.19.0**:国际化和日期格式化

## 📦 项目结构

```
lib/
├── main.dart                 # 应用入口
├── models/                   # 数据模型
│   ├── lesson.dart          # 课程模型
│   ├── exercise.dart        # 练习题模型
│   ├── challenge.dart       # 挑战模型
│   └── user_progress.dart   # 用户进度模型
├── providers/               # 状态管理
│   └── learning_provider.dart
├── screens/                 # 页面
│   ├── main_screen.dart    # 主屏幕(底部导航)
│   ├── home_page.dart      # 首页
│   ├── lessons_page.dart   # 课程列表
│   ├── lesson_detail_page.dart  # 课程详情
│   ├── exercises_page.dart # 练习题页面
│   ├── simulator_page.dart # 模拟器页面
│   └── challenge_page.dart # 挑战页面
├── widgets/                # 自定义组件
│   ├── lesson_card.dart    # 课程卡片
│   ├── stat_card.dart      # 统计卡片
│   └── challenge_banner.dart  # 挑战横幅
├── services/               # 业务逻辑
│   ├── assembly_simulator.dart  # 汇编模拟器
│   ├── database_service.dart    # 数据库服务
│   └── storage_service.dart     # 存储服务
├── utils/                  # 工具类
│   ├── app_theme.dart      # 主题配置
│   └── code_highlighter.dart    # 代码高亮
└── data/                   # 静态数据
    ├── lessons_data.dart   # 课程数据
    ├── exercises_data.dart # 练习题数据
    └── challenges_data.dart # 挑战数据
```

## 🚀 安装和运行

### 环境要求
- Flutter SDK 3.35.6 或更高版本
- Dart SDK 3.9.2 或更高版本
- Android Studio 或 VS Code
- Android设备或模拟器

### 安装步骤

1. **克隆项目**
```bash
git clone <repository-url>
cd Assembly_language.bak
```

2. **安装依赖**
```bash
flutter pub get
```

3. **运行应用**
```bash
# 连接Android设备或启动模拟器
flutter devices

# 运行应用
flutter run
```

4. **构建APK**
```bash
# Debug版本
flutter build apk --debug

# Release版本
flutter build apk --release
```

## 📖 使用指南

### 学习路线

1. **从基础开始**
   - 先学习"汇编语言简介"和"寄存器详解"
   - 了解基本概念和术语

2. **掌握基本指令**
   - 学习MOV、ADD、SUB等基本指令
   - 在模拟器中实践每个指令

3. **完成配套练习**
   - 每学完一个课程,立即完成相关练习
   - 巩固所学知识

4. **挑战自我**
   - 尝试每日挑战
   - 从简单挑战开始,逐步提高难度

5. **深入高级主题**
   - 学习栈操作、子程序等高级内容
   - 理解汇编语言的实际应用

### 模拟器使用技巧

1. **基本操作**
   - 在代码编辑器中输入汇编代码
   - 点击"运行代码"按钮执行
   - 查看寄存器状态和输出结果

2. **调试技巧**
   - 使用PRINT指令输出中间结果
   - 观察标志位的变化
   - 逐步验证程序逻辑

3. **示例程序**
   - 点击右上角菜单查看示例
   - 学习常见编程模式

## 🎓 学习内容概览

### 基础知识模块
- 汇编语言的特点和应用
- 8086处理器架构
- 寄存器的分类和用途
- 标志位的含义

### 基本指令模块
- 数据传送指令(MOV)
- 算术运算指令(ADD, SUB, MUL, DIV)
- 逻辑运算指令(AND, OR, XOR, NOT)
- 位移操作指令(SHL, SHR, ROL, ROR)

### 控制流程模块
- 比较指令(CMP)
- 条件跳转(JE, JNE, JG, JL等)
- 循环结构(LOOP)
- 程序流程控制

### 高级主题模块
- 栈的概念和操作(PUSH, POP)
- 子程序调用(CALL, RET)
- 字符串操作(MOVSB, CMPSB等)
- 中断处理(INT)

## 🔧 开发说明

### 添加新课程

编辑 `lib/data/lessons_data.dart`:

```dart
Lesson(
  id: 'lesson_xxx',
  title: '课程标题',
  description: '课程描述',
  difficulty: 1-5,
  category: '分类',
  keywords: ['关键词1', '关键词2'],
  content: '''
  Markdown格式的课程内容
  ''',
),
```

### 添加新练习题

编辑 `lib/data/exercises_data.dart`:

```dart
Exercise(
  id: 'ex_xxx',
  lessonId: 'lesson_xxx',
  question: '题目',
  type: 'choice' or 'fill',
  options: ['选项1', '选项2'],  // 仅选择题需要
  answer: '正确答案',
  explanation: '解析',
  points: 10,
),
```

### 扩展模拟器功能

在 `lib/services/assembly_simulator.dart` 中添加新指令:

```dart
void _executeNewInstruction(List<String> parts) {
  // 实现指令逻辑
}
```

## 📝 待优化功能

- [ ] 添加更多课程内容
- [ ] 支持更多汇编指令
- [ ] 添加代码保存功能
- [ ] 实现学习排行榜
- [ ] 添加社区分享功能
- [ ] 支持多种汇编语法
- [ ] 添加语音讲解
- [ ] 实现AR可视化

## 🔄 更新日志

### v2.0.0 (当前版本)
- **UI 全新升级**: 采用现代科技蓝紫配色，全面引入 Material 3 设计规范
- **首页重构**: 新增仪表盘视图，Sliver 滚动布局，视觉体验大幅提升
- **模拟器优化**: 代码编辑器和结果展示区样式现代化，操作更流畅
- **组件优化**: 课程卡片、挑战横幅等核心组件视觉升级
- 新增独立"练习中心"页面，提供课程专项练习和随机快速测试
- 修复模拟器寄存器显示可能导致的崩溃问题
- 模拟器结果区域添加清除按钮
- 完善所有页面的导航逻辑


## 🤝 贡献指南

欢迎提交问题和拉取请求!

1. Fork 本项目
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启拉取请求

## 📄 许可证

本项目采用 MIT 许可证 - 详见 LICENSE 文件

## 👨‍💻 作者

开发者:您的名字

## 🙏 致谢

- Flutter团队提供优秀的开发框架
- 所有开源库的贡献者
- 汇编语言教学社区的支持

## 📞 联系方式

如有问题或建议,请通过以下方式联系:
- 提交 Issue
- 发送邮件

---

**让汇编语言学习变得简单有趣!** 🚀

