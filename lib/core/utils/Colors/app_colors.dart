import 'package:flutter/material.dart';

import '../../managers/ColorsManager/color_manager.dart';

class AppColors {
  // Brand
  static const Color primary = Color(ColorManager.primary);
  static const Color secondary = Color(ColorManager.secondary);
  static const Color accent = Color(ColorManager.accent);

  // Surfaces & Backgrounds
  static const Color white = Color(ColorManager.white);
  static const Color mainBackground = Color(ColorManager.white);
  static const Color scaffoldBackground = Color(ColorManager.offWhite);
  static const Color inputBackground = Color(ColorManager.grey50);

  // Neutral / Lines
  static const Color border = Color(ColorManager.grey200);
  static const Color divider = Color(ColorManager.grey100);
  static const Color transparent = Colors.transparent;

  // Text Colors
  static const Color black = Color(ColorManager.grey900);
  static const Color charcoal = Color(ColorManager.grey800);
  static const Color grey = Color(ColorManager.grey500);
  static const Color hintText = Color(ColorManager.grey400);

  // Status
  static const Color success = Color(ColorManager.success);
  static const Color error = Color(ColorManager.error);
  static const Color warning = Color(ColorManager.warning);
  static const Color info = Color(ColorManager.info);

  // Constants
  static const Color black87 = Colors.black87;
}
