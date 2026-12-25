import 'package:flutter/material.dart';

/// App Color System — Dark & Light Premium + Glassmorphism
/// Follows 60-30-10 rule & WCAG AA contrast standards
/// NEW COLOR SCHEME: Navy Blue #222D38, White #FFFFFF, Orange #FF8E01
abstract final class AppColors {
  // ═══════════════════════════════════════════════════════
  // BACKGROUNDS (65% — Neutral)
  // ═══════════════════════════════════════════════════════
  // Dark Theme: Navy Blue #222D38 (65%)
  static const Color background = Color(0xFF222D38); // Main dark background
  static const Color backgroundElevated = Color(0xFF2A3642); // Slightly lighter
  static const Color surface = Color(0xFF2E3A47); // Card/surface background
  static const Color surfaceHigh = Color(0xFF364352); // Elevated surfaces
  static const Color cardBackground = Color(0xFF2E3A47); // Card background

  // Light Theme: White #FFFFFF (65%)
  static const Color backgroundLight = Color(0xFFFFFFFF); // Main light background
  static const Color backgroundElevatedLight = Color(0xFFF8F9FA); // Slightly off-white
  static const Color surfaceLight = Color(0xFFFFFFFF); // Card/surface background
  static const Color surfaceHighLight = Color(0xFFF1F5F9); // Elevated surfaces
  static const Color cardBackgroundLight = Color(0xFFFFFFFF); // Card background

  // ═══════════════════════════════════════════════════════
  // GLASS TOKENS
  // ═══════════════════════════════════════════════════════
  static const Color glassBg = Color(0x0DFFFFFF); // 5% white
  static const Color glassBgLight = Color(0x0A000000); // 4% black
  static const Color glassBorder = Color(0x1AFFFFFF); // 10% white
  static const Color glassBorderLight = Color(0x1A000000); // 10% black
  static const Color glassHighlight = Color(0x0FFFFFFF); // 6% white
  static const Color glassHighlightLight = Color(0x0F000000); // 6% black
  static const Color glassOverlay = Color(0xD9222D38); // 85% navy blue

  // ═══════════════════════════════════════════════════════
  // TEXT (Hierarchy: Primary → Secondary → Muted)
  // ═══════════════════════════════════════════════════════
  // Dark Theme: White #FFFFFF (25%)
  static const Color textPrimary = Color(0xFFFFFFFF); // Pure white
  static const Color textSecondary = Color(0xB3FFFFFF); // 70% white
  static const Color textMuted = Color(0x80FFFFFF); // 50% white
  static const Color textDisabled = Color(0x40FFFFFF); // 25% white
  static const Color textOnPrimary = Color(0xFFFFFFFF); // White on orange

  // Light Theme: Navy Blue #222D38 (25%)
  static const Color textPrimaryLight = Color(0xFF222D38); // Pure navy
  static const Color textSecondaryLight = Color(0xB3222D38); // 70% navy
  static const Color textMutedLight = Color(0x80222D38); // 50% navy
  static const Color textDisabledLight = Color(0x40222D38); // 25% navy

  // ═══════════════════════════════════════════════════════
  // ACCENT (10% — CTA, Highlights)
  // ═══════════════════════════════════════════════════════
  // Orange #FF8E01 (10%)
  static const Color primary = Color(0xFFFF8E01); // Orange
  static const Color primaryDark = Color(0xFFE68001); // Darker orange
  static const Color primaryLight = Color(0xFFFFA333); // Lighter orange
  static const Color accentGlow = Color(0x4DFF8E01); // 30% orange glow

  // ═══════════════════════════════════════════════════════
  // SECONDARY ACCENTS
  // ═══════════════════════════════════════════════════════
  static const Color cyan = Color(0xFF00BCD4);
  static const Color emerald = Color(0xFF4CAF50);
  static const Color amber = Color(0xFFFF9800);
  static const Color rose = Color(0xFFF44336);

