import 'package:equatable/equatable.dart';

import '../../../../../core/enums/general.dart';
import '../../../../../core/errors/error_api_model.dart';
import '../../../data/models/register_res.dart';

class RegisterState extends Equatable {
  final ErrorApiModel errorApiModel;
  final FlowStateApp flowStateApp;
  final RegisterRes? response;

  const RegisterState({
    this.flowStateApp = FlowStateApp.initial,
    this.errorApiModel = const ErrorApiModel.empty(),
    this.response,
  });

  RegisterState copyWith({
    ErrorApiModel? errorApiModel,
    FlowStateApp? flowStateApp,
    RegisterRes? response,
  }) {
    return RegisterState(
      flowStateApp: flowStateApp ?? this.flowStateApp,
      errorApiModel: errorApiModel ?? this.errorApiModel,
      response: response ?? this.response,
    );
  }

  @override
  List<Object?> get props => [flowStateApp, errorApiModel, response];
}
