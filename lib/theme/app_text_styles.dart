

import 'package:flutter/material.dart';
import './app_colors.dart';

class AppTextStyles {
  static TextStyle get titleLarge => const TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static TextStyle get body => const TextStyle(
    fontSize: 16,
    color: AppColors.textPrimary,
  );

  static TextStyle get button => const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
  );
}