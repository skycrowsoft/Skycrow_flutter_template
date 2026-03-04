import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:textfield_datepicker/textfield_datepicker.dart';

import '../../../extensions/extension_string.dart';
import '../../../managers/SizeManagers/space_sizebox_manager.dart';
import '../../Colors/app_colors.dart';
import '../../Colors/text_colors.dart';
import '../../Formats/app_date_format.dart';
import '../../../managers/SizeManagers/font_size_manager.dart';
import '../../widgets/base_stateless_widget.dart';
import 'package:emam/core/managers/SizeManagers/space_padding_manager.dart';

// ignore: must_be_immutable
class DatePickerFormFiledWidget extends BaseStatelessWidget {
  final String title;
  final bool requiredTitle;
  final String? hintText;
  final String? labelText;
  final String? helperText;
  final DateTime? initialValue;
  final DateTime maximumDate;
  final DateTime minimumDate;
  final DateTime? startDate;

  final double radius;

  final void Function(DateTime?) onSaved;
  final void Function(DateTime?)? onFieldSubmitted;
  final String? Function(DateTime?)? validator;
  final BoxConstraints? suffixIconConstrain;
  final Widget? suffixIcon;
  final TextEditingController? controller;

  final Color? enableBorderColor;
  final Color? focusColor;
  final FocusNode? focusNode;

  DatePickerFormFiledWidget({
    super.key,
    required this.title,
    required this.maximumDate,
    required this.minimumDate,
    this.startDate,
    this.requiredTitle = true,
    required this.hintText,
    required this.onSaved,
    this.helperText,
    this.labelText,
    this.initialValue,
    this.onFieldSubmitted,
    this.validator,
    this.controller,
    this.enableBorderColor,
    this.focusColor,
    this.focusNode,
    this.suffixIcon,
    this.suffixIconConstrain,
    this.radius = 10,
  });

  @override
  Widget baseBuild(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          requiredTitle ? title.concatenateAsterisk : title,
          style: TextStyle(
            fontSize: FontSizeManager.fontSize14,
            color: TextColors.titleColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        SpaceSizeBoxManager.spaceV10,
        TextfieldDatePicker(
          focusNode: focusNode,

          cupertinoDatePickerBackgroundColor: AppColors.white,
          cupertinoDateInitialDateTime:
              initialValue ?? startDate ?? minimumDate,
          materialDatePickerInitialDate:
              initialValue ?? startDate ?? minimumDate,
          cupertinoDatePickerMaximumDate: maximumDate,
          cupertinoDatePickerMaximumYear: maximumDate.year,
          materialDatePickerLastDate: maximumDate,
          cupertinoDatePickerMinimumYear: minimumDate.year,
          cupertinoDatePickerMinimumDate: minimumDate,
          materialDatePickerFirstDate: minimumDate,
          preferredDateFormat: AppDateFormat.appDatePickerFormat(
            context.deviceLocale.languageCode,
          ),
          textfieldDatePickerController: controller ?? TextEditingController(),
          style: textTheme.bodyMedium?.copyWith(color: TextColors.titleColor),
          onSaved: (value) => onSaved(
            AppDateFormat.appDatePickerParse(
              value!,
              context.deviceLocale.languageCode,
            ),
          ),
          onFieldSubmitted: (value) => onFieldSubmitted == null
              ? null
              : onFieldSubmitted!(
                  AppDateFormat.appDatePickerParse(
                    value,
                    context.deviceLocale.languageCode,
                  ),
                ),

          validator: (value) => validator == null
              ? null
              : validator!(
                  AppDateFormat.appDatePickerParse(
                    value!,
                    context.deviceLocale.languageCode,
                  ),
                ),
          textfieldDatePickerMargin: EdgeInsets.zero,
          textfieldDatePickerPadding: EdgeInsets.zero,
          textfieldDatePickerWidth: double.infinity,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            labelText: labelText,
            helperText: helperText,
            hintText: hintText,
            hintStyle: textTheme.labelMedium?.copyWith(
              color: TextColors.hintColor,
              fontWeight: FontWeight.w400,
              fontSize: FontSizeManager.fontSize16,
            ),
            fillColor: AppColors.white,
            filled: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 15.w,
              vertical: 15.h,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius),
              borderSide: BorderSide(
                color: enableBorderColor ?? AppColors.border,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius),
              borderSide: BorderSide(color: focusColor ?? AppColors.border),
            ),
            focusColor: focusColor,
            suffixIconConstraints: suffixIconConstrain,
            suffixIcon: suffixIcon,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius),
            ),
          ),
        ),
      ],
    );
  }
}
