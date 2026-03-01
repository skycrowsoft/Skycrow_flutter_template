import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension DateTimeFormattingExtensions on DateTime {
  String formatAppDate(String locale) => DateFormat.yMMMMd(locale).format(this);

  String formatDatePicker(String locale) => DateFormat.yMMMMd(locale).format(this);

  String formatToMonth(String locale) => DateFormat.yMMMM(locale).format(this);

  String formatMonthDay(String locale) => DateFormat.yMMMd(locale).format(this);

  String formatOnlyMonthDay(String locale) => DateFormat.MMMd(locale).format(this);

  String formatOnlyYearMonth(String locale) => DateFormat.yMMM(locale).format(this);

  String formatOnlyMonth(String locale) => DateFormat.MMM(locale).format(this);

  String formatApiDate(String locale) => DateFormat("yyyy-MM-dd", locale).format(this);

  String formatTime(String locale) => DateFormat.jm(locale).format(this);

  String formatDateTime(String locale) =>
      DateFormat.yMMMMd(locale).add_jm().format(this);
}

extension NullableDateTimeFormattingExtension on DateTime? {
  String tryFormatAppDate(String locale) {
    try {
      return this?.formatAppDate(locale) ?? '';
    } catch (e) {
      return '';
    }
  }
}

extension TimeOfDayFormattingExtension on TimeOfDay {
  String formatTime(String locale) =>
      DateFormat.jm(locale).format(DateTime(2000, 1, hour, minute));
}

extension StringParsingExtensions on String {
  DateTime parseAsDatePicker(String locale) =>
      DateFormat.yMMMMd(locale).parse(this);

  DateTime parseApiDate() =>
      DateTime.tryParse(this) ?? DateFormat("MM/dd/yyyy").parse(this);

  DateTime parseCustomApiDate() =>
      DateFormat('dd/MM/yyyy h:m').parse(this);
}
