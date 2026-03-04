import 'package:flutter/material.dart';

import 'common_widgets.dart';
import 'package:emam/core/managers/SizeManagers/space_padding_manager.dart';

class AppTextButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;

  final EdgeInsets? padding;

  const AppTextButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.padding,
  });

  factory AppTextButton.withTitle({
    Key? key,
    VoidCallback? onPressed,
    EdgeInsets? padding,
    Color? textColor,
    required String title,
  }) {
    return AppTextButton(
      key: key,
      padding: padding,
      onPressed: onPressed,
      child: labelTextWidget(title, textColor),
    );
  }
  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        padding:
            padding ??  EdgeInsets.symmetric(horizontal: 30, vertical: SpacePaddingManager.spacePaddingH12),
      ),
      onPressed: onPressed,
      child: child,
    );
  }
}
