import 'package:fluttertoast/fluttertoast.dart';

import '../Colors/app_colors.dart';
import 'package:emam/core/managers/SizeManagers/font_size_manager.dart';

void showToast(String message) {
  Fluttertoast.cancel();
  Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.TOP,
      timeInSecForIosWeb: 3,
      backgroundColor: AppColors.black,
      textColor: AppColors.white,
      fontSize: FontSizeManager.fontSize14);
}

/// reference
/// https://pub.dev/packages/fluttertoast
