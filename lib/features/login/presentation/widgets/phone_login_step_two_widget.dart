// ignore_for_file: use_build_context_synchronously

import 'package:firebase_auth/firebase_auth.dart' as fb_auth;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_countdown_timer/index.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:sms_autofill/sms_autofill.dart';

import '../../../../core/util/app_util.dart';
import '../../../../core/util/firebase_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../car_detail/presentation/pages/shared_car_detail_page.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../my_ads/presentation/bloc/my_ads_list_bloc.dart';
import '../../../nav_manager/presentation/pages/nav_manager.dart';
import '../../data/models/otp_model.dart';
import '../bloc/confirm_otp_code_bloc.dart';
import '../bloc/send_sms_code_bloc.dart';
import '../cubit/is_send_again_active_cubit.dart';
import '../cubit/login_validation_code_timer_cubit.dart';
import '../cubit/phone_login_step_cubit.dart';
import 'phone_login_step_two_widget.ui.dart';

class PhoneLoginStepTwoWidget extends StatefulWidget {
  final String? id;

  const PhoneLoginStepTwoWidget({
    Key? key,
    this.id,
  }) : super(key: key);

  @override
  PhoneLoginStepTwoWidgetController createState() =>
      PhoneLoginStepTwoWidgetController();
}

class PhoneLoginStepTwoWidgetController extends State<PhoneLoginStepTwoWidget> {
  bool hasWidgetEnded = false;

  late ConfirmOtpCodeBloc confirmOtpCodeBloc;
  TextEditingController? otpCodeController;
  CountdownTimerController? timerController;

  fb_auth.FirebaseAuth auth = fb_auth.FirebaseAuth.instance;

  late FocusNode focusNode;

  OtpModel? otpData;
  String? verificationIdToken;
  String currentCode = "";

  String? status;

  bool isActive = false;
  late SendSmsCodeBloc sendSmsCodeBloc;

  AppLocalizations? locale;

  int endTime = DateTime.now().millisecondsSinceEpoch + 1000 * 120;

  @override
  void initState() {
    super.initState();
    otpCodeController = TextEditingController();
    SmsAutoFill().listenForCode;
    focusNode = FocusNode();
  }

  @override
  void dispose() {
    otpCodeController!.dispose();
    timerController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _initData(context);
    return PhoneLoginStepTwoWidgetView(this);
  }

  void _initData(BuildContext context) {
    locale = AppLocalizations.of(context);
    confirmOtpCodeBloc = BlocProvider.of<ConfirmOtpCodeBloc>(
      context,
      listen: false,
    );

    sendSmsCodeBloc = BlocProvider.of<SendSmsCodeBloc>(
      context,
      listen: false,
    );

    timerController = CountdownTimerController(
      endTime: endTime,
      onEnd: onEnd,
    );

    status = locale!.sendAgain;
  }

  void onEnd() {
    if (!hasWidgetEnded) {
      context.read<IsSendAgainActiveCubit>().activate();
      status = AppLocalizations.of(context)!.sendAgain;
    }
  }

  void onResendTap(bool state) {
    if (state) {
      AppUtil.showLoading(context);
      FocusManager.instance.primaryFocus?.unfocus();

      FirebaseUtil.sendOtpCode(
        context,
        phoneNumber: otpData!.phoneNumber!,
        onCodeSent: (verificationId) {
          endTime = DateTime.now().millisecondsSinceEpoch + 1000 * 120;
          timerController = CountdownTimerController(
            endTime: endTime,
            onEnd: onEnd,
          );
          timerController!.start();
          context.read<LoginValidationCodeTimerCubit>().resetTimer();
          context.read<IsSendAgainActiveCubit>().deactivate();
          verificationIdToken = verificationId;
          status = locale!.sent;
          setState(() {});
        },
      );
    }
  }

  onCodeChanged(String code) async {
    setState(() {
      currentCode = code;
      isActive = code.length == 6;
    });
    if (code.length == 6) {
      onValidateTap();
    }
  }

  onCodeSubmitted(code) {
    setState(() {
      currentCode = code;
    });
  }

  void requestFocus() {
    focusNode.requestFocus();
  }

