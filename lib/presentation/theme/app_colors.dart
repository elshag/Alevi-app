import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF5A8DEE);
  static const Color background = Color(0xFFFAFAFA);
  static const Color textPrimary = Color(0xFF1D2433);
  static const Color textSecondary = Color(0xFF9CA3AF);
  static const Color border = Color(0xFFF3F4F6);
  static const Color cardBackground = Color(0xFFF9FAFB);
  static const Color lightBlue = Color(0xFFF0F5FF);
  static const Color priorityLow = Color(0xFF10B981);
  static const Color priorityMedium = Color(0xFFF59E0B);
  static const Color priorityHigh = Color(0xFFEF4444);
  static const Color morningColor = Color(0xFFFCD34D);
  static const Color afternoonColor = Color(0xFFFB923C);
  static const Color eveningColor = Color(0xFF818CF8);
  static const Color gradientIndigo = Color(0xFF6366F1);
  static const Color gradientPurple = Color(0xFF8B5CF6);
  static const Color gradientPurpleDark = Color(0xFF9333EA);
  static const Color white = Colors.white;

  // Login Screen Colors
  static const Color loginCardBackground = Colors.white;
  static const Color loginTextDark = Color(0xFF1D2433);
  static const Color loginTextGray = Color(0xFF6B7280);
  static const Color loginTextLightGray = Color(0xFF9CA3AF);
  static const Color loginButtonBackground = Color(0xFFF9FAFB);
  static const Color loginButtonBorder = Color(0xFFE5E7EB);
  static const Color loginButtonText = Color(0xFF374151);
  static const Color loginLoadingIndicator = Color(0xFF374151);
  static const Color googleBlue = Color(0xFF4285F4);
  static const Color shadowBlack = Colors.black;

  static Color shadowBlackOpacity(double opacity) =>
      shadowBlack.withOpacity(opacity);
}
