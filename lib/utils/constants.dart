import 'package:flutter/material.dart';

class AppConstants {
  // ── Warna Aksen (sama di kedua tema) ──────────────────────
  static const Color accentColor     = Color(0xFF0EA5E9);
  static const Color accentSecondary = Color(0xFF818CF8);
  static const Color successColor    = Color(0xFF34D399);

  // ── Dark Theme Colors ─────────────────────────────────────
  static const Color primaryColor   = Color(0xFF0F172A);
  static const Color secondaryColor = Color(0xFF1E293B);
  static const Color cardColor      = Color(0xFF1E293B);
  static const Color surfaceColor   = Color(0xFF0F172A);
  static const Color textPrimary    = Color(0xFFF1F5F9);
  static const Color textSecondary  = Color(0xFF94A3B8);
  static const Color borderColor    = Color(0xFF334155);

  // ── Light Theme Colors ────────────────────────────────────
  static const Color lightPrimary       = Color(0xFFF1F5F9);
  static const Color lightSecondary     = Color(0xFFFFFFFF);
  static const Color lightBorder        = Color(0xFFE2E8F0);
  static const Color lightTextPrimary   = Color(0xFF0F172A);
  static const Color lightTextSecondary = Color(0xFF64748B);

  // ── Dark Theme Colors (alias eksplisit) ───────────────────
  static const Color darkPrimary       = Color(0xFF0F172A);
  static const Color darkSecondary     = Color(0xFF1E293B);
  static const Color darkBorder        = Color(0xFF334155);
  static const Color darkTextPrimary   = Color(0xFFF1F5F9);
  static const Color darkTextSecondary = Color(0xFF94A3B8);

  // ── Helper: pilih warna sesuai tema ───────────────────────
  static Color bgPrimary(bool isDark)    => isDark ? darkPrimary       : lightPrimary;
  static Color bgSecondary(bool isDark)  => isDark ? darkSecondary     : lightSecondary;
  static Color borderCol(bool isDark)    => isDark ? darkBorder        : lightBorder;
  static Color txtPrimary(bool isDark)   => isDark ? darkTextPrimary   : lightTextPrimary;
  static Color txtSecondary(bool isDark) => isDark ? darkTextSecondary : lightTextSecondary;

  // ── Gradients ─────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF0EA5E9), Color(0xFF818CF8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient kubusGradient = LinearGradient(
    colors: [Color(0xFF0EA5E9), Color(0xFF0284C7)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient tabungGradient = LinearGradient(
    colors: [Color(0xFF818CF8), Color(0xFF6366F1)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient kerucutGradient = LinearGradient(
    colors: [Color(0xFF34D399), Color(0xFF059669)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ── Font ──────────────────────────────────────────────────
  static const String fontFamily = 'Outfit';

  // ── Padding ───────────────────────────────────────────────
  static const double paddingSmall  = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge  = 24.0;
  static const double paddingXLarge = 32.0;

  // ── Border Radius ─────────────────────────────────────────
  static const double radiusSmall  = 8.0;
  static const double radiusMedium = 16.0;
  static const double radiusLarge  = 24.0;
}