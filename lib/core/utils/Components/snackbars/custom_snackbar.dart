import 'package:emam/core/managers/SizeManagers/space_padding_manager.dart';
import 'package:flutter/material.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

import '../../Colors/app_colors.dart';
import 'package:emam/core/managers/SizeManagers/space_sizebox_manager.dart';
import 'package:emam/core/managers/SizeManagers/round_size_manager.dart';
import 'package:emam/core/managers/SizeManagers/font_size_manager.dart';
import 'package:emam/core/managers/ColorsManager/color_manager.dart';

void showCustomSnackBar(
  BuildContext context, {
  required String message,
  bool isError = false,
}) {
  final bgColor = isError ? ColorManager.error : AppColors.primary;
  final icon = isError ? Icons.error : Icons.check_circle;

  showTopSnackBar(
    Overlay.of(context),
    Material(
      borderRadius: BorderRadius.circular(RoundSizeManager.r12),
      color: ColorManager.transparent, // transparent wrapper
      child: Container(
        margin:  EdgeInsets.symmetric(horizontal: SpacePaddingManager.spacePaddingW16),
        padding:  EdgeInsets.symmetric(horizontal: SpacePaddingManager.spacePaddingW16,
            vertical: SpacePaddingManager.spacePaddingH12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(RoundSizeManager.r12),
          boxShadow: [
            BoxShadow(
              color: ColorManager.black.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: ColorManager.white),
            SpaceSizeBoxManager.spaceH12,
            Expanded(
              child: Text(
                message,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style:  TextStyle(
                  color: ColorManager.white,
                  fontSize: FontSizeManager.fontSize16,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
    displayDuration: const Duration(seconds: 2),
  );
}
