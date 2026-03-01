import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../managers/SizeManagers/font_size_manager.dart';
import '../widgets/base_stateless_widget.dart';
import 'TextApp/text_app.dart';

// ignore: must_be_immutable
class CustomAppBar extends BaseStatelessWidget implements PreferredSize {
  String title;
  bool withBackButton;
  Widget? leading;
  bool centerTitle;
  bool multiLan;
  double? heightBar, leadingWidth;
  PreferredSizeWidget? bottom;
  Function()? onBack;
  List<Widget>? actions;
  Widget? flexibleSpace;
  Color? backgroundColor, iconColor, titleColor;
  SystemUiOverlayStyle? systemOverlayStyle;

  CustomAppBar({
    required this.title,
    required this.withBackButton,
    this.centerTitle = true,
    this.titleColor,
    this.multiLan = true,
    this.leading,
    this.onBack,
    this.bottom,
    this.heightBar,
    this.actions,
    this.flexibleSpace,
    this.leadingWidth,
    this.backgroundColor,
    this.systemOverlayStyle,
    this.iconColor,
    super.key,
  });

  @override
  Widget baseBuild(BuildContext context) {
    return child;
  }

  @override
  Widget get child {
    return AppBar(
      centerTitle: centerTitle,
      flexibleSpace: flexibleSpace,
      backgroundColor: backgroundColor,
      actions: actions,
      leading: leading,
      leadingWidth: leadingWidth,
      title: TextApp(
        text: title,
        color: titleColor,
        fontWeight: FontWeight.w500,
        fontSize: FontSizeManager.fontSize16,
      ),

      bottom: bottom,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(heightBar ?? kToolbarHeight);
}
