import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../extensions/extension_string.dart';
import '../../../managers/SizeManagers/round_size_manager.dart';
import '../../../validations/validator.dart';
import '../../Colors/app_colors.dart';
import '../../Colors/text_colors.dart';
import '../../Formats/app_date_format.dart';

import 'package:emam/core/managers/ColorsManager/color_manager.dart';
import 'package:emam/core/managers/SizeManagers/font_size_manager.dart';
import 'package:emam/core/managers/SizeManagers/round_size_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_padding_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_sizebox_manager.dart';



// ignore: must_be_immutable
class DateRangeFormFieldWidget extends StatelessWidget {
  final String title;
  final String languageKey;
  final bool requiredTitle;
  final bool withTitle;
  final String? hintText;
  final String? labelText;
  final String? helperText;
  final TextStyle? hintTextStyle;
  final int? minStay;
  final DateTimeRange? initialValue;
  final FormFieldSetter<DateTimeRange> onSaved;
  final FormFieldValidator<DateTimeRange>? validator;
  final ValueChanged<DateTimeRange?>? onChangedDate;

  final DateTime? value;
  final DateTime? maximumDate;
  final DateTime? minimumDate;
  final Widget? icon;

  const DateRangeFormFieldWidget({
    super.key,
    this.title = "",
    this.withTitle = true,
    this.requiredTitle = true,
    this.hintText,
    this.labelText,
    this.helperText,
    this.initialValue,
    this.value,
    this.minStay,
    required this.onSaved,
    this.languageKey = "en",
    this.validator,
    this.onChangedDate,
    this.maximumDate,
    this.minimumDate,
    this.hintTextStyle,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (withTitle) ...[
          Text(
            requiredTitle ? title.concatenateAsterisk : title,
            style: TextStyle(
              fontSize: FontSizeManager.fontSize14,
              color: TextColors.titleColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          SpaceSizeBoxManager.spaceV10,
        ],
        _DateRangeFormField(
          onSaved: onSaved,
          onChangedDate: onChangedDate,
          initialValue: initialValue,
          hintText: hintText,
          validator: validator,
          minStay: minStay,
          hintTextStyle: hintTextStyle,
          languageKey: languageKey,
          maximumDate: maximumDate,
          minimumDate: minimumDate,
          icon: icon,
        ),
      ],
    );
  }
}

class _DateRangeFormField extends FormField<DateTimeRange> {
  _DateRangeFormField({
    super.onSaved,
    ValueChanged<DateTimeRange>? onChangedDate,
    super.validator,
    super.initialValue,
    String? hintText,
    TextStyle? hintTextStyle,
    DateTime? maximumDate,
    DateTime? minimumDate,
    int? minStay,
    Widget? icon,

    required String languageKey,
  }) : super(
         builder: (FormFieldState<DateTimeRange> state) {
           return Builder(
             builder: (context) {
               return Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: <Widget>[
                   InkWell(
                     onTap: () async {
                       final DateTimeRange? picked = await showDateRangePicker(
                         builder: (context, Widget? child) => Theme(
                           data: Theme.of(context).copyWith(
                             // dialogBackgroundColor: Theme.of(
                             //   context,
                             // ).dialogBackgroundColor,
                             appBarTheme: Theme.of(context).appBarTheme
                                 .copyWith(
                                   backgroundColor: Theme.of(
                                     context,
                                   ).primaryColor,
                                   iconTheme: IconThemeData(
                                     color: Theme.of(context).primaryColor,
                                   ),
                                 ),
                             colorScheme: Theme.of(context).colorScheme
                                 .copyWith(
                                   onPrimary: ColorManager.white,
                                   primary: Theme.of(
                                     context,
                                   ).colorScheme.primary,
                                 ),
                           ),
                           child: child!,
                         ),
                         context: state.context,
                         initialDateRange: state.value ?? initialValue,
                         firstDate: minimumDate ?? DateTime.now(),
                         lastDate:
                             maximumDate ??
                             DateTime((DateTime.now().year + 10)),
                         barrierColor: AppColors.primary,
                       );

                       if (picked != null && picked != state.value) {
                         state.didChange(picked);
                         if (onChangedDate != null) {
                           onChangedDate(picked);
                         }
                       }
                     },
                     child: Container(
                       padding: EdgeInsets.symmetric(
                         horizontal: SpacePaddingManager.spacePaddingW12,
                         vertical: SpacePaddingManager.spacePaddingH12,
                       ),
                       decoration: BoxDecoration(
                         color: AppColors.white,
                         border: Border.all(
                           width: .5,
                           color:
                               state.hasError ||
                                   Validator.validateTimeRange(
                                         state.value,
                                         minStay: minStay ?? 1,
                                       ) !=
                                       null
                               ? Theme.of(context).colorScheme.error
                               : const Color(0xFFD0D0DD),
                         ),
                         borderRadius: BorderRadius.circular(RoundSizeManager.r4),
                       ),
                       child: Row(
                         mainAxisAlignment: MainAxisAlignment.start,
                         spacing: RoundSizeManager.r10,
                         children: [
                           ?icon,
                           // SvgPicture.asset(
                           //   AppIcons.calenderOutline,
                           //   colorFilter: const ColorFilter.mode(
                           //     AppColors.hint,
                           //     BlendMode.srcIn,
                           //   ),
                           // ),
                           Text(
                             state.value != null
                                 ? "${AppDateFormat.formattingOnlyMonthDay(state.value!.start, languageKey)}-${AppDateFormat.formattingOnlyMonthDay(state.value!.end, languageKey)}"
                                 : hintText ?? "",
                             style:
                                 hintTextStyle ??
                                 TextStyle(
                                   fontSize: FontSizeManager.fontSize18,
                                   color: state.value != null
                                       ? null
                                       : TextColors.hintColor,
                                 ),
                           ),
                         ],
                       ),
                     ),
                   ),
                   Visibility(
                     visible:
                         Validator.validateTimeRange(
                           state.value,
                           minStay: minStay ?? 1,
                         ) !=
                         null,
                     child: Container(
                       padding: EdgeInsets.symmetric(vertical: SpacePaddingManager.spacePaddingH8),
                       child: Text(
                         Validator.validateTimeRange(
                               state.value,
                               minStay: minStay ?? 1,
                             ) ??
                             "",
                         style: TextStyle(
                           fontSize: FontSizeManager.fontSize8,
                           color: TextColors.errorColor,
                         ),
                       ),
                     ),
                   ),
                   Visibility(
                     visible:
                         Validator.validateTimeRange(
                           state.value,
                           minStay: minStay ?? 1,
                         ) ==
                         null,
                     child: SpaceSizeBoxManager.spaceV8,
                   ),
                   state.hasError
                       ? Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 15),
                           child: Text(
                             state.errorText!,
                             style: TextStyle(
                               color: Theme.of(context).colorScheme.error,
                               fontSize: FontSizeManager.fontSize12,
                             ),
                           ),
                         )
                       : Container(),
                 ],
               );
             },
           );
         },
       );
}
