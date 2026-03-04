import 'package:flutter/material.dart';

import '../../managers/ColorsManager/color_manager.dart';

class AppColors {
  // Brand
  static const Color primary = ColorManager.primary;
  static const Color secondary = ColorManager.secondary;
  static const Color accent = ColorManager.accent;

  // Surfaces & Backgrounds
  static const Color white = ColorManager.white;
  static const Color mainBackground = ColorManager.white;
  static const Color scaffoldBackground = ColorManager.offWhite;
  static const Color inputBackground = ColorManager.grey50;

  // Neutral / Lines
  static const Color border = ColorManager.grey200;
  static const Color divider = ColorManager.grey100;
  static const Color transparent = ColorManager.transparent;

  // Text Colors
  static const Color black = ColorManager.grey900;
  static const Color charcoal = ColorManager.grey800;
  static const Color grey = ColorManager.grey500;
  static const Color hintText = ColorManager.grey400;

  // Status
  static const Color success = ColorManager.success;
  static const Color error = ColorManager.error;
  static const Color warning = ColorManager.warning;
  static const Color info = ColorManager.info;

  // Constants
  static const Color black87 = ColorManager.black87;
}
