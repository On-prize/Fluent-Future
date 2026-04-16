import 'package:flutter/material.dart';

class ArrangeSentenceWidget extends StatefulWidget {
  final dynamic question; // Change to QuestionModel once imported
  final bool answered;
  final void Function(bool) onAnswer;

  const ArrangeSentenceWidget({
    super.key,
    required this.question,
    required this.answered,
    required this.onAnswer,
  });

  @override
  State<ArrangeSentenceWidget> createState() => _ArrangeSentenceWidgetState();
}

class _ArrangeSentenceWidgetState extends State<ArrangeSentenceWidget> {
  // Theme Constants
  static const Color bgSurface    = Color(0xFF111827);
  static const Color bgElevated   = Color(0xFF1A2236);
  static const Color borderSubtle = Color(0xFF1F2D45);
  static const Color accentViolet = Color(0xFF7C3AED);
  static const Color accentCyan   = Color(0xFF06B6D4);
  static const Color accentMint   = Color(0xFF10B981);
  static const Color textPrimary  = Color(0xFFF1F5F9);
  static const Color textDim      = Color(0xFF475569);

  late List<String> _pool;
  List<String> _arranged = [];
  bool _answerAreaHovered = false;
  bool _bankHovered       = false;

  @override
  void initState() {
    super.initState();
    _initializePool();
  }

  void _initializePool() {
    // Use .map((e) => e.toString()) to ensure every element is a String
    // and then .toList() creates a List<String>.
    _pool = (widget.question.options as List)
        .map((o) => o.toString())
        .toList()
      ..shuffle();
    _arranged = [];
  }

