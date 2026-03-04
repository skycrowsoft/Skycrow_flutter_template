import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/base_stateless_widget.dart';
import 'package:emam/core/managers/SizeManagers/font_size_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_padding_manager.dart';

//ignore:must_be_immutable
class BaseBottomSheetWidget extends BaseStatelessWidget {
  final Widget child;
  final String title;
  final Widget? closeIcon;

  BaseBottomSheetWidget({
    super.key,
    required this.child,
    required this.title,
    this.closeIcon,
  });

  @override
  Widget baseBuild(BuildContext context) {
    return SizedBox(
      child: Card(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: SpacePaddingManager.spacePaddingW20, vertical: SpacePaddingManager.spacePaddingH16),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: Color(0xFF0F0F0F),
                        fontSize: FontSizeManager.fontSize18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    ?closeIcon,
                  ],
                ),
                SingleChildScrollView(child: child),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
