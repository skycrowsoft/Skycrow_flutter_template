import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:template/features/auth/presentation/controllers/register/register_state.dart';

import '../../../../../core/enums/general.dart';
import '../../../../../core/errors/error_api_model.dart';
import '../../../data/models/register_req.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/auth_repository_implementation.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final AuthRepository _repo = AuthRepositoryImplementation();

  RegisterCubit() : super(RegisterState());

  register(RegisterReq request) async {
    emit(state.copyWith(flowStateApp: FlowStateApp.loading));
    try {
      var result = await _repo.customerRegister(request);
      result.fold(
        (failure) {
          log(failure.message.toString());
          emit(
            state.copyWith(
              flowStateApp: FlowStateApp.error,
              errorApiModel: failure,
            ),
          );
        },
        (response) {
          emit(
            state.copyWith(
              flowStateApp: FlowStateApp.success,
              response: response,
            ),
          );
        },
      );
    } catch (e) {
      log(e.toString());
      emit(
        state.copyWith(
          flowStateApp: FlowStateApp.error,
          errorApiModel: ErrorApiModel.identifyError(error: e),
        ),
      );
    }
  }
}
