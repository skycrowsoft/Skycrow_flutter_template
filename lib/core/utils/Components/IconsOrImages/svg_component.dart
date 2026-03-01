import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../managers/SizeManagers/spacing_size_manager.dart';
import '../../widgets/base_stateless_widget.dart';

//ignore: must_be_immutable
class SvgComponent extends BaseStatelessWidget {
  final String path;
  final Color? color;
  final BlendMode? blendMode;
  final double? widthSvg;
  final double? heightSvg;

  SvgComponent(
    this.path, {
    this.color,
    this.blendMode,
    this.widthSvg,
    this.heightSvg,
    super.key,
  });

  @override
  Widget baseBuild(BuildContext context) {
    return SvgPicture.asset(
      path,
      width: widthSvg?? SpacingSizeManager.s10,
      height: heightSvg ?? SpacingSizeManager.s10,
      colorFilter:
          color != null
              ? ColorFilter.mode(color!, blendMode ?? BlendMode.srcIn)
              : null,
    );
  }
}
