import 'package:flutter/material.dart';

abstract final class AppColors {
  // Accents (shared across Dark & Light)
  static const indigo = Color(0xFF6366F1);
  static const indigoDark = Color(0xFF4F46E5);
  static const emerald = Color(0xFF10B981);
  static const amber = Color(0xFFF59E0B);
  static const rose = Color(0xFFF43F5E);

  // Dark Mode
  static const darkCanvas = Color(0xFF0A0A0B);
  static const darkSurface = Color(0xFF121214);
  static const darkElevated = Color(0xFF18181B);
  static const darkCode = Color(0xFF09090B);
  static const darkBorder = Color(0xFF27272A);
  static const darkTextPrimary = Color(0xFFFAFAFA);
  static const darkTextSecondary = Color(0xFFA1A1AA);
  static const darkTextMuted = Color(0xFF71717A);

  // Light Mode
  static const lightCanvas = Color(0xFFF8FAFC);
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightElevated = Color(0xFFF1F5F9);
  static const lightCode = Color(0xFF0F172A);
  static const lightBorder = Color(0xFFE2E8F0);
  static const lightTextPrimary = Color(0xFF0F172A);
  static const lightTextSecondary = Color(0xFF475569);
  static const lightTextMuted = Color(0xFF94A3B8);
}
