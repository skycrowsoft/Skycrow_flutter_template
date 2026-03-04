import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../core/utils/Colors/app_colors.dart';
import '../../../../../core/utils/style/text_style.dart';
import 'package:emam/core/managers/ColorsManager/color_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_padding_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_sizebox_manager.dart';
import 'package:emam/core/utils/Components/TextApp/text_app.dart';
import 'package:emam/core/managers/SizeManagers/round_size_manager.dart';



class SocialLoginButton extends StatelessWidget {
  final String iconPath;
  final String title;
  final VoidCallback onPressed;
  final double? borderRadius;
  final TextStyle? textStyle;

  const SocialLoginButton({
    super.key,
    required this.iconPath,
    required this.title,
    required this.onPressed,
    this.borderRadius,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: SpacePaddingManager.spacePaddingH56,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(borderRadius ?? RoundSizeManager.r8),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: ColorManager.black.withOpacity(0.02),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          textDirection: TextDirection.ltr,
          children: [
            SvgPicture.asset(iconPath, width: SpacePaddingManager.spacePaddingW24, height: SpacePaddingManager.spacePaddingH24),
            SpaceSizeBoxManager.spaceH12,
            TextApp(text: 
              title,
              style:
                  textStyle ??
                  AppTextStyle.medium16.copyWith(color: AppColors.black),
            ),
          ],
        ),
      ),
    );
  }
}
