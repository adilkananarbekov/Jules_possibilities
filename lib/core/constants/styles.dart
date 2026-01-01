import 'package:flutter/material.dart';

class AppColors {
  static const background    = Color(0xFF0F0F0F);
  static const card         = Color(0xFF1A1A1A);
  static const primary      = Color(0xFFE60023);
  static const secondaryRed = Color(0xFFDC052A);
  static const white        = Color(0xFFFFFFFF);
  static const lightGray    = Color(0xFFA3A3A3);
  static const darkOverlay  = Color(0x66000000); // 40% opacity black
}

class AppSizes {
  static const double padding16 = 16;
  static const double padding12 = 12;
  static const double cardRadius = 20;
  static const double imageRadius = 12;
  static const double buttonSize = 48;
}

class AppTextStyles {
  static const headingLarge  = TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.white);
  static const headingMedium = TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.white);
  static const bodyRegular   = TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.white);
  static const caption       = TextStyle(fontSize: 14, color: AppColors.lightGray);
}
