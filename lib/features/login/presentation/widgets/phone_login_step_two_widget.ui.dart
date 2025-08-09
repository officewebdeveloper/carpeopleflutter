import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../my_ads/presentation/bloc/my_ads_list_bloc.dart';
import '../../data/models/otp_model.dart';
import '../bloc/confirm_otp_code_bloc.dart';
import '../bloc/send_sms_code_bloc.dart';
import '../cubit/phone_number_cubit.dart';
import 'otp_code_input_field.dart';
import 'otp_validate_button.dart';
import 'phone_login_step_two_widget.dart';
import 'resend_code_section.dart';

class PhoneLoginStepTwoWidgetView extends WidgetView<PhoneLoginStepTwoWidget,
    PhoneLoginStepTwoWidgetController> {
  const PhoneLoginStepTwoWidgetView(
    PhoneLoginStepTwoWidgetController state, {
    Key? key,
  }) : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Align(
          alignment: Alignment.center,
          child: BlocListener<MyAdsListBloc, MyAdsListState>(
            listener: state.adsListHandler,
            child: BlocListener<SendSmsCodeBloc, SendSmsCodeState>(
              listener: state.sendSmsCodeHandler,
              child: BlocConsumer<ConfirmOtpCodeBloc, ConfirmOtpCodeState>(
                listener: state.otpCodeHandler,
                builder: (context, coState) {
                  return SizedBox(
                    width: double.infinity,
                    child: Column(
                      children: <Widget>[
                        LoginStepTwoHeader(
                          setOtpData: state.updateOtpData,
                        ),
                        OtpCodeInputField(
                          otpCodeController: state.otpCodeController,
                          currentCode: state.currentCode,
                          focusNode: state.focusNode,
                          onCodeChanged: state.onCodeChanged,
                          onCodeSubmitted: state.onCodeSubmitted,
                        ),
                        OtpValidateButton(
                          isActive: state.isActive,
                          onValidateTap: state.onValidateTap,
                        ),
                        ResendCodeSection(
                          status: state.status,
                          endTime: state.endTime,
                          timerController: state.timerController,
                          onResendTap: state.onResendTap,
                          onEnd: state.onEnd,
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class LoginStepTwoHeader extends StatelessWidget {
  const LoginStepTwoHeader({
    Key? key,
    required this.setOtpData,
  }) : super(key: key);

  final Function(OtpModel otpModel) setOtpData;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(top: StyleConsts.largeMargin),
      child: Column(
        children: <Widget>[
          Text(
            AppLocalizations.of(context)!.enterVerificationCode,
            style: TextStyles.textMediumBold.copyWith(fontSize: 18),
          ),
          Container(
            width: 285,
            margin: const EdgeInsetsDirectional.only(top: 8),
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: BlocBuilder<PhoneNumberCubit, OtpModel>(
                builder: (context, otp) {
                  setOtpData(otp);
                  return Text(
                    '${AppLocalizations.of(context)!.enterVerificationCodeDetail}\n${AppUtil.formatPhoneNumber(otp.phoneNumber!)}',
                    style: TextStyles.textMedium
                        .copyWith(color: AppColors.textSubtitleColor),
                    textAlign: TextAlign.center,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
