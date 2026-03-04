import 'package:flutter/material.dart';

import 'common_widgets.dart';
import 'package:emam/core/managers/SizeManagers/round_size_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_padding_manager.dart';

class AppOutlinedButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final Color? borderColor;
  final EdgeInsets? padding;

  const AppOutlinedButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.padding,
    this.borderColor,
  });

  factory AppOutlinedButton.withTitle({
    Key? key,
    VoidCallback? onPressed,
    EdgeInsets? padding,
    Color? textColor,
    Color? borderColor,
    required String title,
  }) {
    return AppOutlinedButton(
      key: key,
      onPressed: onPressed,
      padding: padding,
      borderColor: borderColor,
      child: labelTextWidget(title, textColor),
    );
  }
  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(RoundSizeManager.r10)),
        side: BorderSide(
          width: 0.50,
          color: borderColor ?? const Color(0xFFCFD4DC),
        ),
        padding:
            padding ??  EdgeInsets.symmetric(horizontal: 30, vertical: SpacePaddingManager.spacePaddingH12),
      ),
      onPressed: onPressed,
      child: child,
    );
  }
}