  // ═══════════════════════════════════════════════════════
  // STATUS COLORS
  // ═══════════════════════════════════════════════════════
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF1E88E5);

  // ═══════════════════════════════════════════════════════
  // BORDERS
  // ═══════════════════════════════════════════════════════
  static const Color borderSubtle = Color(0x0FFFFFFF); // 6% white
  static const Color borderSubtleLight = Color(0x0F000000); // 6% black
  static const Color borderDefault = Color(0x1AFFFFFF); // 10% white
  static const Color borderDefaultLight = Color(0x1A000000); // 10% black
  static const Color borderStrong = Color(0x2EFFFFFF); // 18% white
  static const Color borderStrongLight = Color(0x2E000000); // 18% black

  // ═══════════════════════════════════════════════════════
  // BADGES
  // ═══════════════════════════════════════════════════════
  static const Color badgeRed = Color(0xFFF44336);
  static const Color badgeGreen = Color(0xFF4CAF50);

  // ═══════════════════════════════════════════════════════
  // HERO GRADIENTS
  // ═══════════════════════════════════════════════════════
  static const Color heroGradientStart = Color(0xFF222D38);
  static const Color heroGradientMid = Color(0xFF2A3642);
  static const Color heroGradientEnd = Color(0xFF2E3A47);
  static const Color heroGradientStartLight = Color(0xFFFFFFFF);
  static const Color heroGradientMidLight = Color(0xFFF8F9FA);
  static const Color heroGradientEndLight = Color(0xFFF1F5F9);

  // ═══════════════════════════════════════════════════════
  // MESH GRADIENT BACKGROUNDS
  // ═══════════════════════════════════════════════════════
  static const Color meshPurple = Color(0x26FF8E01); // 15% orange
  static const Color meshBlue = Color(0x1A222D38); // 10% navy
  static const Color meshCyan = Color(0x1400BCD4); // 8% cyan
  static const Color meshPurpleLight = Color(0x0DFF8E01); // 5% orange
  static const Color meshBlueLight = Color(0x0A222D38); // 5% navy
  static const Color meshCyanLight = Color(0x0800BCD4); // 3% cyan

  // ═══════════════════════════════════════════════════════
  // CATEGORY COLORS (Desaturated for dark mode)
  // ═══════════════════════════════════════════════════════
  static const Color phoneBlue = Color(0xFF1E88E5);
  static const Color computerOrange = Color(0xFFFF9800);
  static const Color internetGreen = Color(0xFF4CAF50);
  static const Color photoshopPurple = Color(0xFF7C4DFF);
  static const Color aiRed = Color(0xFFF44336);

  static const Color phoneBlueBg = Color(0x1A1E88E5);
  static const Color computerOrangeBg = Color(0x1AFF9800);
  static const Color internetGreenBg = Color(0x1A4CAF50);
  static const Color photoshopPurpleBg = Color(0x1A7C4DFF);
  static const Color aiRedBg = Color(0x1AF44336);

  // Light mode category backgrounds
  static const Color phoneBlueBgLight = Color(0xFFE3F2FD);
  static const Color computerOrangeBgLight = Color(0xFFFFF3E0);
  static const Color internetGreenBgLight = Color(0xFFE8F5E9);
  static const Color photoshopPurpleBgLight = Color(0xFFEDE7F6);
  static const Color aiRedBgLight = Color(0xFFFFEBEE);

  // All Courses Category Colors
  static const Color corelDrawBrown = Color(0xFFA3846E);
  static const Color corelDrawBrownBg = Color(0x1AA3846E);
  static const Color teal = Color(0xFF00BCD4);
  static const Color tealBg = Color(0x1A00BCD4);
  static const Color deepOrange = Color(0xFFFF9800);
  static const Color deepOrangeBg = Color(0x1AFF9800);
  static const Color lime = Color(0xFF8BC34A);
  static const Color limeBg = Color(0x1A8BC34A);
  static const Color indigo = Color(0xFF3F51B5);
  static const Color indigoBg = Color(0x1A3F51B5);
  static const Color cyanCat = Color(0xFF00BCD4);
  static const Color cyanCatBg = Color(0x1A00BCD4);
  static const Color pink = Color(0xFFE91E63);
  static const Color pinkBg = Color(0x1AE91E63);
  static const Color amberCat = Color(0xFFFFC107);
  static const Color amberCatBg = Color(0x1AFFC107);
  static const Color blueGrey = Color(0xFF94A3B8);
  static const Color blueGreyBg = Color(0x1A94A3B8);
  static const Color lightGreen = Color(0xFF66BB6A);
  static const Color lightGreenBg = Color(0x1A66BB6A);
  static const Color purple = Color(0xFF9C27B0);
  static const Color purpleBg = Color(0x1A9C27B0);
  static const Color orange = Color(0xFFFF9800);
  static const Color orangeBg = Color(0x1AFF9800);
  static const Color brown = Color(0xFF795548);
  static const Color brownBg = Color(0x1A795548);
  static const Color darkBlue = Color(0xFF3F51B5);
  static const Color darkBlueBg = Color(0x1A3F51B5);
  static const Color maroon = Color(0xFFE91E63);
  static const Color maroonBg = Color(0x1AE91E63);
  static const Color olive = Color(0xFF8BC34A);
  static const Color oliveBg = Color(0x1A8BC34A);
  static const Color navy = Color(0xFF1E88E5);
  static const Color navyBg = Color(0x1A1E88E5);
  static const Color coral = Color(0xFFFF5722);
  static const Color coralBg = Color(0x1AFF5722);
  static const Color gold = Color(0xFFFFC107);
  static const Color goldBg = Color(0x1AFFC107);
  static const Color silver = Color(0xFF94A3B8);
  static const Color silverBg = Color(0x1A94A3B8);
  static const Color ruby = Color(0xFFE91E63);
  static const Color rubyBg = Color(0x1AE91E63);
  static const Color emeraldCat = Color(0xFF4CAF50);
  static const Color emeraldCatBg = Color(0x1A4CAF50);
  static const Color sapphire = Color(0xFF1E88E5);
  static const Color sapphireBg = Color(0x1A1E88E5);

  // ═══════════════════════════════════════════════════════
  // SHADOWS
  // ═══════════════════════════════════════════════════════
  static const Color shadowLight = Color(0x1A000000); // 10% black
  static const Color shadowMedium = Color(0x33000000); // 20% black
  static const Color shadowHeavy = Color(0x59000000); // 35% black
  static const Color shadowLightLight = Color(0x0A000000); // 4% black
  static const Color shadowMediumLight = Color(0x14000000); // 8% black
  static const Color shadowHeavyLight = Color(0x1F000000); // 12% black

  // ═══════════════════════════════════════════════════════
  // DIVIDER
  // ═══════════════════════════════════════════════════════
  static const Color divider = Color(0x1AFFFFFF);
  static const Color dividerLight = Color(0x1A000000);

  // ═══════════════════════════════════════════════════════
  // BACKWARD COMPATIBILITY ALIASES
  // ═══════════════════════════════════════════════════════
  static const Color textHint = textMuted;
  static const Color borderLight = borderSubtle;
  static const Color borderMedium = borderDefault;
  static const Color shadow = shadowLight;

  // ═══════════════════════════════════════════════════════
  // BOTTOM NAV
  // ═══════════════════════════════════════════════════════
  static const Color bottomNavBackground = Color(0x0DFFFFFF);
  static const Color bottomNavBorder = Color(0x0FFFFFFF);
  static const Color bottomNavBackgroundLight = Color(0x0A000000);
  static const Color bottomNavBorderLight = Color(0x0F000000);
}