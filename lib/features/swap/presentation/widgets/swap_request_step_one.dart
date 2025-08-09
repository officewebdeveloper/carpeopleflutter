import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../my_ads/presentation/bloc/my_ads_list_bloc.dart';
import '../../../new_car/presentation/cubit/date_select_radio_cubit.dart';
import '../../data/models/swap_request_step_model.dart';
import '../../domain/entities/swap_dates.dart';
import '../bloc/send_swap_request_bloc.dart';
import '../bloc/swap_dates_bloc.dart';
import '../cubit/swap_req_date_cubit.dart';
import '../cubit/swap_req_step_cubit.dart';
import 'swap_request_date_picker_bottom_sheet.dart';
import 'swap_request_step_one.ui.dart';

CarAd? selectedCarAd;

// ignore: must_be_immutable
class SwapRequestStepOne extends StatefulWidget {
  final List<Map<String, DateTime?>>? dates;
  final DateSelectType? dateSelectType;
  final SwapReqStepModel swapReqStepModel;

  const SwapRequestStepOne({
    Key? key,
    required this.dateSelectType,
    required this.swapReqStepModel,
    this.dates,
  }) : super(key: key);

  @override
  State<SwapRequestStepOne> createState() => SwapRequestStepOneController();
}

class SwapRequestStepOneController extends State<SwapRequestStepOne> {
  AppLocalizations? locale;

  String? swapCar;

  String swapDate = '';

  List<Map<String, DateTime?>>? newDates;

  SwapDates? selectedSwapDates;

  FromTo? fromToDate;
  bool dateError = false;

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context);

    return SwapRequestStepOneView(this);
  }

  void _initComponent() {
    fromToDate = null;
    if (widget.dateSelectType == DateSelectType.otherDates) {
      newDates = widget.dates!
          .where(
            (fromToDate) => fromToDate['to']!.isAfter(
              DateTime.now().add(
                const Duration(days: 1),
              ),
            ),
          )
          .toList();
    }
    Future.delayed(Duration.zero, () {
      swapCar = AppLocalizations.of(context)!.chooseYourCar;
      BlocProvider.of<SwapReqDateCubit>(context, listen: false).refresh();
      final MyAdsListState ssState = BlocProvider.of<MyAdsListBloc>(
        context,
        listen: false,
      ).state;
      if (ssState is MyAdsListLoaded) {
        for (var carAd in ssState.myAdsList) {
          if (carAd.status == 1) {
            if (carAd.id == controller.getDefaultCarId) {
              setState(() {
                swapCar =
                    "${carAd.car!.brandName}@${carAd.car!.model}@${carAd.id}";
              });
              selectedCarAd = carAd;
              AppUtil.showLoading(context);
              context.read<SwapDatesBloc>().add(
                    GetSwapDatesEvent(
                      carAd.id,
                      widget.swapReqStepModel.receiverAd!.id,
                    ),
                  );
              break;
            }
          }
        }
      }
    });
  }

  String _getDateFromDateTime(DateTime dateTime) {
    final month = dateTime.month < 10 ? '0${dateTime.month}' : dateTime.month;
    final day = dateTime.day < 10 ? '0${dateTime.day}' : dateTime.day;
    return '${dateTime.year}-$month-$day';
  }

  void updateSwapDate(String value) {
    swapDate = value;
  }

  void onSelectSwapDate() {
    if (swapCar != null && selectedSwapDates != null) {
      try {
        showMaterialModalBottomSheet(
          backgroundColor: Colors.transparent,
          context: context,
          builder: (context) => SwapRequestDatePickerBottomSheet(
            dateSelectType: widget.dateSelectType,
            title: locale!.selectDesiredDate,
            dates: widget.dates,
            isFlexible: widget.swapReqStepModel.receiverAd!.flexibleDate,
            swapDates: selectedSwapDates,
            lastSelectedDate: null,
          ),
        );
      } catch (e) {
        AppUtil.showToast("Failed to load");
      }
    } else {
      AppUtil.showToast(
        locale!.pleaseSelectACarFirst,
      );
    }
  }

  void onUpdateSwapDate() {
    showMaterialModalBottomSheet(
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) => SwapRequestDatePickerBottomSheet(
        dateSelectType: widget.dateSelectType,
        title: locale!.selectDesiredDate,
        dates: widget.dates,
        isFlexible: widget.swapReqStepModel.receiverAd!.flexibleDate,
        swapDates: selectedSwapDates,
        lastSelectedDate: fromToDate,
      ),
    );
  }

  onSelectedCarChanged(String value, List<CarAd> myCarAds) {
    try {
      if (value != locale!.chooseYourCar) {
        var carText = value.split('@');
        selectedCarAd = myCarAds.singleWhere(
          (carAd) => carAd.id == carText[2],
        );
        AppUtil.showLoading(context);
        context.read<SwapDatesBloc>().add(
              GetSwapDatesEvent(
                selectedCarAd!.id,
                widget.swapReqStepModel.receiverAd!.id,
              ),
            );
      }
      setState(() {
        swapCar = value;
      });
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void swapDatesStateHandler(BuildContext context, SwapDatesState swapDates) {
    if (swapDates is SwapDatesError) {
      selectedSwapDates = null;
      AppUtil.popLoading(context);
      AppUtil.showFailureToast(context, swapDates.failure);
    }

    if (swapDates is SwapDatesLoaded) {
      selectedSwapDates = swapDates.swapDates;
      AppUtil.popLoading(context);
    }
  }

  void sendSwapRequestStateHandler(
    BuildContext context,
    SendSwapRequestState state,
  ) {
    if (state is CalcSwapRequestError) {
      AppUtil.popLoading(context);
      AppUtil.showFailureToast(context, state.failure);
      // print(state.errorMessage);
    }

    if (state is CalcSwapRequestLoaded) {
      AppUtil.popLoading(context);
      context.read<SwapRequestStepCubit>().changeStep(
            SwapReqStepModel(
              step: 2,
              senderAd: widget.swapReqStepModel.senderAd ?? selectedCarAd,
              receiverAd: widget.swapReqStepModel.receiverAd,
              fromToDate: fromToDate,
              calcSwap: state.calcSwap,
            ),
          );
    }
  }

  void onNextTap() {
    try {
      if (swapDate.isNotEmpty) {
        setState(() {
          dateError = false;
        });
        if (swapCar != locale!.chooseYourCar && fromToDate != null) {
          AppUtil.showLoading(context);
          context.read<SendSwapRequestBloc>().add(
                PostCalcSwapRequestEvent(
                  selectedCarAd!.id,
                  widget.swapReqStepModel.receiverAd!.id,
                  _getDateFromDateTime(fromToDate!.from!),
                  _getDateFromDateTime(fromToDate!.to!),
                ),
              );
        } else {
          AppUtil.showToast(
            locale!.pleaseFillAllRequestedItems,
          );
        }
      } else {
        setState(() {
          dateError = true;
        });
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  updateFromTo(FromTo fromTo) {
    fromToDate = fromTo;
  }

  void handleDateState(BuildContext context, SwapReqDateState state) {
    if (state is SwapReqDatesLoaded) {
      setState(() {
        dateError = false;
      });
    }
  }
}
