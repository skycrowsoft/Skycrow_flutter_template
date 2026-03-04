import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/base_stateless_widget.dart';
import 'package:emam/core/managers/SizeManagers/space_padding_manager.dart';

// ignore: must_be_immutable
class PickerOptionWidget extends BaseStatelessWidget {
  final VoidCallback? documentClickedCallBack;
  final VoidCallback cameraClickedCallBack;
  final VoidCallback galleryClickedCallBack;
  PickerOptionWidget({
    this.documentClickedCallBack,
    required this.cameraClickedCallBack,
    required this.galleryClickedCallBack,
    super.key,
  });

  @override
  Widget baseBuild(BuildContext context) {
    return SizedBox(
      child: Card(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: SpacePaddingManager.spacePaddingW20, vertical: SpacePaddingManager.spacePaddingH36),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [],
          ),
        ),
      ),
    );
  }
}
