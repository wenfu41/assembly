/// 练习题模型
class Exercise {
  final String id;
  final String lessonId; // 关联的课程ID
  final String question;
  final String type; // 题型: choice(选择题), code(编程题), fill(填空题)
  final List<String>? options; // 选择题选项
  final String answer;
  final String explanation; // 答案解析
  final int points; // 分值

  Exercise({
    required this.id,
    required this.lessonId,
    required this.question,
    required this.type,
    this.options,
    required this.answer,
    required this.explanation,
    required this.points,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'lessonId': lessonId,
      'question': question,
      'type': type,
      'options': options,
      'answer': answer,
      'explanation': explanation,
      'points': points,
    };
  }

  factory Exercise.fromJson(Map<String, dynamic> json) {
    return Exercise(
      id: json['id'],
      lessonId: json['lessonId'],
      question: json['question'],
      type: json['type'],
      options: json['options'] != null
          ? List<String>.from(json['options'])
          : null,
      answer: json['answer'],
      explanation: json['explanation'],
      points: json['points'],
    );
  }
}
