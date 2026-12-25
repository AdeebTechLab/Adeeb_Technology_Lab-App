import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// String Extensions
extension StringExtension on String {
  /// Capitalize first letter
  String get capitalize => '${this[0].toUpperCase()}${substring(1)}';

  /// Extract YouTube video ID from URL
  String? get youtubeVideoId {
    final uri = Uri.tryParse(this);
    if (uri == null) return null;

    // Handle youtu.be links
    if (uri.host.contains('youtu.be')) {
      return uri.pathSegments.isNotEmpty ? uri.pathSegments.first : null;
    }

    // Handle youtube.com links
    if (uri.host.contains('youtube.com')) {
      return uri.queryParameters['v'];
    }

    return null;
  }

  /// Check if string is a valid YouTube URL
  bool get isYoutubeUrl {
    final pattern = RegExp(
      r'^(https?:\/\/)?(www\.)?(youtube\.com\/watch\?v=|youtu\.be\/|youtube\.com\/embed\/)[\w-]+',
      caseSensitive: false,
    );
    return pattern.hasMatch(this);
  }
}

/// Color Extensions
extension ColorExtension on Color {
  /// With custom opacity (0.0 to 1.0)
  Color withCustomOpacity(double opacity) {
    return withValues(alpha: opacity);
  }
}

/// BuildContext Extensions
extension BuildContextExtension on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  double get screenHeight => mediaQuery.size.height;
  double get screenWidth => mediaQuery.size.width;
  bool get isDarkMode => theme.brightness == Brightness.dark;

  /// Show snackbar with consistent styling
  void showAppSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? AppColors.error : AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(16),
      ),
    );
  }
}

/// Duration Extensions
extension DurationExtension on Duration {
  String get formatted {
    final minutes = inMinutes;
    final seconds = inSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }
}

/// Double Extensions
extension DoubleExtension on double {
  /// Convert to responsive width based on screen size
  double responsiveWidth(BuildContext context) {
    return this * context.screenWidth / 375; // Based on iPhone 14 width
  }
}
