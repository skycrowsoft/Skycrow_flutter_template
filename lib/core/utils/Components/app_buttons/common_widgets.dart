import 'package:flutter/material.dart';
import 'package:emam/core/managers/SizeManagers/font_size_manager.dart';

Widget labelTextWidget(String title, Color? textColor) {
  return Text(
    title,
    style: TextStyle(
      color: textColor,
      fontSize: FontSizeManager.fontSize16,
      fontWeight: FontWeight.w600,
    ),
  );
}
