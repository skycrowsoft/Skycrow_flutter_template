import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/enums/general.dart';
import '../../../../../core/errors/error_api_model.dart';
import '../../../../../core/managers/preferences/preferences_keys.dart';
import '../../../../../core/mixins/git_it_mixins.dart';
import '../../../../../core/utils/preferences/preferences_utils.dart';
import '../../../data/models/login_res.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/auth_repository_implementation.dart';
part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> with GetItMixin {
  final AuthRepository _repo = AuthRepositoryImplementation();

  LoginCubit() : super(LoginState());

  login(phone, password) async {
    emit(state.copyWith(flowStateApp: FlowStateApp.loading));
    var result = await _repo.login(phone, password);

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            flowStateApp: FlowStateApp.error,
            errorApiModel: failure,
          ),
        );
      },
      (response) async {
        await setUserData(
          accessToken: response.data.accessToken,
          refreshToken: response.data.refreshToken,
        );
        emit(
          state.copyWith(
            flowStateApp: FlowStateApp.success,
            response: response,
          ),
        );
      },
    );
  }

  Future<void> setUserData({
    required String accessToken,
    required String refreshToken,
  }) async {
    await PreferencesUtils.setString(
      PreferencesKeys.accessToken.name,
      accessToken,
    );

    await PreferencesUtils.setString(
      PreferencesKeys.refreshToken.name,
      refreshToken,
    );
  }
}
