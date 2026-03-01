import 'package:flutter/material.dart';

import '../../../../../core/managers/SizeManagers/spacing_size_manager.dart';
import '../../../../../core/utils/Colors/app_colors.dart';
import '../../../../../core/utils/Components/TextApp/text_app.dart';
import '../../../../../core/localization/app_localization_keys.dart';
import '../../../../../core/managers/SizeManagers/font_size_manager.dart';

class LoginWelcomeHeader extends StatelessWidget {
  const LoginWelcomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: SpacingSizeManager.s10,
      children: [
        // Assets.images.materialStations.image(width: 200.h),
        Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextApp(
                  text: LocalizationKeys.welcome,
                  color: AppColors.primary,
                ),
                // Assets.svg.hello.svg(),
              ],
            ),
            TextApp(
              text: LocalizationKeys.whatYouNeedForYourProjectOnOneApp,
              fontWeight: FontWeight.w400,
              fontSize: FontSizeManager.fontSize14,
            ),
          ],
        ),
      ],
    );
  }
}
