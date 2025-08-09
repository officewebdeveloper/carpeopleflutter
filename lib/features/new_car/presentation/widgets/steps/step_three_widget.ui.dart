import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/widgets/widget_view.dart';
import '../../bloc/new_add_blocs/send_availability_dates_bloc.dart';
import '../../cubit/date_select_radio_cubit.dart';
import '../../cubit/third_step_cubit.dart';
import '../date_type_card.dart';
import '../select_dates_card.dart';
import '../step_header_widget.dart';
import '../stepper_button.dart';
import 'step_three_widget.dart';

class StepThreeWidgetView
    extends WidgetView<StepThreeWidget, StepThreeWidgetController> {
  const StepThreeWidgetView(StepThreeWidgetController state, {Key? key})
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
            controller: state.scrollController,
            children: [
              SizedBox(
                width: double.infinity,
                child: BlocBuilder<ThirdStepCubit, DateSelectType>(
                  builder: (context, tsState) {
                    return Column(
                      children: <Widget>[
                        DateTypeCard(
                          dateSelectType: tsState,
                          onAllDaysTap: state.onAllDaysTap,
                          onAllWeekendsTap: state.onAllWeekendsTap,
                          onOtherDatesTap: state.onOtherDatesTap,
                        ),
                        // ! SELECT DATES CARD
                        SelectDatesCard(
                          dateSelectType: tsState,
                          showDateSelect: state.showDateSelect,
                          dates: state.dates,
                          newDateType: state.newDateType,
                          minValue: state.minValue,
                          itemIndex: state.itemIndex,
                          maxValue: state.maxValue,
                          lastFrom: state.lastFrom,
                          lastTo: state.lastTo,
                          onDateEditTap: state.onDateEditTap,
                          onAddDateTap: state.onAddDateTap,
                          onEmptyDateWidgetTap: state.onEmptyDateWidgetTap,
                          closeDateSelectTap: state.closeDateSelectTap,
                          dateRangeController: state.dateRangeController,
                        )
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        // ! ACTION BUTTONS
        BlocListener<SendAvailabilityDatesBloc, SendAvailabilityDatesState>(
          listener: state.sendAvailabilityDateHandler,
          child: StepperButton(
            title: AppLocalizations.of(context)!.next,
            onTapNext: state.onNextTap,
          ),
        ),
      ],
    );
  }
}
