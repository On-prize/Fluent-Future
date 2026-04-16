import 'package:flutter/material.dart';
import '../../data/models/question_model.dart';

class MatchPairWidget extends StatefulWidget {
  final QuestionModel question;
  final bool answered;
  final void Function(bool) onAnswer;

  const MatchPairWidget({
    super.key,
    required this.question,
    required this.answered,
    required this.onAnswer,
  });

  @override
  State<MatchPairWidget> createState() => _MatchPairWidgetState();
}

class _MatchPairWidgetState extends State<MatchPairWidget> {
  // Theme Constants
  static const Color bgSurface = Color(0xFF111827);
  static const Color bgElevated = Color(0xFF1A2236);
  static const Color borderSubtle = Color(0xFF1F2D45);
  static const Color accentViolet = Color(0xFF7C3AED);
  static const Color accentCyan = Color(0xFF06B6D4);
  static const Color accentMint = Color(0xFF10B981);
  static const Color accentRose = Color(0xFFF43F5E);
  static const Color textPrimary = Color(0xFFF1F5F9);
  static const Color textDim = Color(0xFF475569);

  late List<String?> _dropZones;
  late List<String> _pool;
  int? _hoveredZone;

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  void _initializeData() {
    final allMatches = widget.question.options
        .map((o) => o['match'].toString())
        .toList();
    _pool = List.from(allMatches)..shuffle();
    _dropZones = List.filled(widget.question.options.length, null);
  }

