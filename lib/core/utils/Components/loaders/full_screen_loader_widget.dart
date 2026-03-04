import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../Colors/app_colors.dart';
import 'square_circle_loading_widget.dart';
import 'package:emam/core/managers/SizeManagers/font_size_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_padding_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_sizebox_manager.dart';

class FullScreenLoaderWidget extends StatelessWidget {
  final String? message;
  final String? lottieFile;

  const FullScreenLoaderWidget({super.key, this.message, this.lottieFile});

  factory FullScreenLoaderWidget.onlyAnimation() {
    return const FullScreenLoaderWidget();
  }

  factory FullScreenLoaderWidget.withLottieFile(String txt, String lottie) {
    return FullScreenLoaderWidget(
      message: txt,
      lottieFile: lottie,
    );
  }

  factory FullScreenLoaderWidget.message(String message) {
    return FullScreenLoaderWidget(message: message);
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Container(
      color: AppColors.primary.withAlpha(180),
      child: Center(
          child:  message != null
                  ? txtWithLoading(theme.cardColor)
                  : flashLoading(theme.cardColor)),
    );
  }

  Widget flashLoading(Color color) => SquareCircleLoadingWidget(color: color);

  Widget txtWithLoading(Color color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        flashLoading(color),
        SpaceSizeBoxManager.spaceH20,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: SpacePaddingManager.spacePaddingW10),
          child: Text(message!,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: FontSizeManager.fontSize20, color: color)),
        )
      ],
    );
  }

}
