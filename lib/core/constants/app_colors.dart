import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF6366F1); // Indigo
  static const Color primaryDark = Color(0xFF4F46E5);
  static const Color primaryLight = Color(0xFF818CF8);

  // Secondary Colors
  static const Color secondary = Color(0xFFEC4899); // Pink
  static const Color secondaryDark = Color(0xFFDB2777);
  static const Color secondaryLight = Color(0xFFF472B6);

  // Background Colors
  static const Color backgroundDark = Color(0xFF0F0F0F);
  static const Color backgroundLight = Color(0xFFFAFAFA);
  static const Color surfaceDark = Color(0xFF1A1A1A);
  static const Color surfaceLight = Color(0xFFFFFFFF);

  // Card Colors
  static const Color cardDark = Color(0xFF262626);
  static const Color cardLight = Color(0xFFFFFFFF);

  // Text Colors
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textPrimaryLight = Color(0xFF1F2937);
  static const Color textSecondaryDark = Color(0xFFB3B3B3);
  static const Color textSecondaryLight = Color(0xFF6B7280);
  static const Color textTertiaryDark = Color(0xFF737373);
  static const Color textTertiaryLight = Color(0xFF9CA3AF);

  // Status Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Accent Colors
  static const Color accent1 = Color(0xFFFBBF24); // Gold/Yellow
  static const Color accent2 = Color(0xFF8B5CF6); // Purple
  static const Color accent3 = Color(0xFF06B6D4); // Cyan

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [Color(0xFF1A1A1A), Color(0xFF0F0F0F)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF262626), Color(0xFF1F1F1F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Overlay Colors
  static const Color overlayDark = Color(0x99000000);
  static const Color overlayLight = Color(0x33000000);
  static const Color scrimDark = Color(0xCC000000);

  // Divider Colors
  static const Color dividerDark = Color(0xFF2D2D2D);
  static const Color dividerLight = Color(0xFFE5E7EB);

  // Rating Color
  static const Color ratingGold = Color(0xFFFBBF24);

  // Shimmer Colors
  static const Color shimmerBase = Color(0xFF2D2D2D);
  static const Color shimmerHighlight = Color(0xFF3D3D3D);

  // Country Badge Colors
  static const Color koreanBadge = Color(0xFFEF4444);
  static const Color chineseBadge = Color(0xFFF59E0B);
  static const Color japaneseBadge = Color(0xFFEC4899);
  static const Color thaiBadge = Color(0xFF8B5CF6);
  static const Color taiwanBadge = Color(0xFF06B6D4);
  static const Color philippinesBadge = Color(0xFF10B981);

  // Genre Badge Colors
  static const Map<String, Color> genreColors = {
    'Romance': Color(0xFFEC4899),
    'Comedy': Color(0xFFFBBF24),
    'Action': Color(0xFFEF4444),
    'Drama': Color(0xFF8B5CF6),
    'Thriller': Color(0xFF6366F1),
    'Fantasy': Color(0xFF06B6D4),
    'Horror': Color(0xFF991B1B),
    'Mystery': Color(0xFF4C1D95),
    'Historical': Color(0xFFA16207),
    'School': Color(0xFF059669),
  };

  static Color getCountryColor(String country) {
    switch (country.toLowerCase()) {
      case 'korea':
      case 'korean':
        return koreanBadge;
      case 'china':
      case 'chinese':
        return chineseBadge;
      case 'japan':
      case 'japanese':
        return japaneseBadge;
      case 'thailand':
      case 'thai':
        return thaiBadge;
      case 'taiwan':
      case 'taiwanese':
        return taiwanBadge;
      case 'philippines':
      case 'filipino':
        return philippinesBadge;
      default:
        return primary;
    }
  }

  static Color getGenreColor(String genre) {
    return genreColors[genre] ?? primary;
  }
}
