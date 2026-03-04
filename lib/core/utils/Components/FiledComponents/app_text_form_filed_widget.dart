import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../gen/assets.gen.dart';
import '../../../managers/BaseManagers/themer.dart';
import '../../../managers/SizeManagers/font_size_manager.dart';
import '../../../managers/SizeManagers/round_size_manager.dart';
import '../../Colors/app_colors.dart';
import '../../Colors/text_colors.dart';
import '../../style/text_style.dart';
import 'package:emam/core/managers/SizeManagers/space_sizebox_manager.dart';
import 'package:emam/core/managers/SizeManagers/font_size_manager.dart';
import 'package:emam/core/managers/SizeManagers/round_size_manager.dart';

class AppTextFormField extends StatefulWidget {
  final String? title;
  final String? hintText;
  final String? labelText;
  final String? helperText;
  final String? initialValue;
  final double? radius;
  final bool obscure;
  final bool showObscure;
  final bool enable;
  final bool readOnly;
  final void Function(String?)? onSaved;
  final void Function(String?)? onFieldSubmitted;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final TextInputType? textInputType;
  final TextInputAction? textInputAction;
  final TextEditingController? controller;
  final int maxLines;
  final int? maxLength;
  final String? customCounterText;
  final Color? enableBorderColor;
  final Color background;
  final Color? focusColor;
  final FocusNode? focusNode;
  final IconData? suffixIcon;

  final Widget? prefix;
  final Widget? suffix;
  final BoxConstraints? suffixConstrains;
  final BoxConstraints? prefixConstrains;
  final Function()? onTapSuffixIcon;
  final Iterable<String>? autofillHints;
  final TextStyle? titleStyle;
  final TextStyle? hintStyle;
  final Widget? label;
  final List<TextInputFormatter>? inputFormatters;

  const AppTextFormField({
    super.key,
    this.title,
    required this.hintText,
    this.onSaved,
    this.helperText,
    this.labelText,
    this.onChanged,
    this.initialValue,
    this.onFieldSubmitted,
    this.textInputAction,
    this.obscure = false,
    this.showObscure = false,
    this.enable = true,
    this.readOnly = false,
    this.maxLines = 1,
    this.maxLength,
    this.textInputType,
    this.validator,
    this.controller,
    this.inputFormatters,
    this.customCounterText,
    this.enableBorderColor,
    this.focusColor,
    this.focusNode,
    this.suffixIcon,
    this.prefix,
    this.suffix,
    this.onTapSuffixIcon,
    this.autofillHints,
    this.titleStyle,
    this.hintStyle,
    this.radius,
    this.label,
    this.suffixConstrains,
    this.prefixConstrains,
    this.background = AppColors.mainBackground,
  }) : assert(initialValue == null || controller == null);

  @override
  State<AppTextFormField> createState() => _AppTextFormFieldState();
}

