import 'package:emam/core/extensions/context_extensions.dart';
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
import 'package:emam/core/managers/SizeManagers/round_size_manager.dart';
import 'package:emam/core/managers/SizeManagers/font_size_manager.dart';
import 'package:emam/core/managers/ColorsManager/color_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_padding_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_sizebox_manager.dart';
import 'package:emam/core/utils/Components/TextApp/text_app.dart';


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
            height: context.screenHeight * 0.6,
            child: Image.asset(Assets.images.mosque.path, fit: BoxFit.cover),
          ),

          // White Bottom Card
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: SpacePaddingManager.spacePaddingW24, vertical: SpacePaddingManager.spacePaddingH40),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(
                    RoundSizeManager.r40,
                  ), // More pronounced curve as per design
                  topRight: Radius.circular(RoundSizeManager.r40),
                ),
                boxShadow: [
                  BoxShadow(
                    color: ColorManager.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextApp(text: 
                    LocalizationKeys.welcomeToMosquesApp,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.bold24,
                  ),
                  SpaceSizeBoxManager.spaceV16,
                  TextApp(text: 
                    LocalizationKeys.welcomeDescription,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.regular16.copyWith(height: 1.5),
                  ),
                  SpaceSizeBoxManager.spaceV32,
                  AppElevatedButton.withTitle(
                    title: LocalizationKeys.signIn,
                    onPressed: () {
                      Utils.goToRoute(AppRoutesManager.login);
                    },
                    color: AppColors.primary,
                    textColor: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(RoundSizeManager.r8),
                    ),
                  ),
                  SpaceSizeBoxManager.spaceV24,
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
                            fontSize: FontSizeManager.fontSize14,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SpaceSizeBoxManager.spaceV16,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
