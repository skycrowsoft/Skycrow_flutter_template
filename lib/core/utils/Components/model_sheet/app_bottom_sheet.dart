import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'base_bottom_sheet_widget.dart';
import 'package:emam/core/extensions/context_extensions.dart';
import 'package:emam/core/managers/SizeManagers/round_size_manager.dart';

class AppBottomSheet {
  static openAppBottomSheet(
      {required BuildContext context,
      required Widget child,
      required String title,
      Widget? closeIcon}) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(RoundSizeManager.r20),
          topRight: Radius.circular(RoundSizeManager.r20),
        ),
      ),
      builder: (context) => Padding(
        padding:
            EdgeInsets.only(bottom: context.mediaQuery.viewInsets.bottom),
        child: BaseBottomSheetWidget(
          closeIcon: closeIcon,
          title: title,
          child: child,
        ),
      ),
    );
  }

  static openBaseBottomSheet({
    required BuildContext context,
    required Widget child,
    Color? backgroundColor,
  }) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: bottomSheetShapes,
      backgroundColor: backgroundColor,
      builder: (context) => Padding(
        padding:
            EdgeInsets.only(bottom: context.mediaQuery.viewInsets.bottom),
        child: child,
      ),
    );
  }

  /// Shared Between Bottom Sheets

  static final bottomSheetShapes = RoundedRectangleBorder(
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(RoundSizeManager.r20),
      topRight: Radius.circular(RoundSizeManager.r20),
    ),
  );
}
