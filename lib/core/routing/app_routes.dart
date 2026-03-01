import 'package:flutter/material.dart';

import '../../features/auth/presentation/views/login.dart';
import '../../features/auth/presentation/views/otp_verification_screen.dart';
import '../../features/auth/presentation/views/register.dart';
import '../../features/auth/presentation/views/two_step_verification_screen.dart';
import '../../features/auth/presentation/views/welcome_screen.dart';
import '../../features/splash/presentation/views/splash_view.dart';
import 'app_routes_manager.dart';

class AppRoutes {
  static final GlobalKey<NavigatorState> mainNavigatorKey =
      GlobalKey<NavigatorState>();

  static final Map<String, Widget Function(BuildContext)> routes = {
    AppRoutesManager.splashRoute: (context) => SplashView(),
    AppRoutesManager.welcome: (context) => const WelcomeScreen(),
    AppRoutesManager.login: (context) => const LoginScreen(),
    AppRoutesManager.register: (context) => const RegisterScreen(),
    AppRoutesManager.twoStepVerification: (context) =>
        const TwoStepVerificationScreen(),
    AppRoutesManager.otpVerification: (context) =>
        const OtpVerificationScreen(),
  };
}
