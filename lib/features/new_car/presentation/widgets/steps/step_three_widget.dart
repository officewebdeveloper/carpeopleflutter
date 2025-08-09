import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../core/enums/new_car_mode.dart';
import '../../../../../core/util/app_util.dart';
import '../../../../../core/util/get_storage_controller.dart';
import '../../../../home/domain/entities/car_ad.dart';
import '../../bloc/new_add_blocs/send_availability_dates_bloc.dart';
import '../../cubit/available_dates_cubit.dart';
import '../../cubit/date_select_radio_cubit.dart';
import '../../cubit/new_car_step_cubit.dart';
import '../../cubit/third_step_cubit.dart';
import '../custom_date_range_picker_bottom_sheet.dart';
import '../edit_date_bottom_sheet.dart';
import 'step_three_widget.ui.dart';

bool isInitialLoadThirdStep = true;

class StepThreeWidget extends StatefulWidget {
  final int step;
  final NewCarMode? newCarMode;
  final CarAd carAdModel;
  final ISentrySpan transaction;

  const StepThreeWidget({
    Key? key,
    required this.step,
    required this.newCarMode,
    required this.carAdModel,
    required this.transaction,
  }) : super(key: key);

  @override
  State<StepThreeWidget> createState() => StepThreeWidgetController();
}

class StepThreeWidgetController extends State<StepThreeWidget> {
  final List<Map<String, DateTime?>> dates = [];
  ScrollController? scrollController;

  late GetStorageController controller;

  late SendAvailabilityDatesBloc sendAvailabilityDatesBloc;

  bool showDateSelect = false;

  ThirdStepCubit? tsCubit;

  late ISentrySpan step3Transaction;
  DateRangePickerController dateRangeController = DateRangePickerController();

  @override
  void initState() {
    super.initState();
    scrollController = ScrollController();
    step3Transaction = widget.transaction.startChild("step3");
  }

  @override
  void dispose() {
    scrollController!.dispose();
    dateRangeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _initData(context);

    return StepThreeWidgetView(this);
  }

