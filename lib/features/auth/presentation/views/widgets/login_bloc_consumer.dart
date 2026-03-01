import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/enums/general.dart';
import '../../../../../core/managers/SizeManagers/spacing_size_manager.dart';
import '../../../../../core/routing/app_routes_manager.dart';
import '../../../../../core/utils/Alerts/sweet_alert.dart';
import '../../../../../core/utils/Colors/app_colors.dart';
import '../../../../../core/utils/Components/FiledComponents/phone_number_form_filed_widget.dart';
import '../../../../../core/utils/Components/app_buttons/app_elevated_button.dart';
import '../../../../../core/utils/Components/loaders/loader_widget.dart';
import '../../../../../core/utils/Components/snackbars/custom_snackbar.dart';
import '../../../../../core/localization/app_localization_keys.dart';
import '../../../../../core/utils/utils.dart';
import '../../controllers/login/login_cubit.dart';

class LoginBlocConsumer extends StatelessWidget {
  const LoginBlocConsumer({
    super.key,
    required this.phoneNumberFormFieldKey,
    required this.passwordController,
  });

  final GlobalKey<PhoneNumberFormFiledWidgetState> phoneNumberFormFieldKey;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state.flowStateApp == FlowStateApp.success) {
          Utils.goToRoute(isRemoveUntil: true, AppRoutesManager.navigation);
        }
        if (state.flowStateApp == FlowStateApp.error) {
          /*SweetAlert.showCustomSnackBar(
            context,
            message: state.errorApiModel.message,
            isError: true,
          );*/
          SweetAlert.showBasicAlert(context, state.errorApiModel.message);
        }
      },
      builder: (context, state) {
        if (state.flowStateApp == FlowStateApp.loading) {
          return LoaderWidget();
        }
        return AppElevatedButton.withTitle(
          title: LocalizationKeys.signIn,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(SpacingSizeManager.s30),
          ),
          onPressed: () async {
            String? fullPhone = await phoneNumberFormFieldKey.currentState
                ?.getPhoneNumber();
            if (fullPhone != null && passwordController.text.isNotEmpty) {
              context.read<LoginCubit>().login(
                fullPhone,
                passwordController.text,
              );
            } else {
              showCustomSnackBar(
                context,
                message: LocalizationKeys.emailAndPassAreRequired,
              );
            }
          },
          textColor: AppColors.white,
        );
      },
    );
  }
}
