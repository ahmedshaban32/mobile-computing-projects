import 'package:flutter/material.dart';

class AppColors {
  // ── Primary Palette ────────────────────────────────────────
  static const Color primary = Color(0xFF7C3AED); // Vivid Purple
  static const Color primaryLight = Color(0xFFEDE9FE); // Soft Lavender bg
  static const Color primaryDark = Color(0xFF5B21B6); // Deep Violet
  static const Color accent = Color(0xFFA78BFA); // Light Purple

  // ── Neutral Palette ────────────────────────────────────────
  static const Color background = Color(0xFFF5F5F5); // Light Grey bg
  static const Color cardBg = Color(0xFFFFFFFF); // White card
  static const Color inputBg = Color(0xFFF0F0F5); // Input field bg
  static const Color divider = Color(0xFFEEEEEE);

  // ── Text Colors ────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF1A1A2E); // Near black
  static const Color textSecondary = Color(0xFF9CA3AF); // Grey subtitle
  static const Color textOnPurple = Color(0xFFFFFFFF);

  // ── Status Colors ──────────────────────────────────────────
  static const Color completed = Color(0xFF7C3AED); // Purple check
  static const Color pending = Color(0xFFE5E7EB); // Grey circle
  static const Color danger = Color(0xFFEF4444); // Red delete
  static const Color badgeBg = Color(0xFFEDE9FE); // Badge background
}

class AppStrings {
  static const String appTitle = 'My To-Do List';
  static const String inputHint = 'Enter your goal...';
  static const String addButton = 'Add Goal';
  static const String emptyMsg = 'Stay organized, stay productive';
  static const String todayTasks = "Today's Tasks";
  static const String clearAll = 'Clear All';
  static const String pending = 'Pending';
}
