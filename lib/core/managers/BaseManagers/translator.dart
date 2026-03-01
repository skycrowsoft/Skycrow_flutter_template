import 'package:flutter/material.dart';

import '../../localization/app_localization.dart';

/// Always keep in mind that mixin is not multiple inheritance instead
/// they are just a way to reuse our code from a class in multiple hierarchies
/// without needing to extend them.
/// Its like being able to use other people assets
/// without being their children. Its cool hah! 😝

mixin Translator {
  late AppLocalizations appLocale;
  // int i = 0;
  void initTranslator(BuildContext context) {
    // i++;
    // log("initTranslator called $i");
    appLocale = AppLocalizations.of(context)!;
  }

  String translate(String localizationKey) {
    return appLocale.translate(localizationKey) ?? localizationKey;
  }

  bool isEnglish() {
    return appLocale.isLTR();
  }
}

/// mixin can not be extendable ...
///
/// reference
/// https://medium.com/flutter-community/https-medium-com-shubhamhackzz-dart-for-flutter-mixins-in-dart-f8bb10a3d341
