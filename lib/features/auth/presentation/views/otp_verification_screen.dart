
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/localization/app_localization_keys.dart';
import '../../../../core/routing/app_routes_manager.dart';
import '../../../../core/managers/SizeManagers/round_size_manager.dart';
import '../../../../core/utils/Colors/app_colors.dart';
import '../../../../core/utils/Components/app_buttons/app_elevated_button.dart';
import '../../../../core/utils/utils.dart';
import '../../../../core/utils/widgets/base_stateful_screen_widget.dart';
import 'widgets/auth_header_widget.dart';
import '../../../../core/utils/style/text_style.dart';
import 'package:emam/core/managers/SizeManagers/font_size_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_padding_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_sizebox_manager.dart';
import 'package:emam/core/utils/Components/TextApp/text_app.dart';





class OtpVerificationScreen extends BaseStatefulScreenWidget {
  const OtpVerificationScreen({super.key});

  @override
  BaseScreenState<BaseStatefulScreenWidget> baseScreenCreateState() =>
      _OtpVerificationScreenState();
}

class _OtpVerificationScreenState
    extends BaseScreenState<OtpVerificationScreen> {
  // Design has 5 digits
  final List<TextEditingController> _controllers = List.generate(
    5,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(5, (_) => FocusNode());

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget baseScreenBuild(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          AuthHeaderWidget(),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: SpacePaddingManager.spacePaddingW24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SpaceSizeBoxManager.spaceV16,
                  TextApp(text: 
                    LocalizationKeys.enterVerificationCode,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.bold24,
                  ),
                  SpaceSizeBoxManager.spaceV8,
                  TextApp(text: 
                    LocalizationKeys.otpCheckDescription.replaceFirst(
                      '{}',
                      '+974XXXXXXXXX',
                    ),
                    textAlign: TextAlign.center,
                    style: AppTextStyle.regular16.copyWith(height: 1.5),
                  ),
                  SpaceSizeBoxManager.spaceV32,

                  // OTP Fields
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(5, (index) {
                      return Container(
                        width: 58.w, // Adjusted for 5 fields
                        height: SpacePaddingManager.spacePaddingH64,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(RoundSizeManager.r8),
                          border: Border.all(
                            color: _focusNodes[index].hasFocus
                                ? AppColors.primary
                                : AppColors.border,
                          ),
                        ),
                        child: Center(
                          child: TextField(
                            controller: _controllers[index],
                            focusNode: _focusNodes[index],
                            keyboardType: TextInputType.number,
                            textAlign: TextAlign.center,
                            maxLength: 1,
                            style: AppTextStyle.bold24Black,
                            decoration: const InputDecoration(
                              counterText: "",
                              border: InputBorder.none,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            onChanged: (value) {
                              if (value.isNotEmpty && index < 4) {
                                _focusNodes[index + 1].requestFocus();
                              } else if (value.isEmpty && index > 0) {
                                _focusNodes[index - 1].requestFocus();
                              }
                            },
                          ),
                        ),
                      );
                    }),
                  ),
                  SpaceSizeBoxManager.spaceV24,

                  // Resend text
                  RichText(
                    text: TextSpan(
                      text: LocalizationKeys.didnotReceiveCodeQuestion,
                      style: AppTextStyle.medium14,
                      children: [
                        TextSpan(
                          text: LocalizationKeys.resend,
                          recognizer: TapGestureRecognizer()..onTap = () {},
                          style: AppTextStyle.bold24Black.copyWith(
                            fontSize: FontSizeManager.fontSize14,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SpaceSizeBoxManager.spaceV48,

                  // Verify Button
                  AppElevatedButton.withTitle(
                    title: LocalizationKeys.verifyCode,
                    onPressed: () {
                      Utils.goToRoute(
                        AppRoutesManager.homeScreen,
                        isRemoveUntil: true,
                      );
                    },
                    color: AppColors.primary,
                    textColor: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(RoundSizeManager.r8),
                    ),
                  ),
                  SpaceSizeBoxManager.spaceV24,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
