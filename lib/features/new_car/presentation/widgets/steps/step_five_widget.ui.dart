import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';

import '../../../../../core/widgets/custom_loading_widget.dart';
import '../../../../../core/widgets/http_error_widget.dart';
import '../../../../../core/widgets/widget_view.dart';
import '../../../../profile/domain/util/driver_license_util.dart';
import '../../../../profile/presentation/bloc/get_user_info_bloc.dart';
import '../../../../profile/presentation/widgets/edit_profile_driver_license.dart';
import '../../bloc/new_add_blocs/send_about_car_bloc.dart';
import '../extra_detail_card.dart';
import '../step_header_widget.dart';
import '../stepper_button.dart';
import 'step_five_widget.dart';

class StepFiveWidgetView
    extends WidgetView<StepFiveWidget, StepFiveWidgetController> {
  const StepFiveWidgetView(StepFiveWidgetController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return KeyboardDismisser(
      child: Column(
        children: [
          StepHeaderWidget(
            step: widget.step,
          ),
          Expanded(
            child: BlocConsumer<GetUserInfoBloc, GetUserInfoState>(
              listener: state.userInfoStateHandler,
              builder: (context, uiState) {
                if (uiState is GetUserInfoLoading) {
                  return const CustomLoadingWidget(pop: true);
                } else if (uiState is GetUserInfoLoaded) {
                  return ListView(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: Column(
                          children: <Widget>[
                            UserDriverLicenseCard(
                              locale: state.locale,
                              driverLicenseStatus:
                                  uiState.user.driverLicenseStatus?.toInt(),
                              handleDriverLicenseState:
                                  DriverLicenseUtil.handleDriverLicenseState,
                              onDriversLicenseTapped: (str) =>
                                  DriverLicenseUtil.onDriversLicenseTapped(
                                context,
                                str,
                              ),
                            ),
                            ExtraDetailCard(
                              formKey: state.formKey,
                            )
                          ],
                        ),
                      ),
                    ],
                  );
                } else if (uiState is GetUserInfoError) {
                  return HttpErrorWidget(
                    failure: uiState.failure,
                    onRetry: state.getUserInfo,
                  );
                } else {
                  return const Offstage();
                }
              },
            ),
          ),
          BlocListener<SendAboutCarBloc, SendAboutCarState>(
            listener: state.sendAboutCarStateHandler,
            child: StepperButton(
              title: AppLocalizations.of(context)!.save,
              onTapNext: state.onSaveTap,
            ),
          ),
        ],
      ),
    );
  }
}
