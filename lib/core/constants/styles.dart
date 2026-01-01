import 'package:flutter/material.dart';

class AppColors {
  // From design specifications
  static const Color kBackgroundColor = Color(0xFF0F0F0F);
  static const Color kCardColor = Color(0xFF1A1A1A);
  static const Color kPrimaryColor = Color(0xFFE60023); // Pinterest Red
  static const Color kSecondaryRed = Color(0xFFDC052A);
  static const Color kWhite = Color(0xFFFFFFFF);
  static const Color kLightGray = Color(0xFFA3A3A3);
  static const Color kDarkOverlay = Color.fromRGBO(0, 0, 0, 0.4); // 40% opacity
  static const Color kTransparent = Colors.transparent;
}

class AppTextStyles {
  // Typography
  static const TextStyle headingLarge = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.kWhite,
  );

  static const TextStyle headingMedium = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.kWhite,
  );

  static const TextStyle bodyRegular = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500, // Medium
    color: AppColors.kWhite,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.kLightGray,
  );

  static const TextStyle navLabel = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );
}

class AppSpacing {
  static const double kPadding16 = 16.0;
  static const double kPadding12 = 12.0;
  static const double kPadding8 = 8.0;
  static const double kPadding4 = 4.0;
  static const double kPadding20 = 20.0; // Between rows of cards

  static const double kCardSpacing = 16.0; // Horizontal between cards
}

class AppRadius {
  static const double kRadius20 = 20.0;
  static const double kRadius12 = 12.0;
  static const double kRadius32 = 32.0;
  static const double kRadiusCircle = 100.0;
}
