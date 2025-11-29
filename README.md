# 汇编语言学习 App

一个基于Flutter开发的交互式汇编语言学习应用，专注于8086处理器的汇编语言教学和实践。

## 📱 应用功能

### 🎯 核心学习功能
- **系统化课程体系** - 从基础到高级的6个完整课程模块
  - 汇编语言简介
  - 寄存器详解
  - MOV指令 - 数据传送
  - 算术运算指令
  - 逻辑运算指令
  - 比较和跳转指令

- **交互式学习体验** - 结合理论学习和实践操作
- **进度跟踪系统** - 实时记录学习状态和成绩
- **个性化学习路径** - 根据进度推荐适合的课程

### 💻 8086汇编模拟器
- **完整的指令支持** - MOV, ADD, SUB, INC, DEC, MUL, DIV, AND, OR, XOR, CMP等
- **实时寄存器监控** - AX, BX, CX, DX, SI, DI, BP, SP等
- **标志位状态显示** - ZF, SF, CF, OF等状态实时更新
- **代码编辑和调试** - 语法高亮、错误提示、断点调试
- **示例代码库** - 内置4个学习示例，方便入门学习

### 📝 练习系统
- **多种题型支持**
  - 选择题 - 概念理解和知识记忆
  - 编程题 - 实际编程能力训练
  - 填空题 - 关键知识点掌握测试
- **即时反馈机制** - 答案验证、解析说明、积分奖励
- **进度统计** - 完成率、正确率、学习时间等

### 🏆 挑战和成就系统
- **每日挑战** - 根据等级随机生成的编程挑战
- **成就徽章** - 初学者、勤奋学习、练习达人、挑战王者、积分大师
- **积分奖励** - 完成课程、练习、挑战获得积分
- **连续学习** - 鼓励持续学习，记录连续天数

### 👤 个人中心
- **学习数据可视化** - 课程、练习、挑战完成进度图表
- **详细统计报告** - 总积分、完成数量、学习时长等
- **数据导出功能** - 支持学习数据备份和导出
- **个性化设置** - 主题切换、通知偏好等

## 🛠 技术架构

### 核心技术栈
```
Flutter SDK: ^3.9.2
状态管理: Provider ^6.1.1
本地存储:
  - SQLite (sqflite ^2.3.0) - 用户进度和练习记录
  - SharedPreferences ^2.2.2 - 用户配置和临时数据
UI框架: Material Design 3 + 自定义主题
```

### 项目结构
```
lib/
├── models/              # 数据模型
│   ├── lesson.dart        # 课程模型
│   ├── exercise.dart      # 练习题模型
│   ├── challenge.dart    # 挑战模型
│   └── user_progress.dart # 用户进度模型
├── providers/           # 状态管理
│   └── learning_provider.dart # 学习进度状态管理
├── services/           # 服务层
│   ├── database_service.dart    # SQLite数据库服务
│   ├── storage_service.dart   # SharedPreferences存储服务
│   └── assembly_simulator.dart # 汇编模拟器核心
├── screens/            # 页面组件
│   ├── home_page.dart         # 首页
│   ├── lesson_detail_page.dart  # 课程详情页
│   ├── exercise_page.dart      # 练习页面
│   ├── challenge_page.dart    # 挑战页面
│   ├── simulator_page.dart    # 模拟器页面
│   └── profile_page.dart      # 个人资料页
├── widgets/            # 可复用组件
│   ├── stat_card.dart        # 统计卡片组件
│   ├── lesson_card.dart      # 课程卡片组件
│   └── challenge_banner.dart # 挑战横幅组件
├── utils/              # 工具类
│   └── app_theme.dart       # 主题配置
└── data/               # 数据文件
    ├── lessons_data.dart    # 课程数据
    ├── exercises_data.dart  # 练习题数据
    └── challenges_data.dart # 挑战数据
```

## 🎨 设计特色

### 主题系统
- **双主题支持** - 亮色/暗色主题自动切换
- **统一设计语言** - Material Design 3规范
- **自定义色彩系统** - 主色紫色、强调色绿色、警告色红色
- **渐变效果** - 卡片背景、按钮等使用渐变提升视觉效果

### 动画效果
- **页面转场动画** - 淡入淡出、滑动等流畅转场
- **列表错列动画** - 使用flutter_staggered_animations
- **加载状态动画** - 优雅的加载指示器
- **交互反馈动画** - 按钮点击、卡片悬停等微交互

### 响应式设计
- **适配多种屏幕** - 手机、平板等不同尺寸适配
- **可滚动布局** - 长内容区域支持滚动
- **灵活的组件布局** - Expanded、Flexible等弹性布局

## 📊 数据管理

### 数据库设计
```sql
-- 用户进度表
CREATE TABLE user_progress (
  userId TEXT PRIMARY KEY,
  completedLessons TEXT,        -- 已完成课程ID列表
  exerciseScores TEXT,           -- 练习题得分记录
  completedChallenges TEXT,      -- 已完成挑战ID列表
  totalPoints INTEGER,           -- 总积分
  streak INTEGER,                -- 连续学习天数
  lastStudyDate TEXT           -- 最后学习日期
);

-- 练习记录表
CREATE TABLE exercise_records (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  exerciseId TEXT,
  userAnswer TEXT,
  isCorrect INTEGER,
  score INTEGER,
  timestamp TEXT
);

-- 挑战记录表
CREATE TABLE challenge_records (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  challengeId TEXT,
  completed INTEGER,
  score INTEGER,
  completedDate TEXT
);
```

