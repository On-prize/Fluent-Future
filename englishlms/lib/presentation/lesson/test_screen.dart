import 'package:flutter/material.dart';
import '../../core/services/local_storage_service.dart';
import '../../data/repositories/lesson_repository.dart';
import '../../data/models/question_model.dart';
import 'feedback_banner.dart';
import 'arrange_sentence_widget.dart';
import 'fill_blank_widget.dart';
import 'match_pair_widget.dart';
import 'multiple_choice_widget.dart';
import '../../data/models/lesson_model.dart';

class TestScreen extends StatefulWidget {
  final int levelId;
  final int dayId;
  final String testTitle;

  const TestScreen({
    Key? key,
    required this.levelId,
    required this.dayId,
    required this.testTitle,
  }) : super(key: key);

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen>
    with SingleTickerProviderStateMixin {
  // === DARK THEME PALETTE ===
  static const Color bgDeep = Color(0xFF0A0D14);
  static const Color bgSurface = Color(0xFF111827);
  static const Color accentViolet = Color(0xFF7C3AED);
  static const Color borderSubtle = Color(0xFF1F2D45);
  static const Color accentRose = Color(0xFFF43F5E);
  static const Color accentAmber = Color(0xFFF59E0B);
  static const Color textPrimary = Color(0xFFF1F5F9);
  static const Color textSecond = Color(0xFF94A3B8);
  static const Color textDim = Color(0xFF475569);

  List<QuestionModel> _questions = [];
  int _currentIndex = 0;
  bool? _isCorrect; // null = not answered, true = correct, false = wrong
  bool _answered = false;
  bool _showAnswerMode = false;
  int _correctCount = 0;

  // Correct answer celebration controller
  AnimationController? _celebrationController;
  Animation<double>? _celebrationScale;
  Animation<double>? _celebrationFade;

  @override
  void initState() {
    super.initState();
    _loadQuestions();

    _celebrationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _celebrationScale = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(
        parent: _celebrationController!,
        curve: Curves.elasticOut,
      ),
    );
    _celebrationFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _celebrationController!, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _celebrationController?.dispose();
    super.dispose();
  }

  Future<String> _getLevelFilePath() async {
    final level = await LocalStorageService.getLevel();

    switch (level) {
      case "Junior":
        return "assets/data/junior_level.json";
      case "School":
        return "assets/data/school_level.json";
      case "College":
        return "assets/data/college_level.json";
      case "College Foundation":
        return "assets/data/college_foundation_level.json";
      default:
        return "assets/data/junior_level.json";
    }
  }

  Future<void> _loadQuestions() async {
    try {
      final level = await LocalStorageService.getLevel();
      if (level == null) return;

      final repository = LessonRepository();
      final dayModels = await repository.getLevelData(level);

      final dayModel = dayModels.firstWhere(
        (d) => d.dayId == widget.dayId,
        orElse: () =>
            throw Exception("Day ${widget.dayId} not found in backend"),
      );

      if (dayModel.test == null) {
        debugPrint("Test not found for Day ${widget.dayId} in backend");
        return;
      }

      setState(() {
        _questions = dayModel.test!.questions;
      });
    } catch (e) {
      debugPrint("Error loading test questions from backend: $e");
    }
  }

  void _onAnswerSubmitted(bool correct) {
    if (_answered) return;

    final type = _questions[_currentIndex].type;
    final isInfoWidget =
        type == 'grammar_explanation' ||
        type == 'vocabulary_builder' ||
        type == 'speaking_practice' ||
        type == 'reading_comprehension';

    if (isInfoWidget) {
      setState(() {
        _correctCount++;
        _answered = true;
        _isCorrect = true;
      });
      _nextQuestion();
      return;
    }

    setState(() {
      _answered = true;
      _isCorrect = correct;
      _showAnswerMode = false;
      if (correct) _correctCount++;
    });

    if (correct) {
      _celebrationController?.forward(from: 0);
    }
  }

