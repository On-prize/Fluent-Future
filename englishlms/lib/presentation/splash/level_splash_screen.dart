import 'package:flutter/material.dart';
import '../../core/services/local_storage_service.dart';

class LevelSplashScreen extends StatefulWidget {
  const LevelSplashScreen({super.key});

  @override
  State<LevelSplashScreen> createState() => _LevelSplashScreenState();
}

class _LevelSplashScreenState extends State<LevelSplashScreen>
    with TickerProviderStateMixin {
  // === DARK THEME PALETTE ===
  static const Color bgDeep = Color(0xFF0A0D14);
  static const Color bgSurface = Color(0xFF111827);
  static const Color bgElevated = Color(0xFF1A2236);
  static const Color borderSubtle = Color(0xFF1F2D45);
  static const Color accentViolet = Color(0xFF7C3AED);
  static const Color accentCyan = Color(0xFF06B6D4);
  static const Color textPrimary = Color(0xFFF1F5F9);
  static const Color textSecond = Color(0xFF94A3B8);
  static const Color textDim = Color(0xFF475569);

  int? _selectedIndex;

  AnimationController? _headerController;
  Animation<double>? _headerFade;
  Animation<Offset>? _headerSlide;

  final List<AnimationController?> _cardControllers = [null, null, null];
  final List<Animation<Offset>?> _cardSlides = [null, null, null];
  final List<Animation<double>?> _cardFades = [null, null, null];

  final List<_LevelData> _levels = const [
    _LevelData(
      title: "Junior",
      subtitle: "Alphabet, Phonics & Basic Speaking (Class 1–5)",
      emoji: "🧒",
      tag: "Beginner",
      gradient: [Color(0xFF10B981), Color(0xFF06B6D4)],
      glowColor: Color(0xFF10B981),
    ),
    _LevelData(
      title: "School",
      subtitle: "Grammar, Tenses & Confidence Building (Class 6–10)",
      emoji: "🏫",
      tag: "Intermediate",
      gradient: [Color(0xFF7C3AED), Color(0xFF4F46E5)],
      glowColor: Color(0xFF7C3AED),
    ),
    _LevelData(
      title: "College",
      subtitle: "Fluency, Interview & Professional English",
      emoji: "🎓",
      tag: "Advanced",
      gradient: [Color(0xFFF59E0B), Color(0xFFEF4444)],
      glowColor: Color(0xFFF59E0B),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _startEntrance();
  }

  void _setupAnimations() {
    _headerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _headerFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _headerController!, curve: Curves.easeOut),
    );
    _headerSlide =
        Tween<Offset>(begin: const Offset(0, -0.08), end: Offset.zero).animate(
          CurvedAnimation(parent: _headerController!, curve: Curves.easeOut),
        );

    for (int i = 0; i < 3; i++) {
      final ctrl = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 500),
      );
      _cardControllers[i] = ctrl;
      _cardSlides[i] = Tween<Offset>(
        begin: const Offset(0.12, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: ctrl, curve: Curves.easeOutCubic));
      _cardFades[i] = Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(parent: ctrl, curve: Curves.easeOut));
    }
  }

  void _startEntrance() async {
    _headerController?.forward();
    for (int i = 0; i < 3; i++) {
      await Future.delayed(const Duration(milliseconds: 120));
      if (!mounted) return;
      _cardControllers[i]?.forward();
    }
  }

  @override
  void dispose() {
    _headerController?.dispose();
    for (final c in _cardControllers) c?.dispose();
    super.dispose();
  }

  Future<void> _selectLevel(int index, String level) async {
    setState(() => _selectedIndex = index);
    await Future.delayed(const Duration(milliseconds: 350));
    if (!mounted) return;

    if (level == "College") {
      Navigator.pushReplacementNamed(context, '/collegeAssessment');
    } else {
      await LocalStorageService.saveLevel(level);
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgDeep,
      body: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _BgGlowPainter())),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 48),

                  // === HEADER ===
                  AnimatedBuilder(
                    animation:
                        _headerController ?? const AlwaysStoppedAnimation(1.0),
                    builder: (_, child) => FadeTransition(
                      opacity: _headerFade ?? const AlwaysStoppedAnimation(1.0),
                      child: SlideTransition(
                        position:
                            _headerSlide ??
                            const AlwaysStoppedAnimation(Offset.zero),
                        child: child,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: accentViolet.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: accentViolet.withValues(alpha: 0.3),
                            ),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text("🎯", style: TextStyle(fontSize: 13)),
                              SizedBox(width: 6),
                              Text(
                                "ONE TIME SETUP",
                                style: TextStyle(
                                  color: accentViolet,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        ShaderMask(
                          shaderCallback: (bounds) => const LinearGradient(
                            colors: [textPrimary, accentCyan],
                          ).createShader(bounds),
                          child: const Text(
                            "Choose Your\nLevel",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 36,
                              fontWeight: FontWeight.w900,
                              height: 1.15,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "We'll personalise your learning experience\nbased on your current knowledge.",
                          style: TextStyle(
                            color: textSecond,
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  // === LEVEL CARDS ===
                  Expanded(
                    child: ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      itemCount: _levels.length,
                      itemBuilder: (_, i) => AnimatedBuilder(
                        animation:
                            _cardControllers[i] ??
                            const AlwaysStoppedAnimation(1.0),
                        builder: (_, child) => FadeTransition(
                          opacity:
                              _cardFades[i] ??
                              const AlwaysStoppedAnimation(1.0),
                          child: SlideTransition(
                            position:
                                _cardSlides[i] ??
                                const AlwaysStoppedAnimation(Offset.zero),
                            child: child,
                          ),
                        ),
                        child: _levelCard(i, _levels[i]),
                      ),
                    ),
                  ),

                  // Bottom note
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24, top: 8),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(
                            Icons.info_outline_rounded,
                            color: textDim,
                            size: 13,
                          ),
                          SizedBox(width: 6),
                          Text(
                            "You can change this anytime in settings",
                            style: TextStyle(color: textDim, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _levelCard(int index, _LevelData data) {
    final isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () => _selectLevel(index, data.title),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: data.gradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isSelected ? null : bgSurface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: isSelected ? Colors.transparent : borderSubtle,
            width: 1.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: data.glowColor.withValues(alpha: 0.4),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Row(
          children: [
            // Emoji container
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.white.withValues(alpha: 0.2)
                    : data.glowColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected
                      ? Colors.white.withValues(alpha: 0.3)
                      : data.glowColor.withValues(alpha: 0.25),
                  width: 1.5,
                ),
              ),
              child: Center(
                child: Text(data.emoji, style: const TextStyle(fontSize: 28)),
              ),
            ),

            const SizedBox(width: 16),

            // Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        data.title,
                        style: TextStyle(
                          color: isSelected ? Colors.white : textPrimary,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.white.withValues(alpha: 0.2)
                              : data.glowColor.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          data.tag,
                          style: TextStyle(
                            color: isSelected ? Colors.white : data.glowColor,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    data.subtitle,
                    style: TextStyle(
                      color: isSelected
                          ? Colors.white.withValues(alpha: 0.75)
                          : textSecond,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            // Arrow / Check
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.white.withValues(alpha: 0.2)
                    : bgElevated,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isSelected ? Icons.check_rounded : Icons.arrow_forward_rounded,
                color: isSelected ? Colors.white : textSecond,
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// === DATA MODEL ===
class _LevelData {
  final String title;
  final String subtitle;
  final String emoji;
  final String tag;
  final List<Color> gradient;
  final Color glowColor;

  const _LevelData({
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.tag,
    required this.gradient,
    required this.glowColor,
  });
}

// === BACKGROUND PAINTER ===
class _BgGlowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    paint.shader =
        RadialGradient(
          colors: [
            const Color(0xFF7C3AED).withValues(alpha: 0.12),
            Colors.transparent,
          ],
        ).createShader(
          Rect.fromCircle(
            center: Offset(size.width * 0.85, size.height * 0.1),
            radius: size.width * 0.6,
          ),
        );
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    paint.shader =
        RadialGradient(
          colors: [
            const Color(0xFF06B6D4).withValues(alpha: 0.09),
            Colors.transparent,
          ],
        ).createShader(
          Rect.fromCircle(
            center: Offset(size.width * 0.1, size.height * 0.88),
            radius: size.width * 0.55,
          ),
        );
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
