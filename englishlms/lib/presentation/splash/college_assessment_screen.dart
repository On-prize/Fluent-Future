import 'package:flutter/material.dart';
import '../../core/services/local_storage_service.dart';

class CollegeAssessmentScreen extends StatefulWidget {
  const CollegeAssessmentScreen({super.key});

  @override
  State<CollegeAssessmentScreen> createState() =>
      _CollegeAssessmentScreenState();
}

class _CollegeAssessmentScreenState extends State<CollegeAssessmentScreen>
    with TickerProviderStateMixin {
  // === DARK THEME PALETTE ===
  static const Color bgDeep = Color(0xFF0A0D14);
  static const Color bgSurface = Color(0xFF111827);
  static const Color borderSubtle = Color(0xFF1F2D45);
  static const Color accentViolet = Color(0xFF7C3AED);
  static const Color accentCyan = Color(0xFF06B6D4);
  static const Color textPrimary = Color(0xFFF1F5F9);
  static const Color textSecond = Color(0xFF94A3B8);

  bool _isProcessing = false;

  Future<void> _handleSelection(bool hasKnowledge) async {
    if (_isProcessing) return;
    setState(() => _isProcessing = true);

    final String finalLevel = hasKnowledge ? "College" : "College Foundation";
    await LocalStorageService.saveLevel(finalLevel);

    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgDeep,
      body: Stack(
        children: [
          // Background Glows
          Positioned.fill(child: CustomPaint(painter: _BgGlowPainter())),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 60),

                  // Progress Tag
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: accentCyan.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: accentCyan.withOpacity(0.3)),
                    ),
                    child: const Text(
                      "QUICK ASSESSMENT",
                      style: TextStyle(
                        color: accentCyan,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "English Knowledge\nCheck",
                    style: TextStyle(
                      color: textPrimary,
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      height: 1.2,
                    ),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    "Do you have basic knowledge of English Grammar, Tenses, and daily conversation?",
                    style: TextStyle(
                      color: textSecond,
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),

                  const Spacer(),

                  // Options
                  _assessmentCard(
                    title: "Yes, I have knowledge",
                    subtitle:
                        "I want to focus on Professional English & Fluency",
                    icon: Icons.auto_awesome_rounded,
                    color: accentViolet,
                    onTap: () => _handleSelection(true),
                  ),

                  const SizedBox(height: 16),

                  _assessmentCard(
                    title: "No, I need basics",
                    subtitle:
                        "Combine foundation topics with college level English",
                    icon: Icons.menu_book_rounded,
                    color: accentCyan,
                    onTap: () => _handleSelection(false),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),

          if (_isProcessing)
            Container(
              color: Colors.black45,
              child: const Center(
                child: CircularProgressIndicator(color: accentCyan),
              ),
            ),
        ],
      ),
    );
  }

  Widget _assessmentCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: bgSurface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: borderSubtle, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(color: textSecond, fontSize: 13),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: textSecond.withOpacity(0.5),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}

class _BgGlowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    paint.shader =
        RadialGradient(
          colors: [
            const Color(0xFF7C3AED).withOpacity(0.1),
            Colors.transparent,
          ],
        ).createShader(
          Rect.fromCircle(
            center: Offset(size.width * 0.9, size.height * 0.1),
            radius: size.width * 0.6,
          ),
        );
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    paint.shader =
        RadialGradient(
          colors: [
            const Color(0xFF06B6D4).withOpacity(0.08),
            Colors.transparent,
          ],
        ).createShader(
          Rect.fromCircle(
            center: Offset(size.width * 0.1, size.height * 0.9),
            radius: size.width * 0.6,
          ),
        );
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
