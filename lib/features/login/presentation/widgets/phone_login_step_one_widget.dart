import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/enums/validation_error.dart';
import '../../../../core/models/app_environment.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/firebase_util.dart';
import '../../data/models/otp_model.dart';
import '../bloc/send_sms_code_bloc.dart';
import '../cubit/phone_login_step_cubit.dart';
import '../cubit/phone_number_cubit.dart';
import 'phone_login_step_one_widget.ui.dart';

class PhoneLoginStepOneWidget extends StatefulWidget {
  const PhoneLoginStepOneWidget({Key? key}) : super(key: key);

  @override
  State<PhoneLoginStepOneWidget> createState() =>
      PhoneLoginStepOneWidgetController();
}

class PhoneLoginStepOneWidgetController extends State<PhoneLoginStepOneWidget> {
  late SendSmsCodeBloc sendSmsCodeBloc;

  final formKey = GlobalKey<FormBuilderState>();

  bool isActive = false;
  TextEditingController? phoneNumberController;
  TextEditingController? emailController;
  bool isLoginWithEmail = false;
  AppLocalizations? locale;
  bool isEmailSet = false;

  @override
  void initState() {
    super.initState();
    phoneNumberController = TextEditingController();
    emailController = TextEditingController();
  }

  @override
  void dispose() {
    phoneNumberController!.dispose();
    emailController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context);
    sendSmsCodeBloc = BlocProvider.of<SendSmsCodeBloc>(
      context,
      listen: false,
    );

    return PhoneLoginStepOneWidgetView(this);
  }

  void onLoginClicked() {
    if (isLoginWithEmail) {
      if (true) {
        setState(() {
          isEmailSet = true;
          isLoginWithEmail = false;
        });
      }
    } else {
      formKey.currentState!.save();
      if (formKey.currentState!.validate()) {
        AppUtil.showLoading(context);
        FocusManager.instance.primaryFocus?.unfocus();

        FirebaseUtil.sendOtpCode(
          context,
          phoneNumber:
              AppConsts.phonePrefix + phoneNumberController!.text.trim(),
          onCodeSent: (verificationId) {
            Sentry.addBreadcrumb(Breadcrumb(message: 'User sent otp request'));
            context.read<PhoneLoginStepCubit>().setStep(2);
            isLoginWithEmail = false;

            isEmailSet = false;

            isActive = false;
            context.read<PhoneNumberCubit>().setNumber(
                  OtpModel(
                    phoneNumber: AppConsts.phonePrefix +
                        phoneNumberController!.text.trim(),
                    verificationId: verificationId,
                  ),
                );
            emailController!.text = '';
            phoneNumberController!.text = '';
          },
        );
      }
    }
  }

  String emailValidationError(
    ValidationError? validationError,
  ) {
    switch (validationError) {
      case ValidationError.emailNotValid:
        return locale!.emailNotValidError;
      case ValidationError.isShortPassword:
        return locale!.passwordIsShortError;
      case ValidationError.notEmpty:
        return locale!.notEmptyError;
      case ValidationError.containLettersAndNumbersPassword:
        return locale!.passwordContainLettersAndNumbers;
      default:
        return '';
    }
  }

  void onEmailChanged(String value) {
    if (emailController!.text.length >= 3) {
      setState(() {
        isActive = true;
      });
    } else {
      setState(() {
        isActive = false;
      });
    }
  }

  void onPhoneNumberChanged(String? value) {
    var limit = AppConsts.environment == Environment.PROD ? 9 : 11;
    if (phoneNumberController!.text.length >= limit) {
      setState(() {
        isActive = true;
      });
    } else {
      setState(() {
        isActive = false;
      });
    }
  }
}
