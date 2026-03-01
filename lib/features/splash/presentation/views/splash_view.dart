import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/routing/app_routes_manager.dart';
import '../../../../core/managers/SizeManagers/spacing_size_manager.dart';
import '../../../../core/managers/preferences/preferences_manager.dart';
import '../../../../core/utils/Components/TextApp/text_app.dart';
import '../../../../core/localization/app_localization_keys.dart';
import '../../../../core/utils/res/app_images.dart';
import '../../../../core/managers/SizeManagers/font_size_manager.dart';
import '../../../../core/utils/utils.dart';
import '../../../../core/utils/widgets/base_stateful_screen_widget.dart';

class SplashView extends BaseStatefulScreenWidget {
  const SplashView({super.key});

  @override
  BaseScreenState<BaseStatefulScreenWidget> baseScreenCreateState() =>
      _SplashView();
}

class _SplashView extends BaseScreenState<SplashView> {
  bool _isNavigated = false;
  @override
  void initState() {
    //Future.wait([
    //  LocationCubit.get(context).getCurrentLocation();
    if (!mounted) return;
    //]);
    super.initState();
  }

  @override
  Widget baseScreenBuild(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              AppImages.logo,
              width: AppSizeManager.s200,
              height: AppSizeManager.s200,
            ).animate().flipH(duration: 2500.milliseconds),
            TextApp(
                  text: LocalizationKeys.appName,
                  fontSize: FontSizeManager.fontSize24,
                )
                .animate(
                  onComplete: (controller) async {
                    if (_isNavigated) return;
                    _isNavigated = true;
                    String? userToken = await PreferencesManager()
                        .getAccessToken();
                    userToken == null
                        ? Utils.goToRoute(
                            AppRoutesManager.welcome,
                            isRemoveUntil: true,
                          )
                        : Utils.goToRoute(
                            AppRoutesManager.navigation,
                            //isReplace: true,
                            isRemoveUntil: true,
                          );
                  },
                )
                .fadeIn(duration: 3500.milliseconds),
          ],
        ),
      ),
    );
  }
}
