part of 'login_cubit.dart';

class LoginState extends Equatable {
  final ErrorApiModel errorApiModel;
  final FlowStateApp flowStateApp;
  final LoginRes? response;

  const LoginState({
    this.flowStateApp = FlowStateApp.initial,
    this.errorApiModel = const ErrorApiModel.empty(),
    this.response,
  });

  LoginState copyWith({
    ErrorApiModel? errorApiModel,
    FlowStateApp? flowStateApp,
    LoginRes? response,
  }) {
    return LoginState(
      flowStateApp: flowStateApp ?? this.flowStateApp,
      errorApiModel: errorApiModel ?? this.errorApiModel,
      response: response ?? this.response,
    );
  }

  @override
  List<Object?> get props => [errorApiModel, flowStateApp, response];
}
