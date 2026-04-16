import 'package:flutter/material.dart';

import '../lesson/lesson_screen.dart';
import 'app_colors.dart';
import 'home_screen.dart';

class SnakeLessonPath extends StatelessWidget {
  final Day day;

  const SnakeLessonPath({super.key, required this.day});

  @override
  Widget build(BuildContext context) {
    final lessons = day.lessons;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(lessons.length, (index) {
        final lesson = lessons[index];
        final isLeft = index % 2 == 0;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Align(
                alignment:
                isLeft ? Alignment.centerLeft : Alignment.centerRight,
                child: _LessonNode(
                  lesson: lesson,
                  dayId: day.id,
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
class _LessonNode extends StatelessWidget {
  final LessonData lesson;
  final int dayId;

  const _LessonNode({
    required this.lesson,
    required this.dayId,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: lesson.isLocked
          ? null
          : () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => LessonScreen(
              levelId: dayId,
              lessonId: int.parse(lesson.id as String),
              lessonTitle: lesson.title,
            ),
          ),
        );
      },
      child: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 75,
            height: 75,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: lesson.isCompleted
                  ? AppColors.accentMint
                  : lesson.isLocked
                  ? AppColors.textDim
                  : AppColors.accentViolet,
              boxShadow: lesson.isLocked
                  ? []
                  : [
                BoxShadow(
                  color: AppColors.accentViolet
                      .withValues(alpha: 0.5),
                  blurRadius: 15,
                  spreadRadius: 2,
                )
              ],
            ),
            child: Center(
              child: lesson.isCompleted
                  ? const Icon(Icons.check, color: Colors.white)
                  : lesson.isLocked
                  ? const Icon(Icons.lock, color: Colors.white)
                  : const Icon(Icons.play_arrow, color: Colors.white),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: 80,
            child: Text(
              lesson.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: lesson.isLocked
                    ? AppColors.textDim
                    : AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}