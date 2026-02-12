import 'package:flutter/material.dart';

// Constantes pour maintenir la cohérence du design
class AppColors {
  static const Color primaryBlue = Color(0xFF2563EB);
  static const Color lightBlue = Color(0xFF60A5FA);
  static const Color darkGrey = Color(0xFF1F2937);
  static const Color lightGrey = Color(0xFFF3F4F6);
  static const Color errorRed = Color(0xFFEF4444);
  static const Color successGreen = Color(0xFF10B981);
}

class AppTextStyles {
  static const TextStyle heading = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.darkGrey,
  );

  static const TextStyle body = TextStyle(
    fontSize: 16,
    color: AppColors.darkGrey,
  );

  static const TextStyle button = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );
}