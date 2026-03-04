import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/localization/app_localization_keys.dart';
import '../../../../core/managers/SizeManagers/space_padding_manager.dart';
import '../../../../core/routing/app_routes_manager.dart';
import '../../../../core/managers/SizeManagers/round_size_manager.dart';
import '../../../../core/utils/Colors/app_colors.dart';
import '../../../../core/utils/Components/app_buttons/app_elevated_button.dart';
import '../../../../core/utils/utils.dart';
import '../../../../core/utils/widgets/base_stateful_screen_widget.dart';
import 'widgets/auth_header_widget.dart';
import '../../../../core/utils/style/text_style.dart';
import 'package:emam/core/managers/ColorsManager/color_manager.dart';
import 'package:emam/core/managers/SizeManagers/font_size_manager.dart';
import 'package:emam/core/managers/SizeManagers/round_size_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_padding_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_sizebox_manager.dart';
import 'package:emam/core/utils/Components/TextApp/text_app.dart';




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
          AuthHeaderWidget(),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: SpacePaddingManager.spacePaddingW24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SpaceSizeBoxManager.spaceV16,
                  TextApp(text: 
                    LocalizationKeys.twoStepVerification,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.bold24,
                  ),
                  SpaceSizeBoxManager.spaceV8,
                  TextApp(text: 
                    LocalizationKeys.enterPhoneToSendCode,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.regular16,
                  ),
                  SpaceSizeBoxManager.spaceV32,

                  // Tabs
                  Container(
                    height: SpacePaddingManager.spacePaddingH48,
                    decoration: BoxDecoration(
                      color: AppColors.inputBackground,
                      borderRadius: BorderRadius.circular(RoundSizeManager.r8),
                    ),
                    child: TabBar(
                      controller: tabController,
                      indicator: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(RoundSizeManager.r8),
                        border: Border.all(color: AppColors.border),
                        boxShadow: [
                          BoxShadow(
                            color: ColorManager.black.withOpacity(0.05),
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
                  SpaceSizeBoxManager.spaceV24,

                  // Tab Views
                  SizedBox(
                    height: SpacePaddingManager.spacePaddingH80,
                    child: TabBarView(
                      controller: tabController,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        // Phone Tab Content
                        Container(
                          height: SpacePaddingManager.spacePaddingH56,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(RoundSizeManager.r8),
                            border: Border.all(color: AppColors.primary),
                          ),
                          child: Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: SpacePaddingManager.spacePaddingW16),
                                child: Row(
                                  children: [
                                    TextApp(text: 
                                      '+974',
                                      style: AppTextStyle.medium16.copyWith(
                                        color: AppColors.black,
                                      ),
                                    ),
                                    SpaceSizeBoxManager.spaceH4,
                                    Icon(
                                      Icons.keyboard_arrow_down,
                                      color: AppColors.black,
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                width: 1.w,
                                height: SpacePaddingManager.spacePaddingH24,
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
                                      horizontal: SpacePaddingManager.spacePaddingW16,
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: SpacePaddingManager.spacePaddingW16),
                                child: Icon(
                                  Icons.check_circle,
                                  color: AppColors.success,
                                  size: FontSizeManager.fontSize20,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Email Tab Content
                        Center(
                          child: TextApp(text: 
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
                  SpaceSizeBoxManager.spaceV32,

                  // Send Code Button
                  AppElevatedButton.withTitle(
                    title: LocalizationKeys.sendCode,
                    onPressed: () {
                      Utils.goToRoute(AppRoutesManager.otpVerification);
                    },
                    color: AppColors.primary,
                    textColor: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(RoundSizeManager.r8),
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
