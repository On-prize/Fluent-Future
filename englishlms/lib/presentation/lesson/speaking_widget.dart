import '../../data/models/question_model.dart';
import 'package:flutter/material.dart';

class SpeakingWidget extends StatelessWidget {
  final QuestionModel question;
  final bool answered;
  final Function(bool) onAnswer;

  const SpeakingWidget({
    Key? key,
    required this.question,
    required this.answered,
    required this.onAnswer,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final title = question.data?['title'] ?? 'Conversation Practice';
    final List<dynamic> dialogueRaw = question.data?['dialogue'] ?? [];

    // dialogueRaw should be list of {"speaker": "A", "text": "Hello"}
    final List<Map<String, String>> dialogue = dialogueRaw.map((e) {
      if (e is Map) {
        return {
          "speaker": e["speaker"]?.toString() ?? "A",
          "text": e["text"]?.toString() ?? "",
        };
      }
      return {"speaker": "A", "text": ""};
    }).toList();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2236),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1F2D45)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF10B981).withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Title Banner
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF10B981), Color(0xFF059669)],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.mic_rounded, color: Colors.white, size: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Dialogue Bubbles
          ...dialogue.map((line) {
            final bool isSpeakerA =
                line["speaker"] == "A" || line["speaker"] == "Person 1";

            return Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Row(
                mainAxisAlignment: isSpeakerA
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (isSpeakerA) _buildAvatar("A", const Color(0xFF7C3AED)),
                  const SizedBox(width: 8),

                  Flexible(
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isSpeakerA
                            ? const Color(0xFF7C3AED).withOpacity(0.2)
                            : const Color(0xFF06B6D4).withOpacity(0.2),
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(16),
                          topRight: const Radius.circular(16),
                          bottomLeft: Radius.circular(isSpeakerA ? 0 : 16),
                          bottomRight: Radius.circular(isSpeakerA ? 16 : 0),
                        ),
                        border: Border.all(
                          color: isSpeakerA
                              ? const Color(0xFF7C3AED).withOpacity(0.5)
                              : const Color(0xFF06B6D4).withOpacity(0.5),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: isSpeakerA
                            ? CrossAxisAlignment.start
                            : CrossAxisAlignment.end,
                        children: [
                          Text(
                            line["speaker"]!,
                            style: TextStyle(
                              color: isSpeakerA
                                  ? const Color(0xFFC4B5FD)
                                  : const Color(0xFFA5F3FC),
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            line["text"]!,
                            style: const TextStyle(
                              color: Color(0xFFF1F5F9),
                              fontSize: 16,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 8),
                  if (!isSpeakerA) _buildAvatar("B", const Color(0xFF06B6D4)),
                ],
              ),
            );
          }).toList(),

          const SizedBox(height: 24),

          // Action Button
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton.icon(
              icon: const Icon(
                Icons.check_circle_outline_rounded,
                color: Colors.white,
              ),
              label: const Text(
                "Finish Practice",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF10B981),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: answered
                  ? null
                  : () => onAnswer(
                      true,
                    ), // Always true since just reading practice
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar(String label, Color color) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        shape: BoxShape.circle,
        border: Border.all(color: color),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