class _AppTextFormFieldState extends State<AppTextFormField> with Themer {
  bool obscure = true;
  bool setObscure = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    initThemer(context);
    if (!setObscure) {
      obscure = widget.obscure;
      setObscure = true;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.label != null
            ? widget.label!
            : RichText(
                text: TextSpan(
                  text: widget.title,
                  style:
                      widget.titleStyle ??
                      textTheme.titleMedium?.copyWith(
                        fontSize: FontSizeManager.fontSize14,
                        color: TextColors.titleColor,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
        SpaceSizeBoxManager.spaceV10,
        TextFormField(
          enabled: widget.enable,
          readOnly: widget.readOnly,
          initialValue: widget.initialValue,
          obscureText: obscure,
          style: AppTextStyle.semiBold14.copyWith(
            color: TextColors.titleColor,
            fontSize: FontSizeManager.fontSize16,
          ),
          controller: widget.controller,
          autofillHints: widget.autofillHints,
          inputFormatters: widget.inputFormatters,
          focusNode: widget.focusNode,
          decoration: InputDecoration(
            floatingLabelBehavior: FloatingLabelBehavior.always,
            labelText: widget.labelText,
            helperText: widget.helperText,
            counterText: widget.customCounterText,
            hintText: widget.hintText,
            fillColor: widget.background,
            filled: true,
            contentPadding: EdgeInsets.all(RoundSizeManager.r8),
            hintStyle:
                widget.hintStyle ??
                AppTextStyle.regular16.copyWith(
                  color: AppColors.hintText.withValues(alpha: 0.4),
                ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                widget.radius ?? RoundSizeManager.r30,
              ),
              borderSide: BorderSide(
                color: widget.enableBorderColor ?? AppColors.border,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                widget.radius ?? RoundSizeManager.r30,
              ),
              borderSide: BorderSide(
                color: widget.focusColor ?? AppColors.border,
              ),
            ),
            focusColor: widget.focusColor,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                widget.radius ?? RoundSizeManager.r30,
              ),
            ),
            suffixIcon: widget.suffix,
            suffixIconConstraints: widget.suffixConstrains,
            prefixIcon: widget.obscure
                ? GestureDetector(
                    child: Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 15.w),
                      child: Assets.svg.lock.svg(),
                    ),
                    /*onTap: () {
                      setState(() {
                        obscure = !obscure;
                      });
                    },*/
                  )
                : widget.prefix ?? SizedBox(),
            prefixIconConstraints: widget.prefixConstrains,
          ),
          onChanged: widget.onChanged,
          onFieldSubmitted: widget.onFieldSubmitted,
          onSaved: widget.onSaved,
          validator: widget.validator,
          maxLines: widget.maxLines,
          textInputAction: widget.textInputAction,
          keyboardType: widget.textInputType,
          maxLength: widget.maxLength,
          maxLengthEnforcement: MaxLengthEnforcement.enforced,
        ),
      ],
    );
  }
}

class AppTextFormFieldWithHieght extends StatefulWidget {
  final String? title;
  final bool requiredTitle;
  final String? hintText;
  final String? labelText;
  final String? helperText;
  final String? initialValue;
  final double? radius;
  final bool obscure;
  final bool showObscure;
  final bool enable;
  final bool readOnly;
  final void Function(String?) onSaved;
  final void Function(String?)? onFieldSubmitted;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final TextInputType? textInputType;
  final TextInputAction? textInputAction;
  final TextEditingController? controller;
  final int maxLines;
  final int? maxLength;
  final String? customCounterText;
  final Color? enableBorderColor;
  final Color background;
  final Color? focusColor;
  final FocusNode? focusNode;
  final IconData? suffixIcon;

  final Widget? prefix;
  final Widget? suffix;
  final Widget? prefixIconWidget;
  final Widget? suffixIconWidget;
  final Function()? onTapSuffixIcon;
  final Iterable<String>? autofillHints;
  final TextStyle? titleStyle;
  final TextStyle? hintStyle;
  final Widget? label;
  final List<TextInputFormatter>? inputFormatters;
  final double? height;
  final double? width;

  const AppTextFormFieldWithHieght({
    super.key,
    this.title,
    this.requiredTitle = true,
    required this.hintText,
    required this.onSaved,
    this.helperText,
    this.labelText,
    this.onChanged,
    this.initialValue,
    this.onFieldSubmitted,
    this.textInputAction,
    this.obscure = false,
    this.showObscure = false,
    this.enable = true,
    this.readOnly = false,
    this.maxLines = 1,
    this.maxLength,
    this.textInputType,
    this.validator,
    this.controller,
    this.inputFormatters,
    this.customCounterText,
    this.enableBorderColor,
    this.focusColor,
    this.focusNode,
    this.suffixIcon,
    this.prefix,
    this.suffix,
    this.prefixIconWidget,
    this.suffixIconWidget,
    this.onTapSuffixIcon,
    this.autofillHints,
    this.titleStyle,
    this.hintStyle,
    this.radius,
    this.label,
    this.height,
    this.width,
    this.background = AppColors.white,
  }) : assert(initialValue == null || controller == null);