  @override
  void didUpdateWidget(covariant MatchPairWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.answered && oldWidget.answered) {
      setState(() {
        _initializeData();
        _hoveredZone = null;
      });
    }
  }

  void _onDrop(int leftIndex, String word) {
    if (widget.answered) return;
    setState(() {
      if (_dropZones[leftIndex] != null) {
        _pool.add(_dropZones[leftIndex]!);
      }
      _pool.remove(word);
      for (int i = 0; i < _dropZones.length; i++) {
        if (_dropZones[i] == word && i != leftIndex) {
          _dropZones[i] = null;
        }
      }
      _dropZones[leftIndex] = word;
      _hoveredZone = null;
    });

    if (_dropZones.every((z) => z != null)) {
      bool allCorrect = true;
      for (int i = 0; i < widget.question.options.length; i++) {
        final correct = widget.question.options[i]['match'].toString();
        if (_dropZones[i] != correct) {
          allCorrect = false;
          break;
        }
      }
      widget.onAnswer(allCorrect);
    }
  }

  void _removeFromZone(int leftIndex) {
    if (widget.answered || _dropZones[leftIndex] == null) return;
    setState(() {
      _pool.add(_dropZones[leftIndex]!);
      _dropZones[leftIndex] = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(),
        const SizedBox(height: 20),
        ...List.generate(
          widget.question.options.length,
          (i) => _buildMatchRow(i),
        ),
        const SizedBox(height: 16),
        _buildWordBankHeader(),
        const SizedBox(height: 14),
        _buildWordBank(),
        if (!widget.answered && _pool.isNotEmpty) ...[
          const SizedBox(height: 8),
          const Text(
            "Tap a placed answer to return it to the pool",
            style: TextStyle(color: textDim, fontSize: 11),
          ),
        ],
      ],
    );
  }

  Widget _buildHeader() {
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
          Icon(Icons.drag_indicator_rounded, color: accentCyan, size: 16),
          SizedBox(width: 6),
          Text(
            "Drag answers to the correct boxes",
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

  Widget _buildMatchRow(int i) {
    final leftText = widget.question.options[i]['text'].toString();
    final droppedWord = _dropZones[i];
    final isHovered = _hoveredZone == i;
    final isCorrectDrop =
        widget.answered &&
        droppedWord == widget.question.options[i]['match'].toString();

    Color zoneBorder = isHovered ? accentViolet : borderSubtle;
    Color zoneBg = isHovered
        ? accentViolet.withValues(alpha: 0.08)
        : bgElevated;

    if (widget.answered) {
      zoneBorder = isCorrectDrop ? accentMint : accentRose;
      zoneBg = isCorrectDrop
          ? accentMint.withValues(alpha: 0.08)
          : accentRose.withValues(alpha: 0.08);
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Expanded(child: _buildLabel(leftText)),
          _buildArrowIcon(droppedWord != null, isCorrectDrop),
          Expanded(
            child: _buildDropZone(
              i,
              droppedWord,
              isHovered,
              zoneBg,
              zoneBorder,
              isCorrectDrop,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      decoration: BoxDecoration(
        color: bgSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderSubtle, width: 1.5),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: textPrimary,
          fontWeight: FontWeight.w700,
          fontSize: 15,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildArrowIcon(bool isDropped, bool isCorrect) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Icon(
        isDropped ? Icons.compare_arrows_rounded : Icons.arrow_forward_rounded,
        color: isDropped
            ? (widget.answered
                  ? (isCorrect ? accentMint : accentRose)
                  : accentViolet)
            : textDim,
        size: 22,
      ),
    );
  }

  Widget _buildDropZone(
    int i,
    String? droppedWord,
    bool isHovered,
    Color bg,
    Color border,
    bool isCorrect,
  ) {
    return DragTarget<String>(
      onWillAcceptWithDetails: (details) {
        if (!widget.answered) setState(() => _hoveredZone = i);
        return !widget.answered;
      },
      onLeave: (_) => setState(() => _hoveredZone = null),
      onAcceptWithDetails: (details) => _onDrop(i, details.data),
      builder: (context, _, __) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          constraints: const BoxConstraints(minHeight: 52),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: border, width: isHovered ? 2 : 1.5),
          ),
          child: droppedWord != null
              ? _buildDroppedItem(i, droppedWord, isCorrect)
              : _buildEmptyZonePlaceholder(isHovered),
        );
      },
    );
  }

  Widget _buildDroppedItem(int i, String word, bool isCorrect) {
    return GestureDetector(
      onTap: () => _removeFromZone(i),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Text(
              word,
              style: TextStyle(
                color: widget.answered
                    ? (isCorrect ? accentMint : accentRose)
                    : textPrimary,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Icon(
            widget.answered
                ? (isCorrect
                      ? Icons.check_circle_rounded
                      : Icons.cancel_rounded)
                : Icons.close_rounded,
            color: widget.answered
                ? (isCorrect ? accentMint : accentRose)
                : textDim,
            size: 18,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyZonePlaceholder(bool isHovered) {
    return Center(
      child: Text(
        isHovered ? "Drop here!" : "Drop answer here",
        style: TextStyle(
          color: isHovered ? accentViolet : textDim,
          fontSize: 13,
          fontWeight: isHovered ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildWordBankHeader() {
    return Row(
      children: [
        const Expanded(child: Divider(color: borderSubtle, thickness: 1)),
        const Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            "WORD BANK",
            style: TextStyle(
              color: textDim,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
            ),
          ),
        ),
        const Expanded(child: Divider(color: borderSubtle, thickness: 1)),
      ],
    );
  }

  Widget _buildWordBank() {
    if (_pool.isEmpty) {
      return const Center(
        child: Text(
          "All words placed ✓",
          style: TextStyle(
            color: accentMint,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: _pool.map((word) => _draggableChip(word)).toList(),
    );
  }

  Widget _draggableChip(String word) {
    final chip = Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [accentViolet, Color(0xFF4F46E5)],
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: accentViolet.withValues(alpha: 0.4),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Text(
        word,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          fontSize: 14,
        ),
      ),
    );

    return Draggable<String>(
      data: word,
      feedback: Material(
        color: Colors.transparent,
        child: Transform.scale(scale: 1.05, child: chip),
      ),
      childWhenDragging: Opacity(opacity: 0.3, child: chip),
      child: chip,
    );
  }
}
