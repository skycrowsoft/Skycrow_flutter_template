import 'package:art_sweetalert/art_sweetalert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../gen/assets.gen.dart';
import '../../routing/app_routes.dart';
import '../../managers/SizeManagers/font_size_manager.dart';
import '../../managers/SizeManagers/spacing_size_manager.dart';
import '../Colors/app_colors.dart';
import '../Components/IconsOrImages/svg_component.dart';
import '../Components/TextApp/text_app.dart';
import '../style/text_style.dart';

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
            const SizedBox(height: 16),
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
            const SizedBox(height: 16),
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
            borderRadius: BorderRadius.circular(SpacingSizeManager.s16),
          ),
          insetPadding: EdgeInsets.symmetric(
            horizontal: SpacingSizeManager.s16,
            vertical: SpacingSizeManager.s14,
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,

            children: [
              if (image != null) ...[
                SizedBox(height: 16),
                image,
                SizedBox(height: 16),
              ],
              SizedBox(
                height: 50.w,

                child: Padding(
                  padding: EdgeInsets.all(SpacingSizeManager.s16),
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
              SizedBox(height: 16),
              if (desc != null) ...[
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: TextApp(
                    text: desc,
                    fontSize: 14,
                    lineHeight: 1.5,
                    color: AppColors.hintText,
                    fontWeight: FontWeight.w400,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
              if (actions != null) ...[SizedBox(height: 16), actions],
              SizedBox(height: 16),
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
            borderRadius: BorderRadius.circular(SpacingSizeManager.s16),
          ),
          insetPadding: EdgeInsets.symmetric(
            horizontal: SpacingSizeManager.s16,
            vertical: SpacingSizeManager.s14,
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,

            children: [
              SizedBox(height: 16),
              if (image != null) ...[image, SizedBox(height: 8)],
              SizedBox(
                height: 40.w,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: SpacingSizeManager.s16,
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
                  padding: const EdgeInsets.all(8),
                  child: TextApp(
                    text: desc,
                    fontSize: 14,
                    lineHeight: 1.5,
                    color: AppColors.hintText,
                    fontWeight: FontWeight.w400,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
              if (actions != null) ...[SizedBox(height: 8), actions],
              SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }
}
