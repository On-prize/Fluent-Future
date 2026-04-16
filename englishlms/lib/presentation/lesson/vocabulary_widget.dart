import '../../data/models/question_model.dart';
import 'package:flutter/material.dart';

class VocabularyWidget extends StatelessWidget {
  final QuestionModel question;
  final bool answered;
  final Function(bool) onAnswer;

  const VocabularyWidget({
    Key? key,
    required this.question,
    required this.answered,
    required this.onAnswer,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final word = question.data?['word'] ?? 'Unknown';
    final pronunciation = question.data?['pronunciation'] ?? '';
    final meaning = question.data?['meaning'] ?? '';
    final example = question.data?['example'] ?? '';

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2236),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF1F2D45)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF06B6D4).withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Word Header
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                word,
                style: const TextStyle(
                  color: Color(0xFF06B6D4),
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(width: 10),
              // Optional: Icon to play audio if available
              const Icon(
                Icons.volume_up_rounded,
                color: Color(0xFF7C3AED),
                size: 28,
              ),
            ],
          ),
          if (pronunciation.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              "[$pronunciation]",
              style: const TextStyle(
                color: Color(0xFF94A3B8),
                fontSize: 16,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
          const SizedBox(height: 24),
          const Divider(color: Color(0xFF1F2D45), thickness: 2),
          const SizedBox(height: 20),

          // Meaning
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Meaning",
              style: TextStyle(
                color: Color(0xFF7C3AED),
                fontSize: 14,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              meaning,
              style: const TextStyle(
                color: Color(0xFFF1F5F9),
                fontSize: 18,
                height: 1.4,
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Example
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Example",
              style: TextStyle(
                color: Color(0xFF10B981),
                fontSize: 14,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF111827),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF1F2D45)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.format_quote_rounded,
                  color: Color(0xFF10B981),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    example,
                    style: const TextStyle(
                      color: Color(0xFFE2E8F0),
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // Next Button
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF06B6D4),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 0,
              ),
              onPressed: answered ? null : () => onAnswer(true), // Direct pass
              child: const Text(
                "Got it",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
