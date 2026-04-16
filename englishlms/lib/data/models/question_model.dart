class QuestionModel {
  final int id;
  final String type;
  final String question;
  final List<dynamic> options;
  final Map<String, dynamic>? data;

  QuestionModel({
    required this.id,
    required this.type,
    required this.question,
    required this.options,
    this.data,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id'] ?? 0,
      type: json['type'] ?? '',
      question: json['question'] ?? '',
      options: List<dynamic>.from(json['options'] ?? []),
      data: json['data'] as Map<String, dynamic>?,
    );
  }
}
