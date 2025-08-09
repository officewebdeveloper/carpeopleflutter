import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/widgets/widget_view.dart';
import '../../../data/models/car_conditions_model.dart';
import '../../bloc/new_add_blocs/send_swap_details_bloc.dart';
import '../../cubit/car_condition_cubit.dart';
import '../date_options_card.dart';
import '../insurance_detail_card.dart';
import '../return_conditions_card.dart';
import '../step_header_widget.dart';
import '../stepper_button.dart';
import '../swap_location_and_time_card.dart';
import 'step_fourth_widget.dart';

class StepFourWidgetView
    extends WidgetView<StepFourWidget, StepFourWidgetController> {
  const StepFourWidgetView(StepFourWidgetController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StepHeaderWidget(
          step: widget.step,
        ),
        Expanded(
            child: ListView(
          children: [
            SizedBox(
              width: double.infinity,
              child: Column(
                children: <Widget>[
                  SwapLocationAndTimeCard(
                    onAreaSelected: state.onAreaSelected,
                    setArea: state.setArea,
                    onSelectLocationEmptyTap: state.onSelectLocationEmptyTap,
                    onSelectLocationTap: state.onSelectLocationTap,
                    setAddress: state.setAddress,
                    changeSwapTime: state.changeSwapTime,
                    handleAreaState: state.handleAreaState,
                    areaError: state.areaError,
                    handleLocationState: state.handleLocationState,
                    addressError: state.addressError,
                  ),
                  BlocBuilder<CarConditionCubit, CarConditionsModel>(
                    builder: (context, ccState) {
                      return Column(
                        children: [
                          DateOptionsCard(
                            datesAreFlexible: ccState.datesAreFlexible,
                            onFlexibleDateChanged: state.onFlexibleDateChanged,
                          ),
                          InsuranceDetailCard(
                            carHasInsurance: ccState.carHasInsurance,
                            updateInsuranceState: state.updateInsuranceState,
                          ),
                          ReturnConditionsCardWidget(
                            carWashed: ccState.carWashed,
                            fillTheTank: ccState.fillTheTank,
                            updateCarWashStatus: state.updateCarWashStatus,
                            updateFillTankStatus: state.updateFillTankStatus,
                          )
                        ],
                      );
                    },
                  )
                  //_rulesCard(locale, context)
                ],
              ),
            ),
          ],
        )),
        // ! ACTION BUTTONS
        BlocListener<SendSwapDetailsBloc, SendSwapDetailsState>(
          listener: state.sendSwapDetailStateHanlder,
          child: StepperButton(
            title: AppLocalizations.of(context)!.next,
            onTapNext: state.onNextTap,
          ),
        ),
      ],
    );
  }
}
