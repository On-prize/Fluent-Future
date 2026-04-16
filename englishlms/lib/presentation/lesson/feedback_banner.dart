import 'package:flutter/material.dart';

class FeedbackBanner extends StatelessWidget {
  final bool isCorrect;
  final AnimationController? celebrationController;
  final Animation<double>? celebrationScale;
  final Animation<double>? celebrationFade;
  final VoidCallback? onNext;
  final VoidCallback? onReselect;
  final VoidCallback? onShowAnswer;
  final bool showAnswerMode;
  final String? correctAnswerText;
  final bool isLast;

  const FeedbackBanner({
    super.key,
    required this.isCorrect,
    this.celebrationController,
    this.celebrationScale,
    this.celebrationFade,
    this.onNext,
    this.onReselect,
    this.onShowAnswer,
    this.showAnswerMode = false,
    this.correctAnswerText,
    required this.isLast,
  });

  // Theme Constants
  static const Color accentMint = Color(0xFF10B981);
  static const Color accentRose = Color(0xFFF43F5E);
  static const Color accentViolet = Color(0xFF7C3AED);
  static const Color bgSurface = Color(0xFF111827);
  static const Color textSecond = Color(0xFF94A3B8);
  static const Color textPrimary = Color(0xFFF1F5F9);

  @override
  Widget build(BuildContext context) {
    final color = isCorrect ? accentMint : accentRose;

    return AnimatedBuilder(
      animation: celebrationFade ?? const AlwaysStoppedAnimation(1.0),
      builder: (_, child) => isCorrect
          ? FadeTransition(
              opacity: celebrationFade ?? const AlwaysStoppedAnimation(1.0),
              child: child,
            )
          : child!,
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        decoration: BoxDecoration(
          color: bgSurface,
          border: Border(
            top: BorderSide(color: color.withValues(alpha: 0.4), width: 1.5),
          ),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.12),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                _buildAnimatedIcon(color),
                const SizedBox(width: 14),
                Expanded(child: _buildTextContent(color)),
              ],
            ),
            const SizedBox(height: 16),
            if (isCorrect || showAnswerMode)
              _buildNextButton()
            else
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: BorderSide(
                          color: accentRose.withValues(alpha: 0.5),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: onReselect,
                      child: const Text(
                        "RESELECT",
                        style: TextStyle(
                          color: accentRose,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: accentRose.withValues(alpha: 0.2),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: onShowAnswer,
                      child: const Text(
                        "SHOW ANSWER",
                        style: TextStyle(
                          color: accentRose,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedIcon(Color color) {
    return AnimatedBuilder(
      animation: celebrationScale ?? const AlwaysStoppedAnimation(1.0),
      builder: (_, child) => Transform.scale(
        scale: isCorrect ? (celebrationScale?.value ?? 1.0) : 1.0,
        child: child,
      ),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withValues(alpha: 0.15),
          border: Border.all(color: color.withValues(alpha: 0.4)),
        ),
        child: Center(
          child: Text(
            isCorrect ? "✅" : "❌",
            style: const TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }

  Widget _buildTextContent(Color color) {
    if (!isCorrect && showAnswerMode && correctAnswerText != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Correct Answer:",
            style: TextStyle(
              color: accentMint,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            correctAnswerText!,
            style: const TextStyle(
              color: textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isCorrect ? "Great job!" : "Not quite!",
          style: TextStyle(
            color: color,
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          isCorrect
              ? "That's the correct answer."
              : "Try selecting the correct answer.",
          style: const TextStyle(color: textSecond, fontSize: 13),
        ),
      ],
    );
  }

  Widget _buildNextButton() {
    return SizedBox(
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
              blurRadius: 14,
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
          onPressed: onNext,
          child: Text(
            isLast ? "FINISH" : "NEXT",
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              letterSpacing: 1,
            ),
          ),
        ),
      ),
    );
  }
}
