import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/localization/app_localization_keys.dart';
import '../../../../core/utils/Colors/app_colors.dart';
import '../../../../core/utils/Components/FiledComponents/app_text_form_filed_widget.dart';
import '../../../../core/utils/Components/app_buttons/app_elevated_button.dart';
import '../../../../core/utils/widgets/base_stateful_screen_widget.dart';
import '../../../../core/validations/auth_validate.dart';
import '../../../../gen/assets.gen.dart';
import '../controllers/register/register_cubit.dart';
import 'widgets/auth_header_widget.dart';
import 'widgets/social_login_button.dart';
import '../../../../core/utils/style/text_style.dart';
import '../../../../core/utils/Colors/text_colors.dart';

class RegisterScreen extends BaseStatefulScreenWidget {
  const RegisterScreen({super.key});

  @override
  BaseScreenState<BaseStatefulScreenWidget> baseScreenCreateState() =>
      _RegisterScreen();
}

class _RegisterScreen extends BaseScreenState<RegisterScreen>
    with AuthValidate {
  bool? isTermsAndConditionSelected = false;
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget baseScreenBuild(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(),
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            const AuthHeaderWidget(showBackButton: false),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    16.verticalSpace,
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
                              size: 14.sp,
                            ),
                            4.horizontalSpace,
                            Text(
                              LocalizationKeys.back,
                              style: AppTextStyle.semiBold14.copyWith(
                                color: AppColors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    24.verticalSpace,
                    Text(
                      LocalizationKeys.newAccount,
                      textAlign: TextAlign.center,
                      style: AppTextStyle.bold24.copyWith(
                        fontSize: 25.sp,
                        letterSpacing: -0.2,
                      ),
                    ),
                    8.verticalSpace,
                    Text(
                      LocalizationKeys.welcomeMessageRegister,
                      textAlign: TextAlign.center,
                      style: AppTextStyle.medium16.copyWith(
                        color: AppColors.grey,
                      ),
                    ),
                    32.verticalSpace,

                    // User Name Field
                    AppTextFormFieldWithHieght(
                      hintText: LocalizationKeys.userName,
                      controller: nameController,
                      background: AppColors.inputBackground,
                      enableBorderColor: AppColors.inputBackground,
                      radius: 4.r,
                      label: const SizedBox.shrink(),
                      title: '',
                      requiredTitle: false,
                      hintStyle: AppTextStyle.semiBold14.copyWith(
                        color: TextColors.hintColor,
                        fontSize: 16.sp,
                      ),
                      suffixIconWidget: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Assets.svg.user.svg(
                          width: 20.w,
                          height: 20.w,
                          color: AppColors.grey,
                        ),
                      ),
                      onSaved: (v) {},
                    ),
                    16.verticalSpace,

                    // Email Field
                    AppTextFormFieldWithHieght(
                      hintText: LocalizationKeys.email,
                      controller: emailController,
                      background: AppColors.inputBackground,
                      enableBorderColor: AppColors.inputBackground,
                      radius: 4.r,
                      label: const SizedBox.shrink(),
                      title: '',
                      requiredTitle: false,
                      hintStyle: AppTextStyle.semiBold14.copyWith(
                        color: TextColors.hintColor,
                        fontSize: 16.sp,
                      ),
                      suffixIconWidget: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Assets.svg.email.svg(
                          width: 20.w,
                          height: 20.w,
                          color: AppColors.grey,
                        ),
                      ),
                      textInputType: TextInputType.emailAddress,
                      onSaved: (v) {},
                    ),
                    16.verticalSpace,

                    // Password Field
                    AppTextFormFieldWithHieght(
                      hintText: LocalizationKeys.password,
                      controller: passwordController,
                      background: AppColors.inputBackground,
                      enableBorderColor: AppColors.inputBackground,
                      radius: 4.r,
                      label: const SizedBox.shrink(),
                      title: '',
                      requiredTitle: false,
                      obscure: true,
                      hintStyle: AppTextStyle.semiBold14.copyWith(
                        color: TextColors.hintColor,
                        fontSize: 16.sp,
                      ),
                      suffixIconWidget: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Assets.svg.lock.svg(
                          width: 20.w,
                          height: 20.w,
                          color: AppColors.grey,
                        ),
                      ),
                      onSaved: (v) {},
                    ),
                    16.verticalSpace,

                    // Terms and Conditions
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          height: 14.w,
                          width: 14.w,
                          child: Checkbox(
                            value: isTermsAndConditionSelected,
                            onChanged: (value) {
                              setState(() {
                                isTermsAndConditionSelected = value;
                              });
                            },
                            activeColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            side: const BorderSide(color: AppColors.border),
                          ),
                        ),
                        RichText(
                          text: TextSpan(
                            text: LocalizationKeys.bySigningUpYouAgree,
                            style: AppTextStyle.medium16.copyWith(
                              fontSize: 12.sp,
                              color: AppColors.grey,
                            ),
                            children: [
                              TextSpan(
                                text: LocalizationKeys.termsOfService,
                                style: AppTextStyle.bold24.copyWith(
                                  color: AppColors.primary,
                                  fontSize: 12.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    24.verticalSpace,

                    // Create Account Button
                    SizedBox(
                      height: 55.h,
                      child: AppElevatedButton(
                        onPressed: () {
                          // Registration Logic
                        },
                        color: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        label: Text(
                          LocalizationKeys.signUp,
                          style: AppTextStyle.bold24.copyWith(
                            fontSize: 16.sp,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ),
                    24.verticalSpace,

                    // Or Separator
                    Row(
                      children: [
                        Expanded(child: Divider(color: AppColors.border)),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Text(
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
                    24.verticalSpace,

                    // Social Login Buttons
                    SocialLoginButton(
                      iconPath: Assets.svg.google.path,
                      title: LocalizationKeys.signUpWithGoogle,
                      borderRadius: 4.r,
                      textStyle: AppTextStyle.semiBold14.copyWith(
                        color: AppColors.black,
                      ),
                      onPressed: () {},
                    ),
                    16.verticalSpace,
                    SocialLoginButton(
                      iconPath: Assets.svg.apple.path,
                      title: LocalizationKeys.signUpWithApple,
                      borderRadius: 4.r,
                      textStyle: AppTextStyle.semiBold14.copyWith(
                        color: AppColors.black,
                      ),
                      onPressed: () {},
                    ),
                    48.verticalSpace,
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
