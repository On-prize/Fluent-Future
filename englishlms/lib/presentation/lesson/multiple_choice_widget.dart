import 'package:flutter/material.dart';
import '../../data/models/question_model.dart';

class MultipleChoiceWidget extends StatefulWidget {
  final QuestionModel question;
  final bool answered;
  final void Function(bool) onAnswer;

  const MultipleChoiceWidget({
    super.key,
    required this.question,
    required this.answered,
    required this.onAnswer,
  });

  @override
  State<MultipleChoiceWidget> createState() => _MultipleChoiceWidgetState();
}

class _MultipleChoiceWidgetState extends State<MultipleChoiceWidget> {
  // Theme Constants (Keeping your specific color palette)
  static const Color bgSurface = Color(0xFF111827);
  static const Color bgElevated = Color(0xFF1A2236);
  static const Color borderSubtle = Color(0xFF1F2D45);
  static const Color accentViolet = Color(0xFF7C3AED);
  static const Color accentMint = Color(0xFF10B981);
  static const Color accentRose = Color(0xFFF43F5E);
  static const Color textPrimary = Color(0xFFF1F5F9);
  static const Color textSecond = Color(0xFF94A3B8);

  int? _selectedIndex;

  @override
  void didUpdateWidget(covariant MultipleChoiceWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reset selection when the question changes or state is reset
    if (!widget.answered && oldWidget.answered) {
      setState(() => _selectedIndex = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(widget.question.options.length, (i) {
        final option = widget.question.options[i];
        final isSelected = _selectedIndex == i;
        final isCorrect = option['isCorrect'] == true;

        // Logic for Dynamic Styling
        Color borderColor = borderSubtle;
        Color bgColor = bgSurface;
        Widget? trailingIcon;

        if (widget.answered) {
          if (isSelected) {
            if (isCorrect) {
              borderColor = accentMint;
              bgColor = accentMint.withValues(alpha: 0.12);
              trailingIcon = const Icon(
                Icons.check_circle_rounded,
                color: accentMint,
                size: 22,
              );
            } else {
              borderColor = accentRose;
              bgColor = accentRose.withValues(alpha: 0.1);
              trailingIcon = const Icon(
                Icons.cancel_rounded,
                color: accentRose,
                size: 22,
              );
            }
          }
          // Removed the else-if that auto-highlights the correct answer even when the user didn't pick it
        } else if (isSelected) {
          borderColor = accentViolet;
          bgColor = accentViolet.withValues(alpha: 0.1);
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            // Use InkWell for better touch feedback
            borderRadius: BorderRadius.circular(16),
            onTap: widget.answered
                ? null
                : () {
                    setState(() => _selectedIndex = i);
                    widget.onAnswer(isCorrect);
                  },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: borderColor, width: 1.5),
              ),
              child: Row(
                children: [
                  _buildLetterBadge(i, isSelected, isCorrect, borderColor),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      option['text'].toString(),
                      style: const TextStyle(
                        color: textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (trailingIcon != null) trailingIcon,
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildLetterBadge(
    int index,
    bool isSelected,
    bool isCorrect,
    Color borderColor,
  ) {
    final bool highlight = isSelected || (widget.answered && isCorrect);

    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: highlight ? borderColor.withValues(alpha: 0.2) : bgElevated,
        shape: BoxShape.circle,
        border: Border.all(color: borderColor.withValues(alpha: 0.5)),
      ),
      child: Center(
        child: Text(
          String.fromCharCode(65 + index), // A, B, C, D...
          style: TextStyle(
            color: highlight ? borderColor : textSecond,
            fontWeight: FontWeight.w800,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