### 数据持久化策略
- **复杂结构数据** - SQLite存储，支持复杂查询和关系数据
- **用户配置** - SharedPreferences存储轻量级配置数据
- **数据序列化** - JSON格式存储复杂数据结构
- **事务处理** - 保证数据一致性

## 🚀 性能优化

### 内存管理
- **图片缓存** - 本地图片资源缓存机制
- **组件复用** - const构造函数减少重新创建
- **懒加载** - 大列表使用ListView.builder按需加载
- **资源释放** - 及时释放不需要的资源

### 性能指标
- **应用启动时间** < 1秒
- **页面转场时间** < 300ms
- **列表滚动性能** - 60fps流畅滚动
- **内存占用** - 合理的内存使用，避免内存泄漏

## 📦 安装和运行

### 环境要求
- Flutter SDK 3.9.2+
- Dart SDK 3.0+
- Android API 21+ (Android 5.0+)
- iOS 11.0+

### 安装步骤
```bash
# 克隆项目
git clone [项目地址]

# 进入项目目录
cd Assembly_language

# 安装依赖
flutter pub get

# 清理缓存
flutter clean

# 运行应用
flutter run

# 构建发布版本
flutter build apk --release
flutter build ios --release
```

### 开发环境配置
```bash
# 检查Flutter环境
flutter doctor

# 获取依赖
flutter pub upgrade

# 清理缓存
flutter clean

# 运行测试
flutter test
```

## 🧪 测试

### 单元测试
- **模型层测试** - Lesson, Exercise, Challenge, UserProgress
- **服务层测试** - DatabaseService, StorageService
- **状态管理测试** - LearningProvider状态变更测试

### 集成测试
- **页面跳转测试** - 路由导航和参数传递
- **数据流测试** - 状态管理和UI同步
- **模拟器功能测试** - 汇编指令执行和结果验证

### 用户测试
- **界面一致性测试** - 不同设备和分辨率适配
- **性能基准测试** - 启动时间、响应速度等
- **可用性测试** - 用户操作流程和交互体验

## 📈 项目特色

### 教育价值
- **系统化学习路径** - 从基础概念到高级应用的完整学习体系
- **理论与实践结合** - 通过模拟器即时验证学习效果
- **个性化学习体验** - 根据用户进度调整学习内容
- **激励机制完善** - 积分、成就、连续学习等多维度激励

### 技术亮点
- **完整的汇编模拟器** - 真实的8086处理器行为模拟
- **现代化Flutter架构** - 状态管理、路由管理、组件化设计
- **优秀的用户体验** - Material Design 3、流畅动画、响应式布局
- **可靠的数据管理** - SQLite持久化、事务处理、数据一致性

### 扩展性设计
- **模块化架构** - 易于添加新课程和功能模块
- **配置化数据** - 课程内容、练习题等数据可配置化
- **插件化设计** - 支持未来扩展更多汇编指令集
- **国际化支持** - 多语言界面支持预留

## 🔮 未来规划

### 短期目标
- [ ] 添加更多汇编指令支持 (JMP, CALL, RET等)
- [ ] 增强代码调试功能 (断点、单步执行)
- [ ] 添加课程分享功能
- [ ] 优化模拟器性能和稳定性

### 长期目标
- [ ] 支持多种处理器架构 (ARM, MIPS等)
- [ ] 增加在线课程和同步功能
- [ ] 添加学习社区和讨论功能
- [ ] 开发Web版本和桌面版应用

## 🤝 贡献指南

### 代码规范
- 遵循Dart和Flutter官方代码规范
- 使用有意义的变量和函数命名
- 添加适当的代码注释和文档
- 保持代码整洁和可读性

### 提交流程
1. Fork项目到个人仓库
2. 创建功能分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 创建Pull Request

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情

## 👥 开发团队

- **架构设计** - 采用MVVM模式，Provider状态管理
- **前端开发** - Flutter + Material Design 3
- **数据层** - SQLite + SharedPreferences混合存储策略
- **测试策略** - 单元测试 + 集成测试 + 用户测试

---

## 📱 应用安装

### 最新更新
- ✅ 修复了路由参数传递问题
- ✅ 修复了StorageService空指针异常
- ✅ 修复了XML文件解析错误
- ✅ 添加了缺失的字符串资源
- ✅ **更新了应用图标为用户提供的05.png图片**
- ✅ 扩展了课程内容和练习题

### 安装说明
1. 确保Android设备已开启USB调试
2. 使用以下命令安装APK：
   ```bash
   adb install -r build/app/outputs/flutter-apk/app-debug.apk
   ```

### 图标更新
应用图标已更新为用户提供的05.png图片，支持以下分辨率：
- mdpi: 48x48
- hdpi: 72x72
- xhdpi: 96x96
- xxhdpi: 144x144
- xxxhdpi: 192x192

---

🚀 **开始你的汇编语言学习之旅！**

从基础概念开始，通过实践操作，逐步掌握8086汇编语言的精髓。让这个应用成为你学习底层编程的得力助手。

⭐ **如果这个项目对你有帮助，请给个Star支持一下！**