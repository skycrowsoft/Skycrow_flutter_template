import 'package:flutter/material.dart';
import 'package:emam/core/managers/ColorsManager/color_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_padding_manager.dart';

import '../../../managers/SizeManagers/round_size_manager.dart';

class PaginationLoaderWidget extends StatelessWidget {
  final bool isLoading;

  const PaginationLoaderWidget({super.key, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      curve: Curves.bounceInOut,
      padding:  EdgeInsets.all(RoundSizeManager.r10),
      height: isLoading ? 55.0 : 0,
      color: isLoading ? Theme.of(context).cardColor : ColorManager.transparent,
      duration: const Duration(milliseconds: 300),
      child: const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
