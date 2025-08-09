import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../../../core/enums/new_car_mode.dart';
import '../../../../../core/util/app_util.dart';
import '../../../../../core/util/get_storage_controller.dart';
import '../../../../home/data/models/car_ad_model.dart';
import '../../../../my_ads/presentation/bloc/my_ads_bloc.dart';
import '../../../../nav_manager/presentation/cubit/nav_manager_cubit.dart';
import '../../../../profile/domain/entities/user.dart';
import '../../../../profile/domain/util/driver_license_util.dart';
import '../../../../profile/presentation/bloc/get_user_info_bloc.dart';
import '../../../../profile/presentation/cubit/update_driver_license_cubit.dart';
import '../../bloc/new_add_blocs/send_about_car_bloc.dart';
import '../../cubit/extra_text_cubit.dart';
import 'ad_sent_bottom_sheet.dart';
import 'step_five_widget.ui.dart';
import 'step_fourth_widget.dart';
import 'step_one_widget.dart';
import 'step_three_widget.dart';
import 'step_two_widget.dart';

bool isInitialLoadFifthStep = true;

class StepFiveWidget extends StatefulWidget {
  final int step;
  final NewCarMode? newCarMode;
  final CarAdModel carAdModel;
  final ISentrySpan transaction;

  const StepFiveWidget({
    Key? key,
    required this.step,
    required this.newCarMode,
    required this.carAdModel,
    required this.transaction,
  }) : super(key: key);

  @override
  State<StepFiveWidget> createState() => StepFiveWidgetController();
}

class StepFiveWidgetController extends State<StepFiveWidget> {
  AppLocalizations? locale;
  SendAboutCarBloc? sendAboutCarBloc;
  GetStorageController? controller;
  final formKey = GlobalKey<FormBuilderState>();
  ExtraTextCubit? extraTextCubit;

  late ISentrySpan step5Transaction;
  User? user;

  @override
  void initState() {
    super.initState();
    step5Transaction = widget.transaction.startChild("step5");
    Future.delayed(Duration.zero, () {
      context.read<UpdateDriverLicenseCubit>().deletePicture();
      getUserInfo();
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _initData(context);
    return StepFiveWidgetView(this);
  }

  void _initData(
    BuildContext context,
  ) {
    locale = AppLocalizations.of(context);
    controller = Get.put(GetStorageController());

    sendAboutCarBloc = BlocProvider.of<SendAboutCarBloc>(
      context,
      listen: false,
    );

    extraTextCubit = BlocProvider.of<ExtraTextCubit>(
      context,
      listen: false,
    );

    if (isInitialLoadFifthStep) {
      if (widget.newCarMode == NewCarMode.completeAd ||
          widget.newCarMode == NewCarMode.editAd) {
        if (widget.carAdModel.details != null) {
          extraTextCubit!.setExtraText(widget.carAdModel.details!);
        } else {
          extraTextCubit!.setExtraText('');
        }
      } else {
        extraTextCubit!.setExtraText('');
      }

      isInitialLoadFifthStep = false;
    }
  }

  void sendAboutCarStateHandler(BuildContext context, SendAboutCarState state) {
    if (state is SendAboutCarLoading) {
      AppUtil.showLoading(context);
    }

    if (state is SendAboutCarError) {
      Navigator.of(context).pop();
      final errorMsg = AppUtil.mapFailureToMessage(context, state.failure);
      step5Transaction.status = SpanStatus.fromString(errorMsg);
      AppUtil.showToast(errorMsg);
    }

    if (state is SendAboutCarLoaded) {
      try {
        Navigator.of(context).pop();
        Navigator.of(context).pop();
        AppUtil.updateDefaultCar(context, state.myAds);
        controller!.updateLastCompleteStep(0);
        isInitialLoadFirstStep = true;
        isInitialLoadSecondStep = true;
        isInitialLoadThirdStep = true;
        isInitialLoadFourthStep = true;
        isInitialLoadFifthStep = true;

        step5Transaction.status = const SpanStatus.ok();
        step5Transaction.finish();
        widget.transaction.finish();
        showModalBottomSheet(
          enableDrag: false,
          isDismissible: false,
          backgroundColor: Colors.transparent,
          isScrollControlled: true,
          context: context,
          builder: (context) => AdSentBottomSheet(
            onTap: () {
              Navigator.of(context).pop();
              context.read<NavManagerCubit>().changePage(0);
              AppUtil.getAds(context);
              context.read<MyAdsBloc>().add(
                    GetMyAdsEvent(controller!.getUserId),
                  );
            },
          ),
        );
      } catch (e, s) {
        step5Transaction.throwable = e;
        step5Transaction.status = const SpanStatus.internalError();
        AppUtil.captureException(e, stackTrace: s);
      }
    }
  }

  void onSaveTap() {
    try {
      if (user != null) {
        if (DriverLicenseUtil.hasNotUploaded(user)) {
          AppUtil.showToast(locale!.pleaseUploadYourDriversLicense);
        } else {
          formKey.currentState!.save();
          if (formKey.currentState!.validate()) {
            FocusManager.instance.primaryFocus?.unfocus();
            sendAboutCarBloc!.add(
              PostSendAboutCarEvent(
                controller!.getAdTrackId,
                formKey.currentState?.fields['extraText']?.value ?? "",
              ),
            );
          }
        }
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void getUserInfo() {
    context.read<GetUserInfoBloc>().add(
          GetUserInfoByIdEvent(
            controller!.getUserId,
          ),
        );
  }

  void userInfoStateHandler(BuildContext context, GetUserInfoState state) {
    if (state is GetUserInfoLoaded) {
      user = state.user;
    }
  }
}
