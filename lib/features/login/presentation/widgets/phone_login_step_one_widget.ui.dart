import 'package:flutter/material.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/widgets/widget_view.dart';
import 'email_input_field.dart';
import 'login_button.dart';
import 'login_step_one_header.dart';
import 'phone_input_field.dart';
import 'phone_login_step_one_widget.dart';

class PhoneLoginStepOneWidgetView extends WidgetView<PhoneLoginStepOneWidget,
    PhoneLoginStepOneWidgetController> {
  const PhoneLoginStepOneWidgetView(PhoneLoginStepOneWidgetController state,
      {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Align(
          alignment: Alignment.center,
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                LoginStepOneHeader(isLoginWithEmail: state.isLoginWithEmail),
                AnimatedSwitcher(
                  duration:
                      const Duration(milliseconds: AppConsts.animationDefault),
                  child: state.isLoginWithEmail
                      ? EmailInputField(
                          emailController: state.emailController,
                          onEmailChanged: state.onEmailChanged,
                          validationError: state.emailValidationError,
                        )
                      : PhoneInputField(
                          phoneNumberController: state.phoneNumberController,
                          onPhoneNumberChanged: state.onPhoneNumberChanged,
                          formKey: state.formKey,
                        ),
                ),
                LoginButton(
                  isActive: state.isActive,
                  onLoginClicked: state.onLoginClicked,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
