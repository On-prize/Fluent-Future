import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/services/local_storage_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // === BRAND COLOR PALETTE ===
  static const Color bgDeep = Color(0xFF0A0D14);
  static const Color bgSurface = Color(0xFF111827);
  static const Color accentViolet = Color(0xFF7C3AED);
  static const Color accentCyan = Color(0xFF06B6D4);
  static const Color textSecond = Color(0xFF94A3B8);

  // Simplified Controllers
  late AnimationController _mainController;
  late AnimationController _progressController;

  late Animation<double> _fadeAnim;
  late Animation<double> _scaleAnim;
  late Animation<double> _progressAnim;

  @override
  void initState() {
    super.initState();

    // Entrance Animation (Logo and Text)
    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnim = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _mainController, curve: Curves.easeIn));

    _scaleAnim = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _mainController, curve: Curves.easeIn));

    // Progress Bar Animation
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _progressAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _progressController, curve: Curves.easeInOut),
    );

    // Start Animations
    _mainController.forward();
    _progressController.forward();

    _navigateToNext();
  }

  @override
  void dispose() {
    _mainController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  void _navigateToNext() async {
    await Future.delayed(const Duration(seconds: 4));
    if (!mounted) return;
    
    final token = await LocalStorageService.getToken();
    if (token != null && token.isNotEmpty) {
      final savedLevel = await LocalStorageService.getLevel();
      if (savedLevel != null && savedLevel.isNotEmpty) {
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        Navigator.pushReplacementNamed(context, '/levelSplash');
      }
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgDeep,
      body: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _BackgroundPainter())),

          Center(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Core Logo
                  Image.asset(
                    'assets/images/fluent_future_logo.png',
                    fit: BoxFit.contain,
                  ),

                  // Brand Name
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [accentViolet, accentCyan],
                    ).createShader(bounds),
                    child: const Text(
                      "FLUENT FUTURE",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 4,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Your Journey to English Mastery",
                    style: TextStyle(
                      color: textSecond,
                      fontSize: 14,
                      letterSpacing: 1.2,
                    ),
                  ),

                  const SizedBox(height: 80),

                  // Progress Section
                  Column(
                    children: [
                      Container(
                        width: 200,
                        height: 3,
                        decoration: BoxDecoration(
                          color: bgSurface,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: AnimatedBuilder(
                          animation: _progressAnim,
                          builder: (_, __) => FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: _progressAnim.value,
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [accentViolet, accentCyan],
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "LOADING ASSETS",
                        style: TextStyle(
                          color: textSecond,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    // Top-left glow
    paint.shader =
        RadialGradient(
          colors: [
            const Color(0xFF7C3AED).withOpacity(0.1),
            Colors.transparent,
          ],
          radius: 0.8,
        ).createShader(
          Rect.fromCircle(
            center: Offset(size.width * 0.1, size.height * 0.1),
            radius: size.width,
          ),
        );
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    // Bottom-right glow
    paint.shader =
        RadialGradient(
          colors: [
            const Color(0xFF06B6D4).withOpacity(0.05),
            Colors.transparent,
          ],
          radius: 0.8,
        ).createShader(
          Rect.fromCircle(
            center: Offset(size.width * 0.9, size.height * 0.9),
            radius: size.width,
          ),
        );
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
