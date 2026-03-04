import 'dart:developer';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../routing/app_routes.dart';
import '../network/dio_api_manager.dart';
import 'Colors/app_colors.dart';
import 'Components/TextApp/text_app.dart';
import 'package:emam/core/managers/SizeManagers/font_size_manager.dart';

class Utils {
  static void goToRoute(
    String route, {
    bool isReplace = false,
    bool isRemoveUntil = false,
    Function()? onBackPress,
    Object? args,
  }) {
    final navigatorState = AppRoutes.mainNavigatorKey.currentState;

    if (navigatorState == null) {
      throw Exception("Can't navigate: Navigator state is null.");
    }

    if (isRemoveUntil) {
      navigatorState.pushNamedAndRemoveUntil(
        route,
        (_) => false,
        arguments: args,
      );
    } else if (isReplace) {
      navigatorState.pushReplacementNamed(route, arguments: args);
    } else {
      navigatorState.pushNamed(route, arguments: args).then((value) {
        if (onBackPress != null) {
          onBackPress();
        }
      });
    }
  }

  static String formatDuration(Duration duration) {
    if (duration.inSeconds < 60) {
      return "${duration.inSeconds}sec ago";
    } else if (duration.inMinutes < 60) {
      return "${duration.inMinutes}min ago";
    } else if (duration.inHours < 24) {
      return "${duration.inHours}hr ago";
    } else {
      return "${duration.inDays}d ago";
    }
  }

  static T getArgumentFromMainNavigator<T>(String key, BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    log("args: $args");
    if (args is Map<String, dynamic> && args.containsKey(key)) {
      final value = args[key];
      if (value is T) {
        return value;
      } else {
        throw Exception('Expected type $T but got ${value.runtimeType}');
      }
    } else {
      if (T is String? || T is int? || T is double? || T is bool?) {
        return args as T;
      } else {
        throw Exception('No arguments found or invalid format.');
      }
    }
  }

  static Future<XFile> downloadImage(String url) async {
    final tempDir = await getTemporaryDirectory();
    String path = "${tempDir.path}/${url.split("/").last}";
    // Get the image data from the URL
    final response = await GetIt.I.get<DioApiManager>().dio.download(url, path);

    if (response.statusCode == 200) {
      // Get the system's temporary directory

      // Create a file to save the image

      // Write the image data to the file
      return XFile(path);
    } else {
      throw Exception('Failed to download image');
    }
  }

  static String formatPrice(double value) {
    final formatter = NumberFormat('#,###');

    if (value % 1 == 0) {
      return formatter.format(value.toInt());
    } else {
      return formatter.format(value);
    }
  }

  static Widget priceHelper(double price, {Color? priceColor}) {
    return Row(
      children: [
        TextApp(
          text: formatPrice(price),
          style: TextStyle(
            fontSize: FontSizeManager.fontSize18,
            fontWeight: FontWeight.w500,
            color: priceColor ?? AppColors.primary,
          ),
        ),
        6.horizontalSpace,
        TextApp(
          text: 'qar',
          style: TextStyle(
            fontSize: FontSizeManager.fontSize18,
            fontWeight: FontWeight.w500,
            color: priceColor ?? AppColors.primary,
          ),
        ),
        // Assets.svg.ryal.svg(),
      ],
    );
  }
}