  Future<void> onValidateTap() async {
    FocusManager.instance.primaryFocus?.unfocus();
    AppUtil.showLoading(context);
    final loggedIn = await verifyTap();

    if (loggedIn) {
      sendSmsCodeBloc.add(
        PostSendSmsCodeEvent(
          otpData!.phoneNumber,
        ),
      );
    }
  }

  Future<bool> verifyTap() async {
    fb_auth.PhoneAuthCredential credential =
        fb_auth.PhoneAuthProvider.credential(
      verificationId: verificationIdToken ?? otpData!.verificationId!,
      smsCode: currentCode,
    );

    try {
      await auth.signInWithCredential(credential);
      if (auth.currentUser != null) {
        return true;
      } else {
        AppUtil.popLoading(context);
        AppUtil.showToast(
          AppLocalizations.of(context)!.failedToVerifyPhoneNumber,
        );
        return false;
      }
    } on fb_auth.FirebaseAuthException catch (e) {
      AppUtil.popLoading(context);
      AppUtil.showToast(e.message ?? e.code);
      return false;
    } catch (e) {
      AppUtil.popLoading(context);
      AppUtil.showToast(e.toString());
      return false;
    }
  }

  void adsListHandler(BuildContext context, MyAdsListState adsListState) {
    if (adsListState is MyAdsListError) {
      AppUtil.popLoading(context);
      AppUtil.showFailureToast(context, adsListState.failure);
    }

    if (adsListState is MyAdsListLoaded) {
      AppUtil.popLoading(context);
      List<CarAd> carAds =
          adsListState.myAdsList.where((ad) => ad.status != 4).toList();
      controller.updateDefaultCarId(carAds.isNotEmpty ? carAds[0].id : "");
      controller.updateDefaultCarStatus(
          carAds.isNotEmpty ? carAds[0].status as int? : 0);
      if (widget.id == null) {
        Navigator.of(context).pushReplacementNamed(NavManager.routeName);
      } else {
        Navigator.of(context).pushReplacementNamed(
            SharedCarDetailPage.routeName,
            arguments: widget.id);
      }
    }
  }

  void sendSmsCodeHandler(BuildContext context, SendSmsCodeState state) {
    if (state is SendSmsCodeError) {
      Navigator.of(context).pop();
      AppUtil.showFailureToast(context, state.failure);
    }

    if (state is SendSmsCodeLoaded) {
      confirmOtpCodeBloc.add(
        PostConfirmOtpCodeEvent(
          1111,
          otpData!.phoneNumber,
        ),
      );
    }
  }

  Future<void> otpCodeHandler(
    BuildContext context,
    ConfirmOtpCodeState state,
  ) async {
    if (state is ConfirmOtpCodeError) {
      Navigator.of(context).pop();
      AppUtil.showFailureToast(context, state.failure);
    }

    if (state is ConfirmOtpCodeLoaded) {
      if (state.phoneConfirm.user!.status == 0) {
        Sentry.addBreadcrumb(Breadcrumb(message: 'User is banned'));
        AppUtil.popLoading(context);
        AppUtil.showToast(
          "Can't log you in, The account is banned",
        );
      } else {
        controller.updateDefaultCar(0);
        //controller.updateDefaultCarId("");
        isActive = false;
        if (state.phoneConfirm.signedUp!) {
          Sentry.addBreadcrumb(
              Breadcrumb(message: 'User authenticated, is signed up'));
          hasWidgetEnded = true;

          controller.updateUserInfo(user: state.phoneConfirm.user!);

          controller.updateIsLoggedIn(true);

          BlocProvider.of<MyAdsListBloc>(
            context,
            listen: false,
          ).add(
            GetMyAdsListEvent(state.phoneConfirm.user!.id),
          );
        } else {
          Sentry.addBreadcrumb(
            Breadcrumb(message: 'User authenticated, is not signed up'),
          );
          Navigator.pop(context);

          controller.updatePhoneNumber(state.phoneConfirm.user!.phoneNumber);
          controller.updateUserId(state.phoneConfirm.user!.id);
          hasWidgetEnded = true;
          controller.updateIsLoggedIn(false);
          context.read<PhoneLoginStepCubit>().setStep(3);
        }
      }
    }
  }

  updateOtpData(OtpModel otpModel) {
    otpData = otpModel;
  }
}
