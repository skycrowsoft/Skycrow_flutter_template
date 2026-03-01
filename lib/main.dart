import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_libphonenumber/flutter_libphonenumber.dart'
    as lib_phonenumber_plugin;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import 'package:requests_inspector/requests_inspector.dart';

import 'core/managers/BuildType/build_type.dart';
import 'core/routing/app_routes.dart';
import 'core/localization/translation.dart';
import 'core/managers/preferences/preferences_manager.dart';
import 'core/network/dio_api_manager.dart';
import 'core/routing/app_routes_manager.dart';
import 'core/theme/theme_cubit.dart';
import 'core/utils/Colors/app_colors.dart';
import 'core/utils/apis/api_services.dart';
import 'core/utils/bloc_observer/app_bloc_observer.dart';
import 'core/utils/utils.dart';
import 'features/splash/presentation/controllers/location_cubit/location_cubit.dart';
import 'gen/fonts.gen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp();
  await EasyLocalization.ensureInitialized();
  await lib_phonenumber_plugin.init();

  // Initialize Dependency Injection
  GetIt.I.registerLazySingleton<PreferencesManager>(() => PreferencesManager());
  GetIt.I.registerLazySingleton<DioApiManager>(
    () => DioApiManager(GetIt.I<PreferencesManager>(), () {
      Utils.goToRoute(AppRoutesManager.splashRoute, isRemoveUntil: true);
    }),
  );
  GetIt.I.registerLazySingleton<DioApiService>(
    () => DioApiService(GetIt.I<DioApiManager>()),
  );

  Bloc.observer = AppBlocObserver();

  runApp(
    isDevMode()
        ? RequestsInspector(
            hideInspectorBanner: true,
            child: EasyLocalization(
              supportedLocales: Translation.supportedLocales,
              path: Translation.localizationsFilesPath,
              fallbackLocale: Translation.defaultLang,
              startLocale: Translation.defaultLang,
              child: const MyApp(),
            ),
          )
        : EasyLocalization(
            supportedLocales: Translation.supportedLocales,
            path: Translation.localizationsFilesPath,
            fallbackLocale: Translation.defaultLang,
            startLocale: Translation.defaultLang,
            child: const MyApp(),
          ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ThemeCubit()),
        BlocProvider(create: (context) => LocationCubit()),
      ],
      child: ScreenUtilInit(
        designSize: Size(375, 812),
        builder: (context, child) {
          return MaterialApp(
            localizationsDelegates: context.localizationDelegates,
            debugShowCheckedModeBanner: false,
            //localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            theme: ThemeData(
              fontFamily: FontFamily.iBMPlexSansArabic,
              scaffoldBackgroundColor: Colors.white,
              colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
            ),
            routes: AppRoutes.routes,
            initialRoute: AppRoutesManager.splashRoute,
            navigatorKey: AppRoutes.mainNavigatorKey,
          );
        },
      ),
    );
  }
}
