import 'package:englishlms/presentation/home/custom_bottom_nav.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'profile_card.dart';

import '../../core/services/local_storage_service.dart';
import '../../data/repositories/lesson_repository.dart';
import '../../data/models/lesson_model.dart';
import '../../data/models/question_model.dart';
import 'day_detail.dart';

class Day {
  final int id;
  final String title;
  final List<LessonData> lessons;
  final bool isDayCompleted;

  bool get isCompleted => isDayCompleted;

  Day({
    required this.id,
    required this.title,
    required this.lessons,
    this.isDayCompleted = false,
  });
}

class LessonData {
  final int id;
  final String title;
  final bool isCompleted;
  final bool isLocked;

  LessonData(this.id, this.title, this.isCompleted, this.isLocked);
}

// ------------------------------
// Main Home Screen
// ------------------------------
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  // ---------- Colour palette (simplified, but kept your original) ----------
  static const Color bgDeep = Color(0xFF0A0D14);
  static const Color bgSurface = Color(0xFF111827);
  static const Color bgElevated = Color(0xFF1A2236);
  static const Color borderSubtle = Color(0xFF1F2D45);
  static const Color accentViolet = Color(0xFF7C3AED);
  static const Color accentCyan = Color(0xFF06B6D4);
  static const Color accentMint = Color(0xFF10B981);
  static const Color accentAmber = Color(0xFFF59E0B);
  static const Color accentRose = Color(0xFFF43F5E);
  static const Color textPrimary = Color(0xFFF1F5F9);
  static const Color textSecond = Color(0xFF94A3B8);
  static const Color textDim = Color(0xFF475569);

  // ---------- Animation (optional, kept for some life) ----------
  AnimationController? _pulseController;
  Animation<double>? _pulseAnim;
  int _currentIndex = 0;

  // Cache the future to prevent re-loading on every build
  Future<List<Day>>? _daysFuture;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController!, curve: Curves.easeInOut),
    );

    // Initialize the future once
    _daysFuture = _loadDays();

    // Check for ad popup
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAndShowAd();
    });
  }

  @override
  void dispose() {
    _pulseController?.dispose();
    super.dispose();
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
        return 4; // Use a new ID for progress tracking
      default:
        return int.tryParse(level?.replaceAll(RegExp(r'[^0-9]'), '') ?? '1') ??
            1;
    }
  }

  // ---------- Load user name & level (unchanged) ----------
  Future<Map<String, dynamic>> _loadProgress() async {
    final levelId = await _getLevelId();

    final completedDays = await LocalStorageService.getCompletedDays(levelId);

    final Set<int> testCompletedDays = {};

    for (int day in completedDays) {
      final isTestDone = await LocalStorageService.isTestCompleted(
        levelId,
        day,
      );
      if (isTestDone) {
        testCompletedDays.add(day);
      }
    }

    return {
      "completedDays": completedDays,
      "testCompletedDays": testCompletedDays,
    };
  }

  Future<List<Day>> _loadDays() async {
    try {
      final level = await LocalStorageService.getLevel();
      print("HOME_SCREEN: Current stored level is '$level'");

      if (level == null) {
        print("HOME_SCREEN ERROR: Level is null, returning empty list");
        return [];
      }

      final repository = LessonRepository();
      final List<DayModel> dayModels = await repository.getLevelData(level);
      print("HOME_SCREEN: Repository returned ${dayModels.length} day models");

      final levelId = await _getLevelId();
      final completedDays = await LocalStorageService.getCompletedDays(levelId);
      final completedLessons = await LocalStorageService.getCompletedLessons(
        levelId,
      );

      // 1. Get User Profile and Plan
      final userJson = await LocalStorageService.getUserModel();
      final planId = userJson != null
          ? userJson['subscription_plan_id'] as int?
          : 1;

      // 2. Filter days based on plan
      List<DayModel> filteredModels = dayModels;
      if (planId == 1) {
        // Free Plan: limit to 7 days
        filteredModels = dayModels.take(7).toList();
        print("HOME_SCREEN: Free plan detected, limiting to 7 days");
      } else if (planId == 2) {
        // 90 Day Plan: limit to 90 days
        filteredModels = dayModels.take(90).toList();
        print("HOME_SCREEN: 90-day plan detected, limiting to 90 days");
      } else if (planId == 3) {
        // 180 Day Plan: limit to 90 days but expand to 180 days
        final baseModels = dayModels.take(90).toList();
        filteredModels = [];
        for (int i = 0; i < baseModels.length; i++) {
          final originalDay = baseModels[i];
          List<LessonModel> lessonsDay1 = [];
          List<LessonModel> lessonsDay2 = [];
          
          for (var lesson in originalDay.lessons) {
            final questions = lesson.questions;
            final half = questions.length ~/ 2;
            
            final questions1 = questions.isNotEmpty ? questions.sublist(0, half == 0 ? 1 : half) : <QuestionModel>[];
            final questions2 = questions.length > 1 ? questions.sublist(half) : questions;
            
            lessonsDay1.add(LessonModel(
              lessonId: "${lesson.lessonId}1",
              title: lesson.title,
              description: lesson.description,
              questions: questions1,
            ));
            
            lessonsDay2.add(LessonModel(
              lessonId: "${lesson.lessonId}2",
              title: lesson.title,
              description: lesson.description,
              questions: questions2,
            ));
          }
          
          filteredModels.add(DayModel(
            dayId: (i * 2) + 1,
            title: "Day ${(i * 2) + 1}",
            lessons: lessonsDay1,
            test: null, // Test moved to day 2
          ));
          
          filteredModels.add(DayModel(
            dayId: (i * 2) + 2,
            title: "Day ${(i * 2) + 2}",
            lessons: lessonsDay2,
            test: originalDay.test,
          ));
        }
        print("HOME_SCREEN: 180-day plan detected, expanded to ${filteredModels.length} days");
      }

      return filteredModels.map((dayModel) {
        final lessons = dayModel.lessons.map((l) {
          return LessonData(
            int.parse(l.lessonId),
            l.title,
            completedLessons.contains(l.lessonId),
            false,
          );
        }).toList();

        return Day(
          id: dayModel.dayId,
          title: dayModel.title,
          lessons: lessons,
          isDayCompleted: completedDays.contains(dayModel.dayId),
        );
      }).toList();
    } catch (e, stack) {
      debugPrint("HOME_SCREEN ERROR: Exception in _loadDays: $e");
      debugPrint("STACK TRACE: $stack");
      return [];
    }
  }

  // ---------- Section header (unchanged) ----------
  Widget _sectionHeader(String tag, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: accentViolet.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: accentViolet.withValues(alpha: 0.3)),
            ),
            child: Text(
              tag.toUpperCase(),
              style: const TextStyle(
                color: accentViolet,
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(
              color: textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  // ---------- Logout (unchanged) ----------
  void _handleLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: bgSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: borderSubtle),
        ),
        title: const Text(
          "Sign Out",
          style: TextStyle(color: textPrimary, fontWeight: FontWeight.w800),
        ),
        content: const Text(
          "Are you sure you want to exit your learning session?",
          style: TextStyle(color: textSecond, fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Stay", style: TextStyle(color: textDim)),
          ),
          Container(
            margin: const EdgeInsets.only(right: 8, bottom: 8),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/login',
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: accentRose.withValues(alpha: 0.15),
                foregroundColor: accentRose,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: accentRose, width: 1),
                ),
              ),
              child: const Text(
                "Logout",
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------- BUILD ----------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgDeep,
      appBar: AppBar(
        backgroundColor: bgDeep,
        elevation: 0,
        toolbarHeight: 64,
        leading: const Padding(
          padding: EdgeInsets.all(12.0),
          child: Icon(Icons.menu_rounded, color: textSecond),
        ),
        title: Column(
          children: const [
            Text(
              "Good Morning 👋",
              style: TextStyle(
                color: textSecond,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 2),
            Text(
              "Dashboard",
              style: TextStyle(
                color: textPrimary,
                fontWeight: FontWeight.w800,
                fontSize: 17,
              ),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => _handleLogout(context),
            icon: const Icon(Icons.logout_rounded, color: accentRose, size: 22),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          color: accentViolet,
          backgroundColor: bgSurface,
          onRefresh: () async {
            setState(() {
              _daysFuture = _loadDays();
            });
            await _daysFuture;
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ProfileCard(
                  bgDeep: bgDeep,
                  bgSurface: bgSurface,
                  borderSubtle: borderSubtle,
                  accentViolet: accentViolet,
                  accentCyan: accentCyan,
                  accentMint: accentMint,
                  accentAmber: accentAmber,
                  textPrimary: textPrimary,
                  textSecond: textSecond,
                  textDim: textDim,
                ),
                _sectionHeader("90 Days", "Daily Challenge"),
                FutureBuilder<List<Day>>(
                  future: _daysFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: _buildShimmerSkeleton(),
                      );
                    }
                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return const Center(child: Text("No days available"));
                    }

                    final days = snapshot.data!;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: _buildSnakeDayGrid(days),
                    );
                  },
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: null,
    );
  }

  Widget _buildSnakeDayGrid(List<Day> days) {
    const int itemsPerRow = 3;
    final List<Widget> rows = [];

    for (int i = 0; i < days.length; i += itemsPerRow) {
      List<Day> rowItems = days.skip(i).take(itemsPerRow).toList();
      final rowIndex = i ~/ itemsPerRow;
      final isReversed = rowIndex % 2 == 1;

      if (isReversed) {
        rowItems = rowItems.reversed.toList();
      }

      rows.add(
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(rowItems.length * 2 - 1, (index) {
            if (index % 2 == 0) {
              final day = rowItems[index ~/ 2];

              final completedCount = day.lessons
                  .where((l) => l.isCompleted)
                  .length;

              final bool isFullyDone = day.isCompleted;

              // 🔒 LOCK LOGIC (NO UI CHANGE)
              final bool isUnlocked =
                  day.id == 1 || days[day.id - 2].isCompleted;

              final bool isLocked = !isUnlocked;

              final bool isNext = isUnlocked && !isFullyDone;

              return Expanded(
                child: _modernDayNode(
                  context,
                  day,
                  completedCount,
                  isNext,
                  isLocked,
                ),
              );
            } else {
              return Container(
                width: 60,
                height: 2,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isReversed
                        ? [accentCyan.withOpacity(0.1), accentCyan]
                        : [accentCyan, accentCyan.withOpacity(0.1)],
                  ),
                ),
              );
            }
          }),
        ),
      );

      if (i + itemsPerRow < days.length) {
        rows.add(
          Container(
            height: 30,
            margin: EdgeInsets.only(
              left: isReversed ? 40 : 0,
              right: isReversed ? 0 : 40,
            ),
            alignment: isReversed
                ? Alignment.centerLeft
                : Alignment.centerRight,
            child: Container(
              width: 2,
              height: 30,
              color: accentCyan.withOpacity(0.3),
            ),
          ),
        );
      }
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(children: rows),
    );
  }

  Widget _modernDayNode(
    BuildContext context,
    Day day,
    int completed,
    bool isNext,
    bool isLocked,
  ) {
    final bool isFullyDone = day.isCompleted;

    return InkWell(
      borderRadius: BorderRadius.circular(40),
      onTap: isLocked
          ? null
          : () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DayDetailScreen(day: day)),
              ).then((value) {
                if (value == true) {
                  setState(() {});
                }
              });
            },
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              if (isNext)
                Container(
                  width: 65,
                  height: 65,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: accentCyan.withOpacity(0.15),
                  ),
                ),
              Container(
                width: 55,
                height: 55,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isLocked
                      ? bgSurface.withOpacity(0.5)
                      : isFullyDone
                      ? accentMint
                      : bgSurface,
                  border: Border.all(
                    color: isLocked
                        ? borderSubtle
                        : isFullyDone
                        ? accentMint
                        : (isNext ? accentCyan : borderSubtle),
                    width: 2,
                  ),
                  boxShadow: isNext && !isLocked
                      ? [
                          BoxShadow(
                            color: accentCyan.withOpacity(0.2),
                            blurRadius: 10,
                          ),
                        ]
                      : [],
                ),
                child: Center(
                  child: isLocked
                      ? const Icon(Icons.lock, color: textDim, size: 18)
                      : isFullyDone
                      ? const Icon(Icons.check, color: Colors.white, size: 20)
                      : Text(
                          "${day.id}",
                          style: TextStyle(
                            color: isNext ? textPrimary : textDim,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            "Day ${day.id}",
            style: TextStyle(
              color: isLocked
                  ? textDim
                  : isNext
                  ? textPrimary
                  : textSecond,
              fontSize: 11,
              fontWeight: isNext ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(day.lessons.length, (index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 1),
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: index < completed
                      ? accentMint
                      : textDim.withOpacity(0.3),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  // ---------- Shimmer Skeleton Loader ----------
  Widget _buildShimmerSkeleton() {
    return Shimmer.fromColors(
      baseColor: bgSurface,
      highlightColor: borderSubtle.withOpacity(0.5),
      child: Column(
        children: List.generate(3, (rowIndex) {
          return Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(3, (idx) {
                  return Expanded(
                    child: Column(
                      children: [
                        Container(
                          width: 55,
                          height: 55,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: 40,
                          height: 10,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: List.generate(
                            4,
                            (i) => Container(
                              margin: const EdgeInsets.symmetric(horizontal: 1),
                              width: 4,
                              height: 4,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
              const SizedBox(height: 30),
            ],
          );
        }),
      ),
    );
  }

  // ---------- Ad Popup Logic ----------
  Future<void> _checkAndShowAd() async {
    final userJson = await LocalStorageService.getUserModel();
    final planId = userJson != null
        ? userJson['subscription_plan_id'] as int?
        : 1;

    // Only show ads to free users
    if (planId != 1) return;

    final today = DateTime.now().toIso8601String().split('T')[0]; // yyyy-mm-dd
    final lastAdDate = await LocalStorageService.getLastAdDate();

    if (lastAdDate != today) {
      if (!mounted) return;
      _showAdDialog();
      await LocalStorageService.saveLastAdDate(today);
    }
  }

  void _showAdDialog() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => Dialog(
        backgroundColor: bgSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: borderSubtle, width: 1),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: accentAmber.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.star_rounded,
                  color: accentAmber,
                  size: 40,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Unlock Your Full Potential!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "You are currently on the Free Plan. Upgrade to access all 90 days and exclusive premium lessons.",
                textAlign: TextAlign.center,
                style: TextStyle(color: textSecond, fontSize: 14, height: 1.5),
              ),
              const SizedBox(height: 24),
              _buildPlanOption(
                title: "90 Days Pro",
                price: "₹49.99",
                color: accentViolet,
                onTap: () => Navigator.pop(context),
              ),
              const SizedBox(height: 12),
              _buildPlanOption(
                title: "180 Days Mastery",
                price: "₹89.99",
                color: accentCyan,
                onTap: () => Navigator.pop(context),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  "Maybe Later",
                  style: TextStyle(color: textDim, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlanOption({
    required String title,
    required String price,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
            Text(
              price,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w900,
                fontSize: 15,
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.arrow_forward_ios_rounded, color: color, size: 14),
          ],
        ),
      ),
    );
  }
}
