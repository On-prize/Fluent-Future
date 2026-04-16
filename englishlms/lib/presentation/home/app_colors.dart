import 'package:flutter/material.dart';

class AppColors {
  static const Color bgDeep       = Color(0xFF0A0D14);
  static const Color bgSurface    = Color(0xFF111827);
  static const Color bgElevated   = Color(0xFF1A2236);
  static const Color borderSubtle = Color(0xFF1F2D45);
  static const Color accentViolet = Color(0xFF7C3AED);
  static const Color accentCyan   = Color(0xFF06B6D4);
  static const Color accentMint   = Color(0xFF10B981);
  static const Color accentAmber  = Color(0xFFF59E0B);
  static const Color accentRose   = Color(0xFFF43F5E);
  static const Color textPrimary  = Color(0xFFF1F5F9);
  static const Color textSecond   = Color(0xFF94A3B8);
  static const Color textDim      = Color(0xFF475569);
}

extension ColorAlpha on Color {
  Color withValues({double alpha = 1.0}) => withOpacity(alpha);
}