import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../core/utils/Colors/app_colors.dart';
import '../../../../../core/utils/style/text_style.dart';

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
        height: 56.h,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          textDirection: TextDirection.ltr,
          children: [
            SvgPicture.asset(iconPath, width: 24.w, height: 24.w),
            12.horizontalSpace,
            Text(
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
