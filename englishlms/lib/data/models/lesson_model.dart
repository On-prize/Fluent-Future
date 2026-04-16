import 'question_model.dart';

class LessonModel {
  final String lessonId;
  final String title;
  final String? description;
  final List<QuestionModel> questions;

  LessonModel({
    required this.lessonId,
    required this.title,
    this.description,
    required this.questions,
  });

  factory LessonModel.fromJson(Map<String, dynamic> json) {
    return LessonModel(
      lessonId: json['lessonId'].toString(),
      title: json['title'] ?? '',
      description: json['description'],
      questions: (json['questions'] as List? ?? [])
          .map((q) => QuestionModel.fromJson(q))
          .toList(),
    );
  }
}

class DayModel {
  final int dayId;
  final String title;
  final List<LessonModel> lessons;
  final LessonModel? test;

  DayModel({
    required this.dayId,
    required this.title,
    required this.lessons,
    this.test,
  });

  factory DayModel.fromJson(Map<String, dynamic> json) {
    return DayModel(
      dayId: json['dayId'] ?? json['day'] ?? 0,
      title: json['title'] ?? "Day \${json['day'] ?? ''}",
      lessons: (json['lessons'] as List? ?? [])
          .map((l) => LessonModel.fromJson(l))
          .toList(),
      test: json['test'] != null ? LessonModel.fromJson(json['test']) : null,
    );
  }
}
