import 'package:flutter/material.dart';
import '../../data/models/question_model.dart';

class FillBlankWidget extends StatefulWidget {
  final QuestionModel question;
  final bool answered;
  final void Function(bool) onAnswer;

  const FillBlankWidget({
    super.key,
    required this.question,
    required this.answered,
    required this.onAnswer,
  });

  @override
  State<FillBlankWidget> createState() => _FillBlankWidgetState();
}

class _FillBlankWidgetState extends State<FillBlankWidget> {
  // Theme Constants
  static const Color bgSurface = Color(0xFF111827);
  static const Color bgElevated = Color(0xFF1A2236);
  static const Color borderSubtle = Color(0xFF1F2D45);
  static const Color accentViolet = Color(0xFF7C3AED);
  static const Color accentMint = Color(0xFF10B981);
  static const Color accentRose = Color(0xFFF43F5E);
  static const Color accentCyan = Color(0xFF06B6D4);
  static const Color textPrimary = Color(0xFFF1F5F9);
  static const Color textDim = Color(0xFF475569);

  final TextEditingController _controller = TextEditingController();
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_handleTextChanged);
  }

  void _handleTextChanged() {
    final hasContent = _controller.text.trim().isNotEmpty;
    if (hasContent != _hasText) {
      setState(() => _hasText = hasContent);
    }
  }

  @override
  void didUpdateWidget(covariant FillBlankWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reset field if the question changes or logic resets
    if (!widget.answered && oldWidget.answered) {
      _controller.clear();
      setState(() => _hasText = false);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final correctAnswers = widget.question.options
        .where((opt) => opt['isCorrect'] == true)
        .map((opt) => opt['text']?.toString().trim().toLowerCase() ?? '')
        .toSet();

    final userAnswer = _controller.text.trim().toLowerCase();

    final isCorrect = correctAnswers.isNotEmpty
        ? correctAnswers.contains(userAnswer)
        : (widget.question.options.isNotEmpty &&
              userAnswer ==
                  widget.question.options[0]['text']
                      ?.toString()
                      .trim()
                      .toLowerCase());

    widget.onAnswer(isCorrect);
  }

  @override
  Widget build(BuildContext context) {
    final Color activeBorder = widget.answered ? accentMint : borderSubtle;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHintBanner(),
        const SizedBox(height: 14),
        _buildTextField(activeBorder),
        if (!widget.answered) ...[
          const SizedBox(height: 14),
          _buildCheckButton(),
        ],
      ],
    );
  }

  Widget _buildHintBanner() {
    if (widget.question.options.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: accentCyan.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: accentCyan.withValues(alpha: 0.2)),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.lightbulb_outline_rounded, color: accentCyan, size: 15),
          SizedBox(width: 6),
          Text(
            "Type the correct word in the box below",
            style: TextStyle(
              color: accentCyan,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(Color activeBorder) {
    return TextField(
      controller: _controller,
      enabled: !widget.answered,
      style: const TextStyle(color: textPrimary, fontSize: 16),
      cursorColor: accentViolet,
      textInputAction: TextInputAction.done,
      onSubmitted: (_) {
        if (_hasText && !widget.answered) _submit();
      },
      decoration: InputDecoration(
        hintText: "Type your answer here...",
        hintStyle: const TextStyle(color: textDim, fontSize: 14),
        filled: true,
        fillColor: bgSurface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 18,
        ),
        suffixIcon: _buildSuffixIcon(),
        border: _outlineBorder(borderSubtle),
        enabledBorder: _outlineBorder(activeBorder),
        focusedBorder: _outlineBorder(accentViolet, width: 2),
        disabledBorder: _outlineBorder(activeBorder),
      ),
    );
  }

  Widget? _buildSuffixIcon() {
    if (widget.answered) {
      return const Icon(Icons.lock_outline_rounded, color: textDim, size: 18);
    }
    if (_hasText) {
      return IconButton(
        icon: const Icon(Icons.close_rounded, color: textDim, size: 18),
        onPressed: () {
          _controller.clear();
          setState(() => _hasText = false);
        },
      );
    }
    return null;
  }

  Widget _buildCheckButton() {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: _hasText ? 1.0 : 0.45,
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: _hasText
                ? const LinearGradient(
                    colors: [accentViolet, Color(0xFF4F46E5)],
                  )
                : LinearGradient(colors: [bgElevated, bgElevated]),
            border: _hasText
                ? null
                : Border.all(color: borderSubtle, width: 1.5),
            boxShadow: _hasText
                ? [
                    BoxShadow(
                      color: accentViolet.withValues(alpha: 0.35),
                      blurRadius: 14,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: _hasText ? _submit : null,
            child: Text(
              "CHECK ANSWER",
              style: TextStyle(
                color: _hasText ? Colors.white : textDim,
                fontWeight: FontWeight.w800,
                letterSpacing: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }

  OutlineInputBorder _outlineBorder(Color color, {double width = 1.5}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}
