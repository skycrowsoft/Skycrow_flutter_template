import 'package:get_it/get_it.dart';

import '../managers/preferences/preferences_manager.dart';
import '../network/dio_api_manager.dart';
import '../utils/apis/api_services.dart';

mixin GetItMixin {
  final DioApiService dioApiService = GetIt.I<DioApiService>();
  final DioApiManager dioApiManager = GetIt.I<DioApiManager>();
  final PreferencesManager sharedPreferences = GetIt.I<PreferencesManager>();
}
