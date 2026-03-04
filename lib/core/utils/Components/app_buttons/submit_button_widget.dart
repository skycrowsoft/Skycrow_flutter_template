import 'package:emam/core/managers/SizeManagers/space_sizebox_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../extensions/extension_string.dart';
import '../../../managers/SizeManagers/round_size_manager.dart';
import '../../../managers/SizeManagers/font_size_manager.dart';
import '../../../managers/SizeManagers/space_padding_manager.dart';
import 'app_elevated_button.dart';
import 'package:emam/core/managers/ColorsManager/color_manager.dart';

class SubmitButtonWidget extends StatelessWidget {
  final String title;
  final Widget? child;
  final String? hint;
  final double? fontSize;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onClicked;
  final bool withoutShape;
  final bool withoutCustomShape;
  final TextStyle? titleStyle;
  final Color? backgroundColor;
  final Color? buttonColor;
  final Decoration? decoration;
  final OutlinedBorder? outlinedBorder;
  final double? sizeTop;
  final double? sizeBottom;
  final List<BoxShadow>? shadows;

  const SubmitButtonWidget({
    super.key,
    required this.title,
    this.hint,
    required this.onClicked,
    this.padding,
    this.margin,
    this.fontSize,
    this.titleStyle,
    this.backgroundColor,
    this.buttonColor,
    this.decoration,
    this.outlinedBorder,
    this.sizeTop,
    this.sizeBottom,
    this.shadows,
    this.child,
    this.withoutShape = false,
    this.withoutCustomShape = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          padding ?? EdgeInsets.symmetric(horizontal: SpacePaddingManager.spacePaddingH24),
      margin: margin,
      decoration: withoutShape
          ? withoutCustomShape
                ? decoration
                : BoxDecoration(
                    color: backgroundColor ?? ColorManager.white,
                    border: Border.all(color: const Color(0xff798CA4)),
                  )
          : ShapeDecoration(
              color: ColorManager.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(RoundSizeManager.r20),
                  topRight: Radius.circular(RoundSizeManager.r20),
                ),
              ),
              shadows:
                  shadows ??
                  [
                    const BoxShadow(
                      color: Color(0x0F000000),
                      blurRadius: 40,
                      offset: Offset(0, 0),
                      spreadRadius: 0,
                    ),
                  ],
            ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ...!hint.isNullOrEmpty
              ? [
                  SpaceSizeBoxManager.spaceV16,
                  Center(
                    child: Text(
                      hint!,
                      style: TextStyle(
                        color: const Color(0xFF667084),
                        fontSize: FontSizeManager.fontSize12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                ]
              : sizeTop != null
              ? [SizedBox(height: sizeTop)]
              : [SpaceSizeBoxManager.spaceH24],
          Padding(
            padding: EdgeInsets.symmetric(vertical: SpacePaddingManager.spacePaddingH4),
            child: AppElevatedButton(
              label:
                  child ??
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style:
                        titleStyle ??
                        TextStyle(
                          color: ColorManager.white,
                          fontSize: fontSize ?? FontSizeManager.fontSize16,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
              color: buttonColor,
              shape: outlinedBorder,
              onPressed: onClicked,
            ),
          ),
          sizeBottom != null
              ? SizedBox(height: sizeBottom)
              :SpaceSizeBoxManager.spaceH24,
        ],
      ),
    );
  }
}
