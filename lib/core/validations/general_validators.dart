import 'package:flutter/material.dart';
import 'package:template/core/validations/validator.dart';

import '../extensions/context_extensions.dart';
import '../localization/app_localization_keys.dart';

class GeneralValidators {
  static String? emailValidator(String? value, BuildContext context) {
    ValidationState validationState = Validator.validateEmail(value);
    switch (validationState) {
      case ValidationState.empty:
        return context.tr(LocalizationKeys.required);
      case ValidationState.formatting:
        return context.tr(LocalizationKeys.emailInvalid);
      case ValidationState.valid:
        return null;
    }
  }

  static String? textValidator(String? value, BuildContext context) {
    ValidationState validationState = Validator.validateText(value);
    switch (validationState) {
      case ValidationState.empty:
      case ValidationState.formatting:
        return context.tr(LocalizationKeys.required);
      case ValidationState.valid:
        return null;
    }
  }
}
