import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import '../../managers/BaseManagers/loading_manager.dart';
import '../../mixins/git_it_mixins.dart';
import 'base_stateful_widget.dart';

abstract class BaseStatefulScreenWidget extends BaseStatefulWidget {
  const BaseStatefulScreenWidget({super.key});

  @override
  BaseScreenState baseCreateState() => baseScreenCreateState();

  BaseScreenState baseScreenCreateState();
}

abstract class BaseScreenState<W extends BaseStatefulScreenWidget>
    extends BaseState<W>
    with LoadingManager, GetItMixin {
  @override
  Widget baseBuild(BuildContext context) {
    return Material(
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle(

            ),
            child: baseScreenBuild(context),
          ),
          loadingManagerWidget(),
        ],
      ),
    );
  }

  void changeState() {
    setState(() {});
  }

  @override
  void runChangeState() {
    changeState();
  }

  Widget baseScreenBuild(BuildContext context);
}
