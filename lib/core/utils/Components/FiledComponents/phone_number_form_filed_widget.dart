import 'package:country_code_picker/country_code_picker.dart';
import 'package:country_flags/country_flags.dart';
import 'package:emam/core/managers/SizeManagers/space_padding_manager.dart';
import 'package:flutter_libphonenumber/flutter_libphonenumber.dart' as plugin;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../managers/SizeManagers/font_size_manager.dart';
import '../../../managers/SizeManagers/round_size_manager.dart';
import '../../../validations/validator.dart';
import '../../Colors/app_colors.dart';
import '../../Colors/text_colors.dart';
import '../../../localization/app_localization_keys.dart';
import '../../widgets/base_stateful_widget.dart';
import '../TextApp/text_app.dart';
import 'package:emam/core/managers/ColorsManager/color_manager.dart';

class PhoneNumberFormFiledWidget extends BaseStatefulWidget {
  final String title;
  final String? hintText;
  final String? labelText;
  final String? helperText;
  final TextStyle? titleStyle;
  final String? initialValue;
  final TextInputAction? textInputAction;
  final TextEditingController? controller;
  final bool enable;
  final bool allowEmpty;
  final bool canSkipValidate;
  final Color? enableBorderColor;
  final Color? focusColor;
  final FocusNode? focusNode;
  final double? radius;
  final AutovalidateMode autovalidateMode;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;

  const PhoneNumberFormFiledWidget({
    super.key,
    required this.title,
    this.canSkipValidate = false,
    this.helperText,
    this.titleStyle,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.labelText,
    this.hintText,
    this.initialValue,
    this.textInputAction,
    this.controller,
    this.focusNode,
    this.enable = true,
    this.enableBorderColor = AppColors.border,
    this.focusColor = AppColors.border,
    this.inputFormatters,
    this.validator,
    this.allowEmpty = false,
    this.radius,
  }) : assert(initialValue == null || controller == null);

  @override
  BaseState<BaseStatefulWidget> baseCreateState() =>
      PhoneNumberFormFiledWidgetState();
}

class PhoneNumberFormFiledWidgetState
    extends BaseState<PhoneNumberFormFiledWidget> {
  CountryCode selectedCountry = CountryCode.fromCountryCode("SA");
  int? _phoneNumberLength;
  String exampleMobile = '';

  Future<void> _getPhoneNumberLengthForCountry(String countryCode) async {
    try {
      // 1. CHANGE THE TYPE HERE
      // The method now returns Map<String, CountryWithPhoneCode>
      Map<String, plugin.CountryWithPhoneCode> allFormats = await plugin
          .getAllSupportedRegions();

      // 2. USE THE NEW CLASS
      plugin.CountryWithPhoneCode? country = allFormats[countryCode];

      if (country != null) {
        // 3. GET LENGTH FROM THE EXAMPLE NUMBER
        // This is a more direct way with the new package version.
        // We remove any non-digit characters (like spaces or dashes) before counting.
        String exampleNumber = country.exampleNumberMobileNational;

        int length = exampleNumber.replaceAll(RegExp(r'\D'), '').length;

        setState(() {
          exampleMobile = exampleNumber.replaceAll(RegExp(r'\D'), '');
          _phoneNumberLength = length;
        });
      }
    } catch (e) {
      setState(() {
        _phoneNumberLength = null;
      });
    }
  }

  Future<String?> getPhoneNumber() async {
    final rawNumber = widget.controller?.text.trim();
    final dialCode = selectedCountry.dialCode ?? '';

    if (rawNumber == null || rawNumber.isEmpty) return null;

    try {
      final parsed = await plugin.parse(
        '$dialCode$rawNumber',
        region: selectedCountry.code,
      );
      return parsed['e164']; // الناتج: +966512345678
    } catch (e) {
      debugPrint("Phone parse error: $e");
      return null;
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.initialValue != null && widget.controller == null) {
      widget.controller?.text = widget.initialValue!;
    }
    _getPhoneNumberLengthForCountry("SA");
  }

  @override
  Widget baseBuild(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: RoundSizeManager.r8,
      children: [
        RichText(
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
        Row(
          spacing: RoundSizeManager.r4,
          children: [
            // The CountryCodePicker widget
            Flexible(
              flex: 2,
              child: CountryCodePicker(
                initialSelection: 'SA',
                // Initial country selection (Saudi Arabia)
                onChanged: (country) {
                  _getPhoneNumberLengthForCountry(country.code ?? "SA");
                  setState(() {
                    selectedCountry = country;
                  });
                },
                // Style the picker to match the image
                builder: (country) => DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.mainBackground,
                    borderRadius: BorderRadius.circular(RoundSizeManager.r16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: SpacePaddingManager.spacePaddingW8,
                      vertical: SpacePaddingManager.spacePaddingH8,
                    ),

                    child: Row(
                      spacing: RoundSizeManager.r2,
                      children: [
                        if (country?.code !=
                            null) // Only show flag if country code is available
                          CountryFlag.fromCountryCode(
                            country!.code ?? 'SA',
                            height: SpacePaddingManager.spacePaddingH16,
                            // Adjust flag height as needed
                            width: SpacePaddingManager.spacePaddingW20,
                            borderRadius: RoundSizeManager.r2, // Adjust flag width as needed
                          ),
                        TextApp(
                          text: country?.dialCode ?? '',
                          fontSize: FontSizeManager.fontSize14,
                        ),
                        const Icon(
                          Icons.keyboard_arrow_down,
                          color: ColorManager.grey,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Flexible(
              flex: 5,
              child: TextFormField(
                controller: widget.controller,
                keyboardType: TextInputType.phone,
                maxLength: _phoneNumberLength,
                decoration: InputDecoration(
                  labelText: widget.labelText,
                  helperText: widget.helperText,
                  hintText: exampleMobile,
                  fillColor: AppColors.mainBackground,
                  filled: true,
                  contentPadding: EdgeInsets.all(RoundSizeManager.r8),
                  counter: SizedBox(),
                  hintStyle: textTheme.labelMedium?.copyWith(
                    color: AppColors.hintText.withValues(alpha: 0.4),
                    fontWeight: FontWeight.w500,
                    fontSize: FontSizeManager.fontSize14,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      widget.radius ?? RoundSizeManager.r26,
                    ),
                    borderSide: BorderSide(
                      color: widget.enableBorderColor ?? AppColors.border,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      widget.radius ?? RoundSizeManager.r26,
                    ),
                    borderSide: BorderSide(
                      color: widget.focusColor ?? AppColors.error,
                    ),
                  ),
                  focusColor: widget.focusColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      widget.radius ?? RoundSizeManager.r26,
                    ),
                  ),
                  // an add a hint text here
                ),
                validator:
                    widget.validator ??
                    (value) {
                      if (!widget.allowEmpty &&
                          (value == null || value.isEmpty)) {
                        return LocalizationKeys.required;
                      } else if (!Validator.isNumber(value ?? "")) {
                        return LocalizationKeys.phoneNumberInvalid;
                      } else if (_phoneNumberLength != null &&
                          value != null &&
                          value.length != _phoneNumberLength) {
                        return LocalizationKeys.phoneNumberInvalid;
                      } else {
                        return null;
                      }
                    },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
