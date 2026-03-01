import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/Colors/app_colors.dart';
import 'auth_header_clipper.dart';

class AuthHeaderWidget extends StatelessWidget {
  final VoidCallback? onBackPressed;
  final bool showBackButton;

  const AuthHeaderWidget({
    super.key,
    this.onBackPressed,
    this.showBackButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: AuthHeaderClipper(),
      child: Container(
        width: double.infinity,
        height: 160.h,
        color: AppColors.primary,
        child: const SafeArea(bottom: false, child: SizedBox.shrink()),
      ),
    );
  }
}