  @override
  void didUpdateWidget(covariant ArrangeSentenceWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.answered && oldWidget.answered) {
      setState(() {
        _initializePool();
        _answerAreaHovered = false;
        _bankHovered = false;
      });
    }
  }

  void _addWord(String word) {
    if (widget.answered) return;
    setState(() {
      _pool.remove(word);
      _arranged.add(word);
    });
  }

  void _removeWord(String word) {
    if (widget.answered) return;
    setState(() {
      _arranged.remove(word);
      _pool.add(word);
    });
  }

  void _dropOntoAnswer(String word) {
    if (widget.answered) return;
    setState(() {
      _pool.remove(word);
      if (!_arranged.contains(word)) _arranged.add(word);
      _answerAreaHovered = false;
    });
  }

  void _dropOntoBank(String word) {
    if (widget.answered) return;
    setState(() {
      _arranged.remove(word);
      if (!_pool.contains(word)) _pool.add(word);
      _bankHovered = false;
    });
  }

  void _checkAnswer() {
    // Do the same conversion here to ensure the comparison works
    final List<String> correct = (widget.question.options as List)
        .map((o) => o.toString())
        .toList();

    final isCorrect = _arranged.join(' ') == correct.join(' ');
    widget.onAnswer(isCorrect);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildInstructionHint(),
        const SizedBox(height: 16),
        _buildAnswerDropZone(),
        const SizedBox(height: 6),
        if (!widget.answered)
          const Text(
            "Tap a placed word to return it  •  Drag to reorder",
            style: TextStyle(color: textDim, fontSize: 11),
          ),
        const SizedBox(height: 20),
        _buildSectionDivider("WORD BANK"),
        const SizedBox(height: 12),
        _buildWordBankZone(),
        if (_arranged.isNotEmpty && !widget.answered) ...[
          const SizedBox(height: 20),
          _buildSubmitButton(),
        ],
      ],
    );
  }

  Widget _buildInstructionHint() {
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
            "Drag or tap words to build your answer",
            style: TextStyle(color: accentCyan, fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildAnswerDropZone() {
    return DragTarget<String>(
      onWillAcceptWithDetails: (details) {
        if (!widget.answered) setState(() => _answerAreaHovered = true);
        return !widget.answered;
      },
      onLeave: (_) => setState(() => _answerAreaHovered = false),
      onAcceptWithDetails: (details) => _dropOntoAnswer(details.data),
      builder: (context, candidateData, _) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 80),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: _answerAreaHovered ? accentViolet.withValues(alpha: 0.08) : bgSurface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _answerAreaHovered ? accentViolet : borderSubtle,
              width: _answerAreaHovered ? 2 : 1.5,
            ),
            boxShadow: _answerAreaHovered
                ? [BoxShadow(color: accentViolet.withValues(alpha: 0.15), blurRadius: 12)]
                : [],
          ),
          child: _arranged.isEmpty
              ? Center(
            child: Text(
              _answerAreaHovered ? "Release to add!" : "Drag or tap words here...",
              style: TextStyle(
                color: _answerAreaHovered ? accentViolet : textDim,
                fontSize: 14,
                fontWeight: _answerAreaHovered ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          )
              : Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _arranged.map((word) => _draggableWord(word, inAnswer: true)).toList(),
          ),
        );
      },
    );
  }

  Widget _buildSectionDivider(String label) {
    return Row(
      children: [
        const Expanded(child: Divider(color: borderSubtle, thickness: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            label,
            style: const TextStyle(color: textDim, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1),
          ),
        ),
        const Expanded(child: Divider(color: borderSubtle, thickness: 1)),
      ],
    );
  }

  Widget _buildWordBankZone() {
    return DragTarget<String>(
      onWillAcceptWithDetails: (details) {
        if (!widget.answered && _arranged.contains(details.data)) {
          setState(() => _bankHovered = true);
          return true;
        }
        return false;
      },
      onLeave: (_) => setState(() => _bankHovered = false),
      onAcceptWithDetails: (details) => _dropOntoBank(details.data),
      builder: (context, candidateData, _) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 56),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: _bankHovered ? accentCyan.withValues(alpha: 0.06) : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _bankHovered ? accentCyan : Colors.transparent, width: 1.5),
          ),
          child: _pool.isEmpty
              ? Center(
            child: Text(
              _bankHovered ? "Drop here to return word" : "All words used ✓",
              style: TextStyle(color: _bankHovered ? accentCyan : accentMint, fontSize: 13, fontWeight: FontWeight.w600),
            ),
          )
              : Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _pool.map((word) => _draggableWord(word, inAnswer: false)).toList(),
          ),
        );
      },
    );
  }

  Widget _buildSubmitButton() {
    final bool canSubmit = _pool.isEmpty;
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: canSubmit
              ? const LinearGradient(colors: [accentViolet, Color(0xFF4F46E5)])
              : LinearGradient(colors: [bgElevated, bgElevated]),
          boxShadow: canSubmit
              ? [BoxShadow(color: accentViolet.withValues(alpha: 0.35), blurRadius: 14, offset: const Offset(0, 4))]
              : [],
          border: canSubmit ? null : Border.all(color: borderSubtle, width: 1.5),
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          onPressed: canSubmit ? _checkAnswer : null,
          child: Text(
            canSubmit ? "CHECK ANSWER" : "USE ALL WORDS FIRST",
            style: TextStyle(
              color: canSubmit ? Colors.white : textDim,
              fontWeight: FontWeight.w800,
              letterSpacing: 1,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _draggableWord(String word, {required bool inAnswer}) {
    final chip = Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        gradient: inAnswer ? const LinearGradient(colors: [accentViolet, Color(0xFF4F46E5)]) : null,
        color: inAnswer ? null : bgElevated,
        borderRadius: BorderRadius.circular(12),
        border: inAnswer ? null : Border.all(color: borderSubtle, width: 1.5),
        boxShadow: inAnswer ? [BoxShadow(color: accentViolet.withValues(alpha: 0.35), blurRadius: 8)] : [],
      ),
      child: Text(
        word,
        style: TextStyle(color: inAnswer ? Colors.white : textPrimary, fontWeight: FontWeight.w700, fontSize: 14),
      ),
    );

    return Draggable<String>(
      data: word,
      feedback: Material(color: Colors.transparent, child: Transform.scale(scale: 1.08, child: chip)),
      childWhenDragging: Opacity(opacity: 0.25, child: chip),
      child: GestureDetector(
        onTap: inAnswer ? () => _removeWord(word) : () => _addWord(word),
        child: chip,
      ),
    );
  }
}