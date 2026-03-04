import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../extensions/extension_string.dart';
import '../../../managers/SizeManagers/space_sizebox_manager.dart';
import '../../Colors/app_colors.dart';
import '../../Colors/text_colors.dart';
import '../../widgets/base_stateless_widget.dart';
import 'package:emam/core/managers/SizeManagers/round_size_manager.dart';
import 'package:emam/core/managers/SizeManagers/font_size_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_padding_manager.dart';

class CustomDropDownItem extends Equatable {
  final String value;
  final String key;

  const CustomDropDownItem({required this.value, required this.key});

  @override
  List<Object?> get props => [value, key];
}

// ignore: must_be_immutable
class CustomDropDownFormFiledWidget extends BaseStatelessWidget {
  final List<CustomDropDownItem>? items;
  final String hintText;
  final String title;
  final bool requiredTitle;
  final ValueChanged<CustomDropDownItem?>? onChanged;
  final bool ignoring;
  CustomDropDownItem? initialValue;
  final bool withBorder;
  final FormFieldSetter<CustomDropDownItem>? onSaved;
  FormFieldValidator<CustomDropDownItem>? validator;
  Color? iconColor;
  TextStyle? titleTextStyle;

  final double? dropdownMaxHeight;
  final FocusNode? focusNode;

  CustomDropDownFormFiledWidget({
    super.key,
    this.items,
    required this.title,
    this.requiredTitle = true,
    this.ignoring = false,
    required this.hintText,
    this.onChanged,
    this.onSaved,
    this.validator,
    this.dropdownMaxHeight,
    this.initialValue,
    this.withBorder = true,
    this.iconColor,
    this.focusNode,
    this.titleTextStyle,
  });

  @override
  Widget baseBuild(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          requiredTitle ? title.concatenateAsterisk : title,
          style:
              titleTextStyle ??
               TextStyle(
                fontSize: FontSizeManager.fontSize14,
                color: TextColors.titleColor,
                fontWeight: FontWeight.w500,
              ),
        ),
        SpaceSizeBoxManager.spaceV10,
        DropdownButtonFormField2<CustomDropDownItem>(
          decoration: InputDecoration(
            hintStyle: textTheme.labelMedium?.copyWith(
              color: TextColors.hintColor,
              fontWeight: FontWeight.w400,
              fontSize: FontSizeManager.fontSize16,
            ),
            isDense: true,
            fillColor: AppColors.white,
            filled: true,
            contentPadding: EdgeInsetsDirectional.only(
              start: 1.w,
              end: 10.h,
              top: 15.h,
              bottom: 15.h,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(RoundSizeManager.r10),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(RoundSizeManager.r10),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(RoundSizeManager.r10)),
          ),
          focusNode: focusNode,
          isExpanded: true,
          value: initialValue,
          hint: Text(
            hintText,
            style: textTheme.labelMedium?.copyWith(
              color: TextColors.hintColor,
              fontWeight: FontWeight.w400,
              fontSize: FontSizeManager.fontSize16,
            ),
          ),
          buttonStyleData: const ButtonStyleData(padding: EdgeInsets.zero),
          dropdownStyleData: DropdownStyleData(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(RoundSizeManager.r10)),
          ),
          iconStyleData: IconStyleData(
            icon: Icon(
              Icons.keyboard_arrow_down,
              size: 25.h,
              color: AppColors.grey,
            ),
          ),
          items: buildDropdownList(items),
          validator: validator,

          onChanged: (value) {
            initialValue = value;
            if (onChanged != null) {
              onChanged!(value);
            }
          },
          style: textTheme.bodyMedium?.copyWith(color: TextColors.titleColor),
          onSaved: onSaved,
        ),
      ],
    );
  }

  List<DropdownMenuItem<CustomDropDownItem>>? buildDropdownList(
    List<CustomDropDownItem>? list,
  ) {
    return list == null || ignoring
        ? null
        : list.map((CustomDropDownItem item) {
            return DropdownMenuItem<CustomDropDownItem>(
              value: item,
              child: Text(item.value),
            );
          }).toList();
  }
}
