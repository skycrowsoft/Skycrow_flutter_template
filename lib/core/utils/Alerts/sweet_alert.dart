import 'package:art_sweetalert/art_sweetalert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../gen/assets.gen.dart';
import '../../managers/SizeManagers/space_padding_manager.dart';
import '../../routing/app_routes.dart';
import '../../managers/SizeManagers/font_size_manager.dart';
import '../../managers/SizeManagers/round_size_manager.dart';
import '../Colors/app_colors.dart';
import '../Components/IconsOrImages/svg_component.dart';
import '../Components/TextApp/text_app.dart';
import '../style/text_style.dart';
import 'package:emam/core/managers/SizeManagers/font_size_manager.dart';
import 'package:emam/core/managers/SizeManagers/round_size_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_padding_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_sizebox_manager.dart';





class SweetAlert<T> {
  static Future showBasicAlert(
    context,
    String text, {
    bool alertTypeDanger = false,
  }) async {
    await ArtSweetAlert.show(
      context: context,
      artDialogArgs: ArtDialogArgs(
        text: text,
        type: alertTypeDanger
            ? ArtSweetAlertType.danger
            : ArtSweetAlertType.warning,
      ),
    );
    // if (onDone != null) {
    //   return onDone();
    // } else {
    //   return null;
    // }
  }

  static Future showAlert(
    context,
    String text, {

    String? desc,
    Widget? image,
    Widget? actions,
  }) async {
    await ArtSweetAlert.show(
      context: context,
      artDialogArgs: ArtDialogArgs(
        customColumns: [
          if (image != null) ...[
            image,
            SpaceSizeBoxManager.spaceV16,
          ] else ...[
            SvgComponent(
              Assets.svg.successFilled.path,
              widthSvg: 50.w,
              heightSvg: 50.w,
            ),
          ],
          TextApp(
            text: text,
            style: AppTextStyle.medium14.copyWith(color: AppColors.black),
          ),
          if (desc != null) ...[
            SpaceSizeBoxManager.spaceV16,
            TextApp(
              text: desc,
              style: AppTextStyle.medium14.copyWith(color: AppColors.hintText),
            ),
          ],
        ],
        onConfirm: () {
          AppRoutes.mainNavigatorKey.currentState?.pop();
        },
      ),
    );
    // if (onDone != null) {
    //   return onDone();
    // } else {
    //   return null;
    // }
  }

  Future<T> showCustomDialog(
    BuildContext context,
    String title, {
    String? desc,
    Widget? image,
    Widget? actions,
  }) async {
    return await showDialog(
      context: context,
      barrierDismissible: true,

      builder: (BuildContext context) {
        return Dialog(
          insetAnimationCurve: Curves.easeInOutBack,

          insetAnimationDuration: const Duration(milliseconds: 600),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(RoundSizeManager.r16),
          ),
          insetPadding: EdgeInsets.symmetric(
            horizontal: SpacePaddingManager.spacePaddingW16,
            vertical: SpacePaddingManager.spacePaddingH14,
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,

            children: [
              if (image != null) ...[
                SpaceSizeBoxManager.spaceV16,
                image,
                SpaceSizeBoxManager.spaceV16,
              ],
              SizedBox(
                height: SpacePaddingManager.spacePaddingH50,

                child: Padding(
                  padding: EdgeInsets.all(RoundSizeManager.r16),
                  child: TextApp(
                    text: title,
                    fontSize: FontSizeManager.fontSize14,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    fontWeight: FontWeight.w500,
                    lineHeight: 1.5,
                  ),
                ),
              ),
              SpaceSizeBoxManager.spaceV16,
              if (desc != null) ...[
                Padding(
                  padding:  EdgeInsets.all(SpacePaddingManager.spacePaddingW8),
                  child: TextApp(
                    text: desc,
                    fontSize: FontSizeManager.fontSize14,
                    lineHeight: 1.5,
                    color: AppColors.hintText,
                    fontWeight: FontWeight.w400,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
              if (actions != null) ...[SpaceSizeBoxManager.spaceV16, actions],
              SpaceSizeBoxManager.spaceV16,
            ],
          ),
        );
      },
    );
  }

  Future<T> showCustomDialogWithImage(
    BuildContext context,
    String title, {
    String? desc,
    Widget? image,
    Widget? actions,
  }) async {
    return await showDialog(
      context: context,
      barrierDismissible: true,

      builder: (BuildContext context) {
        return Dialog(
          insetAnimationCurve: Curves.easeInOutBack,

          insetAnimationDuration: const Duration(milliseconds: 600),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(RoundSizeManager.r16),
          ),
          insetPadding: EdgeInsets.symmetric(
            horizontal: SpacePaddingManager.spacePaddingW16,
            vertical: SpacePaddingManager.spacePaddingH14,
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,

            children: [
              SpaceSizeBoxManager.spaceV16,
              if (image != null) ...[image, SpaceSizeBoxManager.spaceV8],
              SizedBox(
                height: SpacePaddingManager.spacePaddingH40,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: SpacePaddingManager.spacePaddingW16,
                  ),
                  child: TextApp(
                    text: title,
                    fontSize: FontSizeManager.fontSize14,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    fontWeight: FontWeight.w500,
                    lineHeight: 1.5,
                  ),
                ),
              ),

              if (desc != null) ...[
                Padding(
                  padding:  EdgeInsets.all(RoundSizeManager.r10),
                  child: TextApp(
                    text: desc,
                    fontSize: FontSizeManager.fontSize14,
                    lineHeight: 1.5,
                    color: AppColors.hintText,
                    fontWeight: FontWeight.w400,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
              if (actions != null) ...[SpaceSizeBoxManager.spaceV8, actions],
              SpaceSizeBoxManager.spaceV16,
            ],
          ),
        );
      },
    );
  }
}
