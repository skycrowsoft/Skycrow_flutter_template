import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Colors/text_colors.dart';
import '../../../gen/fonts.gen.dart';
import 'package:emam/core/managers/SizeManagers/font_size_manager.dart';

class AppTextStyle {
  static TextStyle get bold24 => TextStyle(
    fontSize: FontSizeManager.fontSize24,
    fontWeight: FontWeight.w700,
    color: TextColors.black,
    fontFamily: FontFamily.iBMPlexSansArabic,
  );

  static TextStyle get bold24Black => bold24;

  static TextStyle get regular16 => TextStyle(
    fontSize: FontSizeManager.fontSize16,
    fontWeight: FontWeight.w400,
    color: TextColors.secondary,
    fontFamily: FontFamily.iBMPlexSansArabic,
  );

  static TextStyle get medium16 => TextStyle(
    fontSize: FontSizeManager.fontSize16,
    fontWeight: FontWeight.w500,
    color: TextColors.secondary,
    fontFamily: FontFamily.iBMPlexSansArabic,
  );

  static TextStyle get medium14 => TextStyle(
    fontSize: FontSizeManager.fontSize14,
    fontWeight: FontWeight.w500,
    color: TextColors.secondary,
    fontFamily: FontFamily.iBMPlexSansArabic,
  );

  static TextStyle get regular14 => TextStyle(
    fontSize: FontSizeManager.fontSize14,
    fontWeight: FontWeight.w400,
    color: TextColors.secondary,
    fontFamily: FontFamily.iBMPlexSansArabic,
  );

  static TextStyle get semiBold14 => TextStyle(
    fontSize: FontSizeManager.fontSize14,
    fontWeight: FontWeight.w600,
    color: TextColors.primary,
    fontFamily: FontFamily.iBMPlexSansArabic,
  );

  static TextStyle get regular12 => TextStyle(
    fontSize: FontSizeManager.fontSize12,
    fontWeight: FontWeight.w400,
    color: TextColors.secondary,
    fontFamily: FontFamily.iBMPlexSansArabic,
  );
}
