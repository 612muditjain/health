import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary Gradient Colors - Vibrant Health Theme
  static const Color primaryGradientStart = Color(0xFF667EEA);
  static const Color primaryGradientEnd = Color(0xFF764BA2);
  
  // Secondary Gradient - Energy & Vitality
  static const Color secondaryGradientStart = Color(0xFF11998E);
  static const Color secondaryGradientEnd = Color(0xFF38EF7D);
  
  // Accent Gradient - Warmth & Motivation
  static const Color accentGradientStart = Color(0xFFFC466B);
  static const Color accentGradientEnd = Color(0xFF3F5EFB);
  
  // Health Metric Colors
  static const Color heartRateColor = Color(0xFFFF6B6B);
  static const Color stepsColor = Color(0xFF4ECDC4);
  static const Color waterColor = Color(0xFF45B7D1);
  static const Color weightColor = Color(0xFFFFA726);
  static const Color bmiColor = Color(0xFF7C4DFF);
  static const Color bloodPressureColor = Color(0xFFE91E63);
  static const Color bloodSugarColor = Color(0xFF9C27B0);
  static const Color sleepColor = Color(0xFF3F51B5);
  static const Color caloriesColor = Color(0xFFFF5722);
  
  // Light Theme Colors
  static const Color lightBackground = Color(0xFFF8FAFF);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightText = Color(0xFF1A1D26);
  static const Color lightTextSecondary = Color(0xFF6B7280);
  static const Color lightDivider = Color(0xFFE5E7EB);
  static const Color lightShadow = Color(0x1A000000);
  
  // Dark Theme Colors
  static const Color darkBackground = Color(0xFF0D1117);
  static const Color darkSurface = Color(0xFF161B22);
  static const Color darkCard = Color(0xFF21262D);
  static const Color darkText = Color(0xFFF0F6FC);
  static const Color darkTextSecondary = Color(0xFF8B949E);
  static const Color darkDivider = Color(0xFF30363D);
  static const Color darkShadow = Color(0x40000000);
  
  // Glassmorphism Colors
  static const Color glassLight = Color(0x40FFFFFF);
  static const Color glassDark = Color(0x30FFFFFF);
  static const Color glassBorder = Color(0x20FFFFFF);
  
  // Status Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);
  
  // Social Colors
  static const Color google = Color(0xFFDB4437);
  static const Color facebook = Color(0xFF4267B2);
  static const Color apple = Color(0xFF000000);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryGradientStart, primaryGradientEnd],
  );
  
  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [secondaryGradientStart, secondaryGradientEnd],
  );
  
  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accentGradientStart, accentGradientEnd],
  );
  
  static const LinearGradient darkBackgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF1A1A2E),
      Color(0xFF16213E),
      Color(0xFF0F3460),
    ],
  );
  
  static const LinearGradient lightBackgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFF8FAFF),
      Color(0xFFEEF2FF),
      Color(0xFFE0E7FF),
    ],
  );
  
  static const LinearGradient cardGradientLight = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFFFFFF),
      Color(0xFFF8FAFF),
    ],
  );
  
  static const LinearGradient cardGradientDark = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF21262D),
      Color(0xFF161B22),
    ],
  );
  
  // Health Card Gradients
  static LinearGradient heartRateGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [heartRateColor.withOpacity(0.8), heartRateColor],
  );
  
  static LinearGradient stepsGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [stepsColor.withOpacity(0.8), stepsColor],
  );
  
  static LinearGradient waterGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [waterColor.withOpacity(0.8), waterColor],
  );
  
  static LinearGradient weightGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [weightColor.withOpacity(0.8), weightColor],
  );
}
