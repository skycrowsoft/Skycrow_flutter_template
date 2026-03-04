import 'package:flutter/material.dart';
import 'package:emam/core/utils/Components/TextApp/text_app.dart';

SnackBar createSnackBar(String message) {
  return SnackBar(
    duration: const Duration(seconds: 3),
    content: TextApp(text: message),
  );
}

void showSnackBarWithContext(SnackBar snackBar, BuildContext context) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(snackBar);
}

void showSnackBarMassage(String message, BuildContext context) {
  showSnackBarWithContext(createSnackBar(message), context);
}