  @override
  State<AppTextFormFieldWithHieght> createState() =>
      _AppTextFormFieldWithHieghtState();
}

class _AppTextFormFieldWithHieghtState extends State<AppTextFormFieldWithHieght>
    with Themer {
  bool obscure = true;
  bool setObscure = false;

  @override
  Widget build(BuildContext context) {
    initThemer(context);
    if (!setObscure) {
      obscure = widget.obscure;
      setObscure = true;
    }
    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widget.label != null
              ? widget.label ?? Container()
              : RichText(
                  text: TextSpan(
                    text: widget.requiredTitle ? widget.title : widget.title,
                    children: [
                      if (widget.requiredTitle) ...[
                        TextSpan(
                          text: " *",
                          style: textTheme.titleMedium?.copyWith(
                            fontSize: FontSizeManager.fontSize12,
                            color: TextColors.errorColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ],
                    style:
                        widget.titleStyle ??
                        textTheme.titleMedium?.copyWith(
                          fontSize: FontSizeManager.fontSize12,
                          color: TextColors.titleColor,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
          SpaceSizeBoxManager.spaceV10,
          TextFormField(
            enabled: widget.enable,
            readOnly: widget.readOnly,
            initialValue: widget.initialValue,
            obscureText: obscure,
            style: AppTextStyle.semiBold14.copyWith(
              color: TextColors.titleColor,
              fontSize: FontSizeManager.fontSize12,
            ),
            controller: widget.controller,
            autofillHints: widget.autofillHints,
            inputFormatters: widget.inputFormatters,
            focusNode: widget.focusNode,
            decoration: InputDecoration(
              floatingLabelBehavior: FloatingLabelBehavior.always,
              labelText: widget.labelText,
              helperText: widget.helperText,
              counterText: widget.customCounterText,
              hintText: widget.hintText,
              fillColor: widget.background,
              filled: true,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 15.w,
                vertical: 15.h,
              ),
              hintStyle:
                  widget.hintStyle ??
                  AppTextStyle.regular14.copyWith(color: TextColors.hintColor),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  widget.radius ?? RoundSizeManager.r8,
                ),
                borderSide: BorderSide(
                  color: widget.enableBorderColor ?? AppColors.border,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  widget.radius ?? RoundSizeManager.r8,
                ),
                borderSide: BorderSide(
                  color: widget.focusColor ?? AppColors.border,
                ),
              ),
              focusColor: widget.focusColor,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  widget.radius ?? RoundSizeManager.r8,
                ),
              ),
              suffixIcon:
                  widget.suffixIconWidget ??
                  (widget.obscure
                      ? GestureDetector(
                          child: Icon(
                            obscure
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: TextColors.hintColor,
                          ),
                          onTap: () {
                            setState(() {
                              obscure = !obscure;
                            });
                          },
                        )
                      : widget.suffixIcon != null &&
                            widget.onTapSuffixIcon != null
                      ? IconButton(
                          onPressed: widget.onTapSuffixIcon,
                          icon: Icon(
                            widget.suffixIcon,
                            color: TextColors.hintColor,
                            size: FontSizeManager.fontSize15,
                          ),
                        )
                      : widget.suffixIcon != null
                      ? Padding(
                          padding: EdgeInsetsDirectional.only(end: 30.w),
                          child: Icon(
                            widget.suffixIcon,
                            color: TextColors.hintColor,
                            size: FontSizeManager.fontSize15,
                          ),
                        )
                      : widget.suffix),
              prefixIcon: widget.prefixIconWidget,
              prefix: widget.prefix,
            ),
            onChanged: widget.onChanged,
            onFieldSubmitted: widget.onFieldSubmitted,
            onSaved: widget.onSaved,
            validator: widget.validator,
            maxLines: widget.maxLines,
            textInputAction: widget.textInputAction,
            keyboardType: widget.textInputType,
            maxLength: widget.maxLength,
            maxLengthEnforcement: MaxLengthEnforcement.enforced,
          ),
        ],
      ),
    );
  }
}
