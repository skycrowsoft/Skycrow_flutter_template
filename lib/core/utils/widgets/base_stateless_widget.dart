import 'package:flutter/material.dart';

import '../../managers/BaseManagers/platform_manager.dart';
import '../../managers/BaseManagers/screen_sizer.dart';
import '../../managers/BaseManagers/themer.dart';
import '../../mixins/git_it_mixins.dart';

// ignore: must_be_immutable
abstract class BaseStatelessWidget extends StatelessWidget
    with GetItMixin, ScreenSizer, PlatformManager, Themer {
  BaseStatelessWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // initTranslator(context);
    initScreenSizer(context);
    initThemer(context);
    return baseBuild(context);
  }

  Widget baseBuild(BuildContext context);
}
