import '../../data/models/question_model.dart';
import 'package:flutter/material.dart';

class GrammarWidget extends StatelessWidget {
  final QuestionModel question;
  final bool answered;
  final Function(bool) onAnswer;

  const GrammarWidget({
    Key? key,
    required this.question,
    required this.answered,
    required this.onAnswer,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final title = question.data?['title'] ?? 'Grammar Rules';
    final content = question.data?['content'] ?? '';
    final examples = List<String>.from(question.data?['examples'] ?? []);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2236),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1F2D45)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7C3AED).withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFFF1F5F9),
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            content,
            style: const TextStyle(
              color: Color(0xFF94A3B8),
              fontSize: 16,
              height: 1.5,
            ),
          ),
          if (examples.isNotEmpty) ...[
            const SizedBox(height: 20),
            const Text(
              "Examples:",
              style: TextStyle(
                color: Color(0xFF06B6D4),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            ...examples.map(
              (ex) => Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "• ",
                      style: TextStyle(color: Color(0xFF06B6D4), fontSize: 18),
                    ),
                    Expanded(
                      child: Text(
                        ex,
                        style: const TextStyle(
                          color: Color(0xFFF1F5F9),
                          fontSize: 16,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7C3AED),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: answered
                  ? null
                  : () => onAnswer(true), // Direct pass since it's just reading
              child: const Text(
                "I Understand ->",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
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