  void _nextQuestion() {
    if (!_answered) return;
    if (_isCorrect != true && !_showAnswerMode) return;

    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _answered = false;
        _isCorrect = null;
        _showAnswerMode = false;
      });
      _celebrationController?.reset();
    } else {
      _showCompletionDialog();
    }
  }

  Future<void> _showCompletionDialog() async {
    // Complete the Day and unlock the next Day
    await LocalStorageService.markDayCompleted(widget.levelId, widget.dayId);
    await LocalStorageService.markTestCompleted(widget.levelId, widget.dayId);

    if (!mounted) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        backgroundColor: bgSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [accentAmber, accentRose],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: accentAmber.withValues(alpha: 0.4),
                      blurRadius: 20,
                    ),
                  ],
                ),
                child: const Center(
                  child: Icon(
                    Icons.emoji_events_rounded,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ShaderMask(
                shaderCallback: (b) => const LinearGradient(
                  colors: [accentAmber, accentRose],
                ).createShader(b),
                child: const Text(
                  "Day Mastered!",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "You scored $_correctCount / ${_questions.length}",
                style: const TextStyle(color: textSecond, fontSize: 15),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: const LinearGradient(
                      colors: [accentViolet, Color(0xFF4F46E5)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: accentViolet.withValues(alpha: 0.4),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context); // close dialog
                      Navigator.pop(
                        context,
                        true,
                      ); // return true to DayDetailScreen
                    },
                    child: const Text(
                      "Back to Days",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return Scaffold(
        backgroundColor: bgDeep,
        body: Center(child: CircularProgressIndicator(color: accentAmber)),
      );
    }

    final currentQuestion = _questions[_currentIndex];
    final progress = (_currentIndex + 1) / _questions.length;

    return Scaffold(
      backgroundColor: bgDeep,
      body: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _BgGlowPainter())),
          SafeArea(
            child: Column(
              children: [
                // === CUSTOM APP BAR ===
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: bgSurface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: borderSubtle),
                          ),
                          child: const Icon(
                            Icons.close_rounded,
                            color: textPrimary,
                            size: 20,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      // Progress bar
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: LinearProgressIndicator(
                                value: progress,
                                backgroundColor: bgSurface,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  accentAmber,
                                ),
                                minHeight: 8,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              "${_currentIndex + 1} / ${_questions.length}",
                              style: const TextStyle(
                                color: textDim,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 14),
                      // Score chip
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: accentAmber.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: accentAmber.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.stars_rounded,
                              color: accentAmber,
                              size: 14,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              "$_correctCount",
                              style: const TextStyle(
                                color: accentAmber,
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Question type badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: accentAmber.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: accentAmber.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Text(
                            "TEST: ${_typeLabel(currentQuestion.type)}",
                            style: const TextStyle(
                              color: accentAmber,
                              fontSize: 11,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1,
                            ),
                          ),
                        ),

                        const SizedBox(height: 14),

                        // Question text
                        Text(
                          currentQuestion.question,
                          style: const TextStyle(
                            color: textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            height: 1.4,
                          ),
                        ),

                        const SizedBox(height: 28),

                        // Question widget
                        _buildQuestionWidget(currentQuestion),

                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),

                // === FEEDBACK BANNER ===
                if (_answered)
                  FeedbackBanner(
                    isCorrect: _isCorrect!,
                    showAnswerMode: _showAnswerMode,
                    correctAnswerText: _getCorrectAnswerText(currentQuestion),
                    celebrationController: _celebrationController,
                    celebrationScale: _celebrationScale,
                    celebrationFade: _celebrationFade,
                    onNext: (_isCorrect! || _showAnswerMode)
                        ? _nextQuestion
                        : null,
                    onReselect: () {
                      setState(() {
                        _answered = false;
                        _isCorrect = null;
                        _showAnswerMode = false;
                      });
                    },
                    onShowAnswer: () {
                      setState(() {
                        _showAnswerMode = true;
                      });
                    },
                    isLast: _currentIndex == _questions.length - 1,
                  ),

                if (!_answered) const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _typeLabel(String type) {
    switch (type) {
      case "multiple_choice":
        return "MULTIPLE CHOICE";
      case "true_false":
        return "TRUE / FALSE";
      case "fill_blank":
        return "FILL IN THE BLANK";
      case "match_pair":
        return "MATCH THE PAIR";
      case "arrange_sentence":
        return "ARRANGE SENTENCE";
      default:
        return type.toUpperCase();
    }
  }

  String? _getCorrectAnswerText(QuestionModel q) {
    if (q.type == 'arrange_sentence') {
      return q.options.join(" ");
    } else if (q.type == 'multiple_choice' || q.type == 'fill_blank' || q.type == 'true_false') {
      final opt = q.options.firstWhere(
        (o) => o is Map && o['isCorrect'] == true,
        orElse: () => null,
      );
      if (opt != null) return opt['text'].toString();
    } else if (q.type == 'match_pair') {
      List<String> matches = [];
      for (int i = 0; i < q.options.length; i++) {
        var o = q.options[i];
        if (o is Map && o['text'] != null && o['match'] != null) {
          matches.add("${i + 1}. ${o['text']} ➔ ${o['match']}");
        }
      }
      return matches.join("\n");
    }
    return 'Refer to lesson content.';
  }

  Widget _buildQuestionWidget(QuestionModel question) {
    switch (question.type) {
      case "multiple_choice":
      case "true_false":
        return MultipleChoiceWidget(
          question: question,
          answered: _answered,
          onAnswer: _onAnswerSubmitted,
        );
      case "fill_blank":
        return FillBlankWidget(
          question: question,
          answered: _answered,
          onAnswer: _onAnswerSubmitted,
        );
      case "match_pair":
        return MatchPairWidget(
          question: question,
          answered: _answered,
          onAnswer: _onAnswerSubmitted,
        );
      case "arrange_sentence":
        return ArrangeSentenceWidget(
          question: question,
          answered: _answered,
          onAnswer: _onAnswerSubmitted,
        );
      default:
        return const SizedBox();
    }
  }
}

class _BgGlowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    paint.shader =
        RadialGradient(
          colors: [
            const Color(0xFFF59E0B).withValues(alpha: 0.1),
            Colors.transparent,
          ],
        ).createShader(
          Rect.fromCircle(
            center: Offset(size.width * 0.85, size.height * 0.08),
            radius: size.width * 0.55,
          ),
        );
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    paint.shader =
        RadialGradient(
          colors: [
            const Color(0xFFF43F5E).withValues(alpha: 0.07),
            Colors.transparent,
          ],
        ).createShader(
          Rect.fromCircle(
            center: Offset(size.width * 0.1, size.height * 0.9),
            radius: size.width * 0.5,
          ),
        );
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
