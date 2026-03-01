// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';

import '../../../gen/assets.gen.dart';
import '../models/Locale/language_model.dart';

class Translation {
  static const englishCode = 'en';
  static const arabicCode = 'ar';

  static final englishData = LanguageModel(
    name: 'English',
    code: englishCode,
    flag: Assets.images.flagEn.path,
  );
  static final arabicData = LanguageModel(
    name: 'العربية',
    code: arabicCode,
    flag: Assets.images.flagAr.path,
  );

  static final supportedLang = [arabicData, englishData];
  static final supportedLocales = supportedLang
      .map((lang) => Locale(lang.code))
      .toList();

  static final defaultLang = Locale(Translation.arabicData.code);

  static const localizationsFilesPath = 'assets/locales';
}
