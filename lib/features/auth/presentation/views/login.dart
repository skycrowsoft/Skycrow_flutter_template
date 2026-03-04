import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/routing/app_routes_manager.dart';
import '../../../../core/localization/app_localization_keys.dart';
import '../../../../core/utils/Colors/app_colors.dart';
import '../../../../core/utils/Components/FiledComponents/app_text_form_filed_widget.dart';
import '../../../../core/utils/Components/app_buttons/app_elevated_button.dart';
import '../../../../core/utils/utils.dart';
import '../../../../core/utils/widgets/base_stateful_screen_widget.dart';
import '../../../../core/validations/auth_validate.dart';
import '../../../../gen/assets.gen.dart';
import '../controllers/login/login_cubit.dart';
import 'widgets/auth_header_widget.dart';
import 'widgets/social_login_button.dart';
import '../../../../core/utils/style/text_style.dart';
import '../../../../core/utils/Colors/text_colors.dart';
import 'package:emam/core/managers/SizeManagers/font_size_manager.dart';
import 'package:emam/core/managers/SizeManagers/round_size_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_padding_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_sizebox_manager.dart';
import 'package:emam/core/utils/Components/TextApp/text_app.dart';




class LoginScreen extends BaseStatefulScreenWidget {
  const LoginScreen({super.key});

  @override
  BaseScreenState<BaseStatefulScreenWidget> baseScreenCreateState() =>
      _LoginScreen();
}

class _LoginScreen extends BaseScreenState<LoginScreen> with AuthValidate {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget baseScreenBuild(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            const AuthHeaderWidget(),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: SpacePaddingManager.spacePaddingW16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SpaceSizeBoxManager.spaceV16,
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.arrow_back_ios,
                              color: AppColors.black,
                              size: FontSizeManager.fontSize14,
                            ),
                            SpaceSizeBoxManager.spaceH4,
                            TextApp(text: 
                              LocalizationKeys.back,
                              style: AppTextStyle.semiBold14.copyWith(
                                color: AppColors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SpaceSizeBoxManager.spaceV24,
                    TextApp(text: 
                      LocalizationKeys.signIn,
                      textAlign: TextAlign.center,
                      style: AppTextStyle.bold24.copyWith(
                        fontSize: FontSizeManager.fontSize25,
                        letterSpacing: -0.2,
                      ),
                    ),
                    SpaceSizeBoxManager.spaceV8,
                    TextApp(text: 
                      LocalizationKeys.startYourJourneyBySigningIn,
                      textAlign: TextAlign.center,
                      style: AppTextStyle.medium16.copyWith(
                        color: AppColors.grey,
                      ),
                    ),
                    SpaceSizeBoxManager.spaceV32,

                    // Email Field
                    AppTextFormFieldWithHieght(
                      hintText: LocalizationKeys.email,
                      controller: emailController,
                      background: AppColors.inputBackground,
                      enableBorderColor: AppColors.inputBackground,
                      radius: RoundSizeManager.r4,
                      label: const SizedBox.shrink(),
                      title: '',
                      requiredTitle: false,
                      hintStyle: AppTextStyle.semiBold14.copyWith(
                        color: TextColors.hintColor,
                        fontSize: FontSizeManager.fontSize16,
                      ),
                      suffixIconWidget: Padding(
                        padding: EdgeInsets.symmetric(horizontal: SpacePaddingManager.spacePaddingW20),
                        child: Assets.svg.email.svg(
                          width: SpacePaddingManager.spacePaddingW20,
                          height: SpacePaddingManager.spacePaddingH20,
                          color: AppColors.grey,
                        ),
                      ),
                      textInputType: TextInputType.emailAddress,
                      onSaved: (v) {},
                    ),
                    SpaceSizeBoxManager.spaceV16,

                    // Password Field
                    AppTextFormFieldWithHieght(
                      hintText: LocalizationKeys.password,
                      controller: passwordController,
                      background: AppColors.inputBackground,
                      enableBorderColor: AppColors.inputBackground,
                      radius: RoundSizeManager.r4,
                      label: const SizedBox.shrink(),
                      title: '',
                      requiredTitle: false,
                      obscure: true,
                      hintStyle: AppTextStyle.semiBold14.copyWith(
                        color: TextColors.hintColor,
                        fontSize: FontSizeManager.fontSize16,
                      ),
                      suffixIconWidget: Padding(
                        padding: EdgeInsets.symmetric(horizontal: SpacePaddingManager.spacePaddingW20),
                        child: Assets.svg.lock.svg(
                          width: SpacePaddingManager.spacePaddingW20,
                          height: SpacePaddingManager.spacePaddingH20,
                          color: AppColors.grey,
                        ),
                      ),
                      onSaved: (v) {},
                    ),
                    SpaceSizeBoxManager.spaceV8,

                    // Forgot Password
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: GestureDetector(
                        onTap: () {
                          // Forgot Password Logic
                        },
                        child: TextApp(text: 
                          LocalizationKeys.forgetPassword,
                          style: AppTextStyle.medium14,
                        ),
                      ),
                    ),
                    SpaceSizeBoxManager.spaceV32,

                    // Login Button
                    SizedBox(
                      height: SpacePaddingManager.spacePaddingH55,
                      child: AppElevatedButton(
                        onPressed: () {
                          Utils.goToRoute(
                            AppRoutesManager.homeScreen,
                            isRemoveUntil: true,
                          );
                        },
                        color: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(RoundSizeManager.r4),
                        ),
                        label: TextApp(text: 
                          LocalizationKeys.signIn,
                          style: AppTextStyle.bold24.copyWith(
                            fontSize: FontSizeManager.fontSize16,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ),
                    SpaceSizeBoxManager.spaceV24,

                    // Or Separator
                    Row(
                      children: [
                        Expanded(child: Divider(color: AppColors.border)),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: SpacePaddingManager.spacePaddingW16),
                          child: TextApp(text: 
                            LocalizationKeys.or,
                            style: AppTextStyle.medium16.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppColors.grey,
                            ),
                          ),
                        ),
                        Expanded(child: Divider(color: AppColors.border)),
                      ],
                    ),
                    SpaceSizeBoxManager.spaceV24,

                    SocialLoginButton(
                      iconPath: Assets.svg.google.path,
                      title: LocalizationKeys.signInWithGoogle,
                      borderRadius: RoundSizeManager.r4,
                      textStyle: AppTextStyle.semiBold14.copyWith(
                        color: AppColors.black,
                      ),
                      onPressed: () {},
                    ),
                    SpaceSizeBoxManager.spaceV16,
                    SocialLoginButton(
                      iconPath: Assets.svg.apple.path,
                      title: LocalizationKeys.signInWithApple,
                      borderRadius: RoundSizeManager.r4,
                      textStyle: AppTextStyle.semiBold14.copyWith(
                        color: AppColors.black,
                      ),
                      onPressed: () {},
                    ),
                    SpaceSizeBoxManager.spaceV48,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
