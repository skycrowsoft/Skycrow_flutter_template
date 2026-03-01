import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/localization/app_localization_keys.dart';
import '../../../../core/routing/app_routes_manager.dart';
import '../../../../core/managers/SizeManagers/spacing_size_manager.dart';
import '../../../../core/utils/Colors/app_colors.dart';
import '../../../../core/utils/Components/app_buttons/app_elevated_button.dart';
import '../../../../core/utils/utils.dart';
import '../../../../core/utils/widgets/base_stateful_screen_widget.dart';
import 'widgets/auth_header_widget.dart';
import '../../../../core/utils/style/text_style.dart';

class TwoStepVerificationScreen extends BaseStatefulScreenWidget {
  const TwoStepVerificationScreen({super.key});

  @override
  BaseScreenState<BaseStatefulScreenWidget> baseScreenCreateState() =>
      _TwoStepVerificationScreenState();
}

class _TwoStepVerificationScreenState
    extends BaseScreenState<TwoStepVerificationScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  TextEditingController phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    tabController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget baseScreenBuild(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          AuthHeaderWidget(showBackButton: true),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: SpacingSizeManager.s24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  16.verticalSpace,
                  Text(
                    LocalizationKeys.twoStepVerification,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.bold24,
                  ),
                  8.verticalSpace,
                  Text(
                    LocalizationKeys.enterPhoneToSendCode,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.regular16,
                  ),
                  32.verticalSpace,

                  // Tabs
                  Container(
                    height: 48.h,
                    decoration: BoxDecoration(
                      color: AppColors.inputBackground,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: TabBar(
                      controller: tabController,
                      indicator: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: AppColors.border),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      labelColor: AppColors.black,
                      unselectedLabelColor: AppColors.grey,
                      labelStyle: AppTextStyle.medium16.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.black,
                      ),
                      unselectedLabelStyle: AppTextStyle.medium16,
                      tabs: [
                        Tab(text: LocalizationKeys.phoneNumber),
                        Tab(text: LocalizationKeys.email),
                      ],
                    ),
                  ),
                  24.verticalSpace,

                  // Tab Views
                  SizedBox(
                    height: 80.h,
                    child: TabBarView(
                      controller: tabController,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        // Phone Tab Content
                        Container(
                          height: 56.h,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(color: AppColors.primary),
                          ),
                          child: Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16.w),
                                child: Row(
                                  children: [
                                    Text(
                                      '+974',
                                      style: AppTextStyle.medium16.copyWith(
                                        color: AppColors.black,
                                      ),
                                    ),
                                    4.horizontalSpace,
                                    Icon(
                                      Icons.keyboard_arrow_down,
                                      color: AppColors.black,
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                width: 1.w,
                                height: 24.h,
                                color: AppColors.divider,
                              ),
                              Expanded(
                                child: TextField(
                                  controller: phoneController,
                                  keyboardType: TextInputType.phone,
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    hintText: 'XXXXXXXXX',
                                    hintStyle: TextStyle(
                                      color: AppColors.hintText,
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 16.w,
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16.w),
                                child: Icon(
                                  Icons.check_circle,
                                  color: AppColors.success,
                                  size: 20.sp,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Email Tab Content
                        Center(
                          child: Text(
                            LocalizationKeys.enterEmailHint,
                            style: TextStyle(
                              color: AppColors.grey,
                              fontFamily: 'IBM Plex Sans Arabic',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  32.verticalSpace,

                  // Send Code Button
                  AppElevatedButton.withTitle(
                    title: LocalizationKeys.sendCode,
                    onPressed: () {
                      Utils.goToRoute(AppRoutesManager.otpVerification);
                    },
                    color: AppColors.primary,
                    textColor: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
