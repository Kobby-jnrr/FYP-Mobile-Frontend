import 'package:flutter/material.dart';

abstract final class AppColors {
  // Primary
  static const Color primary = Color(0xFF1A3C6E);
  static const Color primaryDark = Color(0xFF0F2847);
  static const Color primaryLight = Color(0xFF2E5EA3);

  // Accent
  static const Color accent = Color(0xFFD32F2F);
  static const Color accentLight = Color(0xFFEF5350);

  // Surface & Background
  static const Color background = Color(0xFFF0F4FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceLight = Color(0xFFF8FAFF);
  static const Color cardBackground = Color(0xFFFFFFFF);

  // Text
  static const Color textPrimary = Color(0xFF1A1F36);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textLight = Color(0xFF9CA3AF);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textOnAccent = Color(0xFFFFFFFF);

  // Action Card Colors
  static const Color cardPurple = Color(0xFF6C4FB5);
  static const Color cardTeal = Color(0xFF2A9D8F);
  static const Color cardOrange = Color(0xFFF0922E);
  static const Color cardBlue = Color(0xFF2563A8);

  // Status Colors
  static const Color statusPending = Color(0xFFF59E0B);
  static const Color statusPendingBg = Color(0xFFFEF3C7);
  static const Color statusInReview = Color(0xFF3B82F6);
  static const Color statusInReviewBg = Color(0xFFDBEAFE);
  static const Color statusResolved = Color(0xFF10B981);
  static const Color statusResolvedBg = Color(0xFFD1FAE5);

  // Emergency
  static const Color emergency = Color(0xFFD32F2F);
  static const Color emergencyLight = Color(0xFFFFEBEE);

  // Gradient colors for resource/emergency cards
  static const Color gradientBlueStart = Color(0xFF4A90D9);
  static const Color gradientBlueEnd = Color(0xFF1A3C6E);
  static const Color gradientOrangeStart = Color(0xFFFBB040);
  static const Color gradientOrangeEnd = Color(0xFFF07C2E);
  static const Color gradientTealStart = Color(0xFF56CCB8);
  static const Color gradientTealEnd = Color(0xFF2A9D8F);
  static const Color gradientPurpleStart = Color(0xFF9B7FD4);
  static const Color gradientPurpleEnd = Color(0xFF6C4FB5);
  static const Color gradientRedStart = Color(0xFFEF5350);
  static const Color gradientRedEnd = Color(0xFFD32F2F);

  // Misc
  static const Color divider = Color(0xFFE5E7EB);
  static const Color border = Color(0xFFE0E0E0);
  static const Color shadow = Color(0x1A000000);
  static const Color chipSelected = Color(0xFFD32F2F);
  static const Color chipUnselected = Color(0xFFF3F4F6);
  static const Color toggleActive = Color(0xFF1A3C6E);
  static const Color iconDefault = Color(0xFF6B7280);
}
