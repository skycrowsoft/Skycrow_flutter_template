import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/localization/app_localization_keys.dart';
import '../../../../core/routing/app_routes_manager.dart';
import '../../../../core/utils/Colors/app_colors.dart';
import '../../../../core/utils/Components/app_buttons/app_elevated_button.dart';
import '../../../../core/utils/utils.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../core/utils/style/text_style.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          // Background Mosque Image
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height * 0.6,
            child: Image.asset(Assets.images.mosque.path, fit: BoxFit.cover),
          ),

          // White Bottom Card
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(
                    40.r,
                  ), // More pronounced curve as per design
                  topRight: Radius.circular(40.r),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    LocalizationKeys.welcomeToMosquesApp,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.bold24,
                  ),
                  16.verticalSpace,
                  Text(
                    LocalizationKeys.welcomeDescription,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.regular16.copyWith(height: 1.5),
                  ),
                  32.verticalSpace,
                  AppElevatedButton.withTitle(
                    title: LocalizationKeys.signIn,
                    onPressed: () {
                      Utils.goToRoute(AppRoutesManager.login);
                    },
                    color: AppColors.primary,
                    textColor: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  24.verticalSpace,
                  RichText(
                    text: TextSpan(
                      text: LocalizationKeys.donotHavePersonalAccount,
                      style: AppTextStyle.medium14.copyWith(
                        color: AppColors.black,
                      ),
                      children: [
                        TextSpan(
                          text: LocalizationKeys.signUpNow,
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Utils.goToRoute(AppRoutesManager.register);
                            },
                          style: AppTextStyle.bold24Black.copyWith(
                            fontSize: 14.sp,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  16.verticalSpace,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
