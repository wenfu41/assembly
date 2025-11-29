/// 每日挑战模型
class Challenge {
  final String id;
  final String title;
  final String description;
  final String code; // 需要完成的代码
  final String expectedOutput; // 期望输出
  final int level; // 关卡等级
  final int reward; // 奖励积分
  final DateTime date; // 挑战日期

  Challenge({
    required this.id,
    required this.title,
    required this.description,
    required this.code,
    required this.expectedOutput,
    required this.level,
    required this.reward,
    required this.date,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'code': code,
      'expectedOutput': expectedOutput,
      'level': level,
      'reward': reward,
      'date': date.toIso8601String(),
    };
  }

  factory Challenge.fromJson(Map<String, dynamic> json) {
    return Challenge(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      code: json['code'],
      expectedOutput: json['expectedOutput'],
      level: json['level'],
      reward: json['reward'],
      date: DateTime.parse(json['date']),
    );
  }
}
