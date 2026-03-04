import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/Colors/app_colors.dart';
import 'auth_header_clipper.dart';
import 'package:emam/core/managers/SizeManagers/space_padding_manager.dart';

class AuthHeaderWidget extends StatelessWidget {
  const AuthHeaderWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: AuthHeaderClipper(),
      child: Container(
        width: double.infinity,
        height: SpacePaddingManager.spacePaddingH160,
        color: AppColors.primary,
        child: const SafeArea(bottom: false, child: SizedBox.shrink()),
      ),
    );
  }
}
