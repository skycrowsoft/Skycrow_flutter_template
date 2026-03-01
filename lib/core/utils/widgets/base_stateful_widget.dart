import 'dart:developer';

import 'package:flutter/material.dart';

import '../../managers/BaseManagers/platform_manager.dart';
import '../../managers/BaseManagers/screen_sizer.dart';
import '../../managers/BaseManagers/themer.dart';
import '../../mixins/git_it_mixins.dart';

abstract class BaseStatefulWidget extends StatefulWidget {
  const BaseStatefulWidget({super.key});

  @override
  // ignore: no_logic_in_create_state
  BaseState createState() => baseCreateState();

  BaseState baseCreateState();
}

abstract class BaseState<W extends BaseStatefulWidget> extends State<W>
    with GetItMixin, ScreenSizer, PlatformManager, Themer {
  int counter = 0;

  @override
  void didChangeDependencies() {
    log("counter  number call function $counter");
    // initTranslator(context);
    initScreenSizer(context);
    initThemer(context);
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return baseBuild(context);
  }

  Widget baseBuild(BuildContext context);
}
