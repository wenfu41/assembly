/// 课程模型
class Lesson {
  final String id;
  final String title;
  final String description;
  final String content;
  final int difficulty; // 1-5 难度等级
  final List<String> keywords;
  final String category; // 分类: 基础、寄存器、指令等

  Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.difficulty,
    required this.keywords,
    required this.category,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'content': content,
      'difficulty': difficulty,
      'keywords': keywords,
      'category': category,
    };
  }

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      content: json['content'],
      difficulty: json['difficulty'],
      keywords: List<String>.from(json['keywords']),
      category: json['category'],
    );
  }
}