  void onNextTap() {
    try {
      if (tsCubit!.state == DateSelectType.otherDates && dates.isEmpty) {
        if (dateRangeController.selectedRange != null) {
          context.read<AvailableDatesCubit>().pickFromAndTo(
                dateRangeController.selectedRange!.startDate,
                dateRangeController.selectedRange!.endDate,
              );
        } else {
          AppUtil.showToast(
            AppLocalizations.of(context)!.youHaveToAddAtLeastOneDate,
          );
        }
      } else {
        if (tsCubit!.state == DateSelectType.otherDates) {
          List<Map<String, String>> availableDatesList = dates
              .map((dateTime) => {
                    "from": getDateFromDateTime(dateTime['from']!),
                    "to": getDateFromDateTime(dateTime['to']!),
                  })
              .toList();
          Map<String, dynamic> availabilityDatesObj = {
            "availabilityDate": 3,
            "fromToDateReqList": availableDatesList,
          };
          sendAvailabilityDatesBloc.add(PostSendAvailabilityDatesEvent(
            controller.getAdTrackId,
            availabilityDatesObj,
          ));
        } else if (tsCubit!.state == DateSelectType.allDays) {
          Map<String, dynamic> availabilityDatesObj = {
            "availabilityDate": 1,
            "fromToDateReqList": [],
          };
          sendAvailabilityDatesBloc.add(PostSendAvailabilityDatesEvent(
            controller.getAdTrackId,
            availabilityDatesObj,
          ));
        } else {
          Map<String, dynamic> availabilityDatesObj = {
            "availabilityDate": 2,
            "fromToDateReqList": [],
          };
          sendAvailabilityDatesBloc.add(PostSendAvailabilityDatesEvent(
            controller.getAdTrackId,
            availabilityDatesObj,
          ));
        }
      }
    } catch (e, s) {
      step3Transaction.throwable = e;
      step3Transaction.status = const SpanStatus.internalError();
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void _initData(BuildContext context) {
    BlocProvider.of<AvailableDatesCubit>(
      context,
      listen: false,
    ).getLastDates();
    sendAvailabilityDatesBloc = BlocProvider.of<SendAvailabilityDatesBloc>(
      context,
      listen: false,
    );
    tsCubit = BlocProvider.of<ThirdStepCubit>(
      context,
      listen: false,
    );
    controller = Get.put(GetStorageController());

    if (isInitialLoadThirdStep) {
      if (widget.newCarMode == NewCarMode.completeAd ||
          widget.newCarMode == NewCarMode.editAd) {
        //if (_dateSelectType == null) {
        if (widget.carAdModel.availabilityDate != null) {
          if (widget.carAdModel.availabilityDate == 1) {
            tsCubit!.setDateSelect(DateSelectType.allDays);
          } else if (widget.carAdModel.availabilityDate == 2) {
            tsCubit!.setDateSelect(DateSelectType.allWeekends);
          } else {
            tsCubit!.setDateSelect(DateSelectType.otherDates);
          }
        } else {
          tsCubit!.setDateSelect(DateSelectType.allDays);
        }

        if (widget.carAdModel.fromToDates!.isNotEmpty) {
          BlocProvider.of<AvailableDatesCubit>(
            context,
            listen: false,
          ).clearDatesList();
          BlocProvider.of<AvailableDatesCubit>(
            context,
            listen: false,
          ).setAllDates(widget.carAdModel.fromToDates!
              .map((e) => {"from": e.from, "to": e.to})
              .toList());
        } else {
          BlocProvider.of<AvailableDatesCubit>(
            context,
            listen: false,
          ).clearDatesList();
        }
      } else {
        tsCubit!.setDateSelect(DateSelectType.allDays);
        BlocProvider.of<AvailableDatesCubit>(
          context,
          listen: false,
        ).clearDatesList();
      }

      isInitialLoadThirdStep = false;
    } else {
      final AvailableDatesState availableDatesState =
          BlocProvider.of<AvailableDatesCubit>(
        context,
        listen: false,
      ).state;
      if (availableDatesState is AvailableDatesLoaded) {
        dates.clear();
        dates.addAll(availableDatesState.dates);
      }
    }
  }

  String getDateFromDateTime(DateTime dateTime) {
    final month = dateTime.month < 10 ? '0${dateTime.month}' : dateTime.month;
    final day = dateTime.day < 10 ? '0${dateTime.day}' : dateTime.day;
    return '${dateTime.year}-$month-$day';
  }

  int? newDateType;
  DateTime? minValue;
  int? itemIndex;
  DateTime? maxValue;
  DateTime? lastFrom;
  DateTime? lastTo;

  closeDateSelectTap() {
    setState(() {
      showDateSelect = false;
    });
  }

  void onAddDateTap() {
    showMaterialModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => CustomDateRangePickerBottomSheet(
        newDateType: 0,
        minValue: dates.isNotEmpty
            ? dates[dates.length - 1]['to']!.add(const Duration(days: 1))
            : null,
      ),
    );
  }

  void onDateEditTap(int index) {
    showMaterialModalBottomSheet(
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) => EditDateBottomSheet(
        index: index,
        onEditTap: () {
          Navigator.of(context).pop();

          showMaterialModalBottomSheet(
            context: context,
            backgroundColor: Colors.transparent,
            builder: (context) => CustomDateRangePickerBottomSheet(
              newDateType: 1,
              index: index,
              lastFrom: dates[index]['from'],
              lastTo: dates[index]['to'],
              minValue: index == 0
                  ? DateTime.now()
                  : dates[index - 1]['to']!.add(const Duration(days: 1)),
              maxValue: index == (dates.length - 1)
                  ? null
                  : dates[index + 1]['from']!.subtract(const Duration(days: 1)),
            ),
          );
        },
        onDeleteTap: () {
          context.read<AvailableDatesCubit>().deleteDate(index);

          Navigator.of(context).pop();
        },
      ),
    );
  }

  void onEmptyDateWidgetTap() {
    showMaterialModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => CustomDateRangePickerBottomSheet(
        newDateType: 0,
        minValue: dates.isNotEmpty
            ? dates[dates.length - 1]['to']!.add(const Duration(days: 1))
            : null,
      ),
    );
  }

  void onAllDaysTap() {
    if (tsCubit!.state != DateSelectType.allDays) {
      tsCubit!.setDateSelect(DateSelectType.allDays);
    }
  }

  void onAllWeekendsTap() {
    if (tsCubit!.state != DateSelectType.allWeekends) {
      tsCubit!.setDateSelect(DateSelectType.allWeekends);
    }
  }

  void onOtherDatesTap() {
    if (tsCubit!.state != DateSelectType.otherDates) {
      tsCubit!.setDateSelect(DateSelectType.otherDates);
      if (dates.isEmpty) {
        newDateType = 0;
        itemIndex = null;
        minValue = dates.isNotEmpty
            ? dates[dates.length - 1]['to']!.add(const Duration(days: 1))
            : null;
        maxValue = null;
        lastFrom = null;
        lastTo = null;
        showDateSelect = true;
      }
    }
  }

  void sendAvailabilityDateHandler(
    BuildContext context,
    SendAvailabilityDatesState state,
  ) {
    if (state is SendAvailabilityDatesLoading) {
      AppUtil.showLoading(context);
    }

    if (state is SendAvailabilityDatesError) {
      Navigator.of(context).pop();
      final errorMsg = AppUtil.mapFailureToMessage(context, state.failure);
      step3Transaction.status = SpanStatus.fromString(errorMsg);
      AppUtil.showToast(errorMsg);
    }

    if (state is SendAvailabilityDatesLoaded) {
      Navigator.of(context).pop();
      step3Transaction.status = const SpanStatus.ok();
      step3Transaction.finish();
      controller.updateLastCompleteStep(state.stepCheck.lastCompleteStep);
      context.read<NewCarStepCubit>().stepForward();
    }
  }
}
