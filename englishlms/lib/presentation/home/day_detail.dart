import 'package:englishlms/presentation/home/app_colors.dart';
import 'package:flutter/material.dart';
import '../../core/services/local_storage_service.dart';
import '../lesson/lesson_screen.dart';
import '../lesson/test_screen.dart';
import 'home_screen.dart';

class DayDetailScreen extends StatefulWidget {
  final Day day;

  const DayDetailScreen({super.key, required this.day});

  @override
  State<DayDetailScreen> createState() => _DayDetailScreenState();
}

class _DayDetailScreenState extends State<DayDetailScreen> {
  late Day day;

  @override
  void initState() {
    super.initState();
    day = widget.day;
  }

  Future<int> _getLevelId() async {
    final level = await LocalStorageService.getLevel(); // e.g., "School"
    switch (level) {
      case 'Junior':
        return 1;
      case 'School':
        return 2;
      case 'College':
        return 3;
      case 'College Foundation':
        return 4;
      default:
        // fallback: extract digits if the string contains a number
        return int.tryParse(level?.replaceAll(RegExp(r'[^0-9]'), '') ?? '1') ??
            1;
    }
  }

  Future<void> _reloadDay() async {
    final levelId = await _getLevelId();
    final completedLessons = await LocalStorageService.getCompletedLessons(
      levelId,
    );

    setState(() {
      for (int i = 0; i < day.lessons.length; i++) {
        final lesson = day.lessons[i];
        day.lessons[i] = LessonData(
          lesson.id,
          lesson.title,
          completedLessons.contains(lesson.id.toString()),
          lesson.isLocked,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final int totalLessons = day.lessons.length;
    final int done = day.lessons.where((l) => l.isCompleted).length;
    final bool isTestReady = done >= totalLessons && totalLessons > 0;

    return Scaffold(
      backgroundColor: AppColors.bgDeep,
      appBar: AppBar(
        backgroundColor: AppColors.bgDeep,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.textSecond,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Day ${day.id}",
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            _buildDaySummary(day, done),
            const SizedBox(height: 30),

            // Lessons
            ...List.generate(day.lessons.length, (index) {
              return _lessonStepCard(
                day.lessons[index],
                isLast: false,
                index: index + 1,
              );
            }),

            _buildTestSection(isTestReady),

            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildTestSection(bool isActive) {
    return IntrinsicHeight(
      child: Row(
        children: [
          Column(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isActive
                      ? AppColors.accentAmber.withOpacity(0.2)
                      : AppColors.bgDeep,
                  border: Border.all(
                    color: isActive
                        ? AppColors.accentAmber
                        : AppColors.borderSubtle,
                    width: 2,
                  ),
                ),
                child: Icon(
                  Icons.emoji_events_rounded,
                  size: 16,
                  color: isActive ? AppColors.accentAmber : AppColors.textDim,
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: GestureDetector(
              onTap: isActive
                  ? () async {
                      final levelId = await _getLevelId();
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TestScreen(
                            levelId: levelId,
                            dayId: day.id,
                            testTitle: "Final Knowledge Test",
                          ),
                        ),
                      );

                      if (result == true && mounted) {
                        Navigator.pop(context, true);
                      }
                    }
                  : null,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: isActive
                      ? LinearGradient(
                          colors: [
                            AppColors.accentAmber,
                            Colors.orange.shade700,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : null,
                  color: isActive ? null : AppColors.bgSurface.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isActive
                        ? Colors.transparent
                        : AppColors.borderSubtle,
                  ),
                  boxShadow: isActive
                      ? [
                          BoxShadow(
                            color: AppColors.accentAmber.withOpacity(0.4),
                            blurRadius: 15,
                            offset: const Offset(0, 8),
                          ),
                        ]
                      : [],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Final Knowledge Test",
                            style: TextStyle(
                              color: isActive
                                  ? Colors.white
                                  : AppColors.textDim,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            isActive
                                ? "Ready to prove your skills? Let's go!"
                                : "Complete all lessons to unlock",
                            style: TextStyle(
                              color: isActive
                                  ? Colors.white70
                                  : AppColors.textDim,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      isActive
                          ? Icons.play_circle_fill_rounded
                          : Icons.lock_rounded,
                      color: isActive ? Colors.white : AppColors.textDim,
                      size: 32,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDaySummary(Day day, int done) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.bgSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Row(
        children: [
          _buildCircularProgress(
            day.lessons.isEmpty ? 0 : done / day.lessons.length,
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Day Progress",
                  style: TextStyle(color: AppColors.textSecond, fontSize: 12),
                ),
                Text(
                  "$done of ${day.lessons.length} Completed",
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircularProgress(double percent) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 50,
          height: 50,
          child: CircularProgressIndicator(
            value: percent,
            strokeWidth: 6,
            backgroundColor: AppColors.bgDeep,
            valueColor: const AlwaysStoppedAnimation<Color>(
              AppColors.accentMint,
            ),
          ),
        ),
        Text(
          "${(percent * 100).toInt()}%",
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _lessonStepCard(
    LessonData lesson, {
    required bool isLast,
    required int index,
  }) {
    bool isCompleted = lesson.isCompleted;
    bool isLocked = lesson.isLocked;

    return GestureDetector(
      onTap: isLocked
          ? null
          : () async {
              final int levelId = await _getLevelId();

              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => LessonScreen(
                    levelId: levelId,
                    lessonId: lesson.id is int
                        ? lesson.id
                        : int.parse(lesson.id.toString()),
                    lessonTitle: lesson.title,
                  ),
                ),
              );

              // This part is crucial - it reloads the UI after returning
              if (result == true) {
                // No need to call markLessonCompleted here anymore
                // because we moved it inside LessonScreen for safety,
                // but calling reloadDay is essential.
                await _reloadDay();
              }
            },
      child: IntrinsicHeight(
        child: Row(
          children: [
            Column(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isCompleted
                        ? AppColors.accentMint
                        : (isLocked
                              ? AppColors.bgDeep
                              : AppColors.accentViolet.withOpacity(0.1)),
                    border: Border.all(
                      color: isCompleted
                          ? AppColors.accentMint
                          : (isLocked
                                ? AppColors.borderSubtle
                                : AppColors.accentViolet),
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: isCompleted
                        ? const Icon(Icons.check, size: 16, color: Colors.white)
                        : Text(
                            "$index",
                            style: TextStyle(
                              color: isLocked
                                  ? AppColors.textDim
                                  : AppColors.accentViolet,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: isCompleted
                          ? AppColors.accentMint
                          : AppColors.borderSubtle,
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.bgSurface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isLocked
                          ? Colors.transparent
                          : AppColors.borderSubtle,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              lesson.title,
                              style: TextStyle(
                                color: isLocked
                                    ? AppColors.textDim
                                    : AppColors.textPrimary,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              "Learn the fundamentals of this topic.",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: AppColors.textSecond,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        isLocked
                            ? Icons.lock_outline_rounded
                            : Icons.arrow_forward_ios_rounded,
                        size: 16,
                        color: isLocked
                            ? AppColors.textDim
                            : AppColors.textSecond,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
