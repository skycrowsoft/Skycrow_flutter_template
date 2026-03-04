import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/Colors/app_colors.dart';
import '../utils/Colors/text_colors.dart';
import '../managers/SizeManagers/font_size_manager.dart';
import 'package:emam/core/managers/SizeManagers/round_size_manager.dart';
import 'package:emam/core/managers/ColorsManager/color_manager.dart';

abstract class BaseAppTheme {
  ThemeData get themeDataLight;

  TextTheme get txtThemeLight;

  ThemeData get themeDataDark;

  TextTheme get txtThemeDark;
}

class LightAppTheme implements BaseAppTheme {
  /// The Light Theme
  @override
  ThemeData get themeDataLight {
    return ThemeData(
      useMaterial3: false,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
      ),
      primaryColor: AppColors.primary,
      brightness: Brightness.light,
      scaffoldBackgroundColor: ColorManager.white,
      // textTheme: txtThemeLight,
      cardTheme: ThemeData.light().cardTheme.copyWith(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(RoundSizeManager.r10),
        ),
      ),
      appBarTheme: ThemeData.light().appBarTheme.copyWith(
        elevation: 0,
        iconTheme: ThemeData.light().iconTheme.copyWith(
          color: const Color(0xFF101828),
        ),
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: Color(0xFF0F1728),
          fontSize: FontSizeManager.fontSize18,
          fontWeight: FontWeight.w600,
        ),
        backgroundColor: ColorManager.white,
      ),
    );
  }

  @override
  TextTheme get txtThemeLight => ThemeData.light().textTheme.copyWith(
    headlineLarge: ThemeData.light().textTheme.headlineLarge?.copyWith(
      color: TextColors.titleColor,
      fontSize: FontSizeManager.fontSize24,
    ),
    headlineMedium: ThemeData.light().textTheme.headlineMedium?.copyWith(
      color: TextColors.titleColor,
      fontSize: FontSizeManager.fontSize18,
    ),
    headlineSmall: ThemeData.light().textTheme.headlineMedium?.copyWith(
      color: TextColors.titleColor,
      fontSize: FontSizeManager.fontSize16,
    ),
    bodyLarge: ThemeData.light().textTheme.bodyLarge?.copyWith(
      color: TextColors.titleColor,
      fontSize: FontSizeManager.fontSize16,
    ),
    bodyMedium: ThemeData.light().textTheme.bodyMedium?.copyWith(
      color: TextColors.titleColor,
      fontSize: FontSizeManager.fontSize14,
    ),
    bodySmall: ThemeData.light().textTheme.bodySmall?.copyWith(
      color: TextColors.titleColor,
      fontSize: FontSizeManager.fontSize12,
    ),
    titleLarge: ThemeData.light().textTheme.titleMedium?.copyWith(
      fontSize: FontSizeManager.fontSize16,
      color: TextColors.titleColor,
    ),
    titleMedium: ThemeData.light().textTheme.titleMedium?.copyWith(
      fontSize: FontSizeManager.fontSize14,
      color: TextColors.titleColor,
    ),
    titleSmall: ThemeData.light().textTheme.titleMedium?.copyWith(
      fontSize: FontSizeManager.fontSize12,
      color: TextColors.titleColor,
    ),
    // for subtitle
    labelLarge: ThemeData.light().textTheme.labelLarge?.copyWith(
      fontSize: FontSizeManager.fontSize14,
      color: TextColors.titleColor,
    ),
    labelMedium: ThemeData.light().textTheme.labelMedium?.copyWith(
      fontSize: FontSizeManager.fontSize12,
      color: TextColors.titleColor,
    ),
    labelSmall: ThemeData.light().textTheme.labelSmall?.copyWith(
      fontSize: FontSizeManager.fontSize10,
      color: TextColors.titleColor,
    ),
  );

  @override
  TextTheme get txtThemeDark => txtThemeLight;

  @override
  ThemeData get themeDataDark => themeDataLight;
}
