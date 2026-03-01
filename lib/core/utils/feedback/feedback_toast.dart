import 'package:fluttertoast/fluttertoast.dart';

import '../Colors/app_colors.dart';

void showToast(String message) {
  Fluttertoast.cancel();
  Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.TOP,
      timeInSecForIosWeb: 3,
      backgroundColor: AppColors.black,
      textColor: AppColors.white,
      fontSize: 14.0);
}

/// reference
/// https://pub.dev/packages/fluttertoast
