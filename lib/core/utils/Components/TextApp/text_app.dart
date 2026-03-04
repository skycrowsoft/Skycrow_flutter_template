import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../Colors/text_colors.dart';
import '../../widgets/base_stateless_widget.dart';
import 'package:emam/core/managers/SizeManagers/font_size_manager.dart';
import 'package:emam/core/utils/Components/TextApp/text_app.dart';

class TextApp extends BaseStatelessWidget {
  final String text;
  final TextStyle? style;
  final Color? color;
  final double? fontSize;
  final double? lineHeight;
  final int? maxLines;
  final String? fontFamily;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
  final TextDirection? textDirection;
  final FontWeight? fontWeight;
  final TextOverflow? overflow;

  TextApp({
    required this.text,
    this.color,
    this.textAlign,
    this.textDecoration,
    this.textDirection,
    this.overflow = TextOverflow.ellipsis,
    this.fontWeight,
    this.style,
    this.fontSize,
    this.lineHeight,
    this.maxLines,
    this.fontFamily,
    super.key,
  });

  @override
  Widget baseBuild(BuildContext context) {
    return Text(
      text,
      overflow: overflow,
      textAlign: textAlign,
      maxLines: maxLines,
      textDirection: textDirection, //?? TextDirection.ltr,
      style:
          style ??
          TextStyle(
            color: color ?? TextColors.primary,
            fontWeight: fontWeight ?? FontWeight.w600,
            fontSize: fontSize != null ? fontSize!.sp : FontSizeManager.fontSize16,
            decoration: textDecoration,
            height: lineHeight,
            fontFamily: fontFamily ?? 'IBM Plex Sans Arabic',
          ),
    );
  }
}
