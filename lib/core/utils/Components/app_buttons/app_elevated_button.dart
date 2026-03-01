import 'package:flutter/material.dart';

import '../../../managers/SizeManagers/spacing_size_manager.dart';
import '../../Colors/app_colors.dart';
import 'common_widgets.dart';

class AppElevatedButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget label;
  final Color? color;
  final EdgeInsets? padding;
  final OutlinedBorder? shape;
  final ButtonStyle? style;
  final Size? minimumSize;

  const AppElevatedButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.color,
    this.padding,
    this.shape,
    this.style,
    this.minimumSize,
  });

  factory AppElevatedButton.withTitle({
    Key? key,
    VoidCallback? onPressed,
    EdgeInsets? padding,
    Color? textColor,
    Color? color,
    OutlinedBorder? shape,
    ButtonStyle? style,
    required String title,
  }) {
    return AppElevatedButton(
      key: key,
      padding: padding,
      color: color,
      shape: shape,
      style: style,
      label: labelTextWidget(title, textColor),
      onPressed: onPressed,
    );
  }

  factory AppElevatedButton.whiteWithTitle({
    Key? key,
    VoidCallback? onPressed,
    required String title,
    Color? textColor,
    EdgeInsets? padding,
    ButtonStyle? style,
  }) {
    return AppElevatedButton(
      key: key,
      label: labelTextWidget(title, textColor),
      color: AppColors.white,
      padding: padding,
      style: style,
      onPressed: onPressed,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style:
          style ??
          ButtonStyle(
            padding: WidgetStateProperty.resolveWith((v) => padding),

            minimumSize: WidgetStateProperty.resolveWith(
              (v) =>
                  minimumSize ?? Size(double.maxFinite, SpacingSizeManager.s50),
            ),
            shape: WidgetStateProperty.resolveWith(
              (v) =>
                  shape ??
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(SpacingSizeManager.s14),
                  ),
            ),
            backgroundColor: WidgetStateColor.resolveWith(
              (v) => color ?? AppColors.primary,
            ),
          ),

      onPressed: onPressed,
      child: label,
    );
  }
}
