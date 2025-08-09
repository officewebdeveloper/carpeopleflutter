import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../../../core/enums/location_picker_type.dart';
import '../../../../../core/enums/new_car_mode.dart';
import '../../../../../core/util/app_util.dart';
import '../../../../../core/util/get_storage_controller.dart';
import '../../../../../core/widgets/custom_loading_widget.dart';
import '../../../../home/data/models/car_ad_model.dart';
import '../../../../map/presentation/pages/pick_location_page.dart';
import '../../../../profile/presentation/bloc/get_user_info_bloc.dart';
import '../../../../profile/presentation/cubit/update_driver_license_cubit.dart';
import '../../../domain/entities/area.dart';
import '../../bloc/new_add_blocs/send_swap_details_bloc.dart';
import '../../cubit/area_cubit.dart';
import '../../cubit/car_condition_cubit.dart';
import '../../cubit/new_car_step_cubit.dart';
import '../../cubit/pickup_location_cubit.dart';
import '../../cubit/time_picker_cubit.dart';
import 'step_four_widget.ui.dart';

bool isInitialLoadFourthStep = true;

class StepFourWidget extends StatefulWidget {
  final int step;
  final NewCarMode? newCarMode;
  final CarAdModel carAdModel;
  final ISentrySpan transaction;

  const StepFourWidget({
    Key? key,
    required this.step,
    required this.newCarMode,
    required this.carAdModel,
    required this.transaction,
  }) : super(key: key);

  @override
  State<StepFourWidget> createState() => StepFourWidgetController();
}

class StepFourWidgetController extends State<StepFourWidget> {
  Area? selectedArea;
  String? selectedAddress;

  late SendSwapDetailsBloc sendSwapDetailsBloc;

  late GetStorageController controller;

  double? selectedLatitude;

  double? selectedLongitude;

  AppLocalizations? locale;

  late ISentrySpan step4Transaction;

  CarConditionCubit? ccCubit;

  bool addressError = false;
  bool areaError = false;

  @override
  void initState() {
    super.initState();
    _getLocationPermission();
    step4Transaction = widget.transaction.startChild("step4");
  }

  @override
  Widget build(BuildContext context) {
    _initData(context);

    return StepFourWidgetView(this);
  }

  Future<void> _getLocationPermission() async {
    try {
      LocationPermission permission;

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          debugPrint("Location permissions are denied");
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        debugPrint("Location permissions are denied forever");
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void onNextTap() {
    try {
      if (selectedArea == null || selectedAddress!.isEmpty) {
        if (selectedArea == null) {
          areaError = true;
        }

        if (selectedAddress!.isEmpty) {
          addressError = true;
        }
        setState(() {});
      } else {
        if (!ccCubit!.state.carHasInsurance) {
          AppUtil.showToast(locale!.yourCarShouldHaveInsurance);
          return;
        }

        setState(() {
          areaError = false;
          addressError = false;
        });

        Map<String, dynamic> swapDetailObj = {
          "address": selectedAddress,
          "areaId": selectedArea!.id,
          "carWashed": ccCubit!.state.carWashed,
          "fillThank": ccCubit!.state.fillTheTank,
          "flexibleDate": ccCubit!.state.datesAreFlexible,
          "fromToTime": context.read<TimePickerCubit>().state,
          "insurance": ccCubit!.state.carHasInsurance,
          "latitude": selectedLatitude,
          "longitude": selectedLongitude,
        };
        sendSwapDetailsBloc.add(
          PostSendSwapDetailsEvent(
            controller.getAdTrackId,
            swapDetailObj,
          ),
        );
      }
    } catch (e, s) {
      step4Transaction.throwable = e;
      step4Transaction.status = const SpanStatus.internalError();
      AppUtil.captureException(e, stackTrace: s);
    }
    // BlocProvider.of<NewCarStepCubit>(context).stepForward();
  }

  void _initData(BuildContext context) {
    locale = AppLocalizations.of(context);
    sendSwapDetailsBloc = BlocProvider.of<SendSwapDetailsBloc>(
      context,
      listen: false,
    );
    ccCubit = BlocProvider.of<CarConditionCubit>(
      context,
      listen: false,
    );
    if (isInitialLoadFourthStep) {
      if (widget.newCarMode == NewCarMode.completeAd ||
          widget.newCarMode == NewCarMode.editAd) {
        if (widget.carAdModel.area != null) {
          BlocProvider.of<AreaCubit>(
            context,
            listen: false,
          ).setSelectedItem(widget.carAdModel.area);
        } else {
          BlocProvider.of<AreaCubit>(
            context,
            listen: false,
          ).setSelectedItem(null);
        }

        if (widget.carAdModel.address != null &&
            widget.carAdModel.latitude != null &&
            widget.carAdModel.longitude != null) {
          BlocProvider.of<PickupLocationCubit>(
            context,
            listen: false,
          ).setLocation(
            context,
            widget.carAdModel.address!,
            widget.carAdModel.latitude as double?,
            widget.carAdModel.longitude as double?,
          );
        } else {
          BlocProvider.of<PickupLocationCubit>(
            context,
            listen: false,
          ).setLocation(
            context,
            '',
            0.0,
            0.0,
          );
        }

        if (widget.carAdModel.fromToTime != null) {
          BlocProvider.of<TimePickerCubit>(
            context,
            listen: false,
          ).setSelectedItem(widget.carAdModel.fromToTime as int);
        } else {
          BlocProvider.of<TimePickerCubit>(
            context,
            listen: false,
          ).setSelectedItem(0);
        }

        if (widget.carAdModel.fillThank != null) {
          ccCubit!.setfillTheTank(widget.carAdModel.fillThank!);
        }

        if (widget.carAdModel.carWashed != null) {
          ccCubit!.setcarWashed(widget.carAdModel.carWashed!);
        }
        if (widget.carAdModel.flexibleDate != null) {
          ccCubit!.setFlexibleDates(widget.carAdModel.flexibleDate!);
        }
        if (widget.carAdModel.insurance != null) {
          ccCubit!.setInsurance(widget.carAdModel.insurance!);
        }
      } else {
        BlocProvider.of<AreaCubit>(
          context,
          listen: false,
        ).setSelectedItem(null);
        BlocProvider.of<PickupLocationCubit>(
          context,
          listen: false,
        ).setLocation(
          context,
          '',
          0.0,
          0.0,
        );
        BlocProvider.of<TimePickerCubit>(
          context,
          listen: false,
        ).setSelectedItem(0);
        ccCubit!.resetData();
      }
      isInitialLoadFourthStep = false;
    }
    controller = Get.put(GetStorageController());
  }

  void updateFillTankStatus() {
    ccCubit!.setfillTheTank(!ccCubit!.state.fillTheTank);
  }

  void updateCarWashStatus() {
    ccCubit!.setcarWashed(!ccCubit!.state.carWashed);
  }

  void updateInsuranceState() {
    ccCubit!.setInsurance(!ccCubit!.state.carHasInsurance);
  }

  void onFlexibleDateChanged() {
    ccCubit!.setFlexibleDates(!ccCubit!.state.datesAreFlexible);
  }

  Future<bool> isConnectedToInternet() async {
    final List<ConnectivityResult> connectivityResult =
        await (Connectivity().checkConnectivity());

    return !connectivityResult.contains(ConnectivityResult.none);
  }

  void changeSwapTime(int swapTime, int currentSwapTime) {
    if (swapTime != currentSwapTime) {
      context.read<TimePickerCubit>().setSelectedItem(swapTime);
    }
  }

  void onSelectLocationTap() {
    Navigator.of(context).pushNamed(
      PickLocationPage.routeName,
      arguments: {
        "locType": LocationPickerType.setNewAdLocation,
        "userId": "",
        "swapId": "",
      },
    );
  }

  void onSelectLocationEmptyTap() {
    isConnectedToInternet().then((value) {
      if (value) {
        Navigator.of(context).pushNamed(
          PickLocationPage.routeName,
          arguments: {
            "locType": LocationPickerType.setNewAdLocation,
            "userId": "",
            "swapId": "",
          },
        );
      } else {
        AppUtil.showToast(
          locale!.noInternetConnectionError,
        );
      }
    });
  }

  onAreaSelected(Area? area) {
    context.read<AreaCubit>().setSelectedItem(area);
    selectedArea = area;
  }

  void setArea(Area? area) {
    selectedArea = area;
  }

  void setAddress(
    address,
    latitude,
    longitude,
  ) {
    selectedAddress = address;
    selectedLatitude = latitude;
    selectedLongitude = longitude;
  }

  void sendSwapDetailStateHanlder(
      BuildContext context, SendSwapDetailsState state) {
    if (state is SendSwapDetailsLoading) {
      showDialog(
        barrierDismissible: false,
        barrierColor: Colors.black.withOpacity(0.2),
        context: context,
        builder: (context) => const CustomLoadingWidget(),
      );
    }

    if (state is SendSwapDetailsError) {
      Navigator.of(context).pop();
      final errorMsg = AppUtil.mapFailureToMessage(context, state.failure);
      step4Transaction.status = SpanStatus.fromString(errorMsg);
      AppUtil.showToast(errorMsg);
    }

    if (state is SendSwapDetailsLoaded) {
      Navigator.of(context).pop();
      context.read<PickupLocationCubit>().setLocation(
            context,
            '',
            0.0,
            0.0,
          );
      controller.updateLastCompleteStep(
        state.stepCheck.lastCompleteStep,
      );
      step4Transaction.status = const SpanStatus.ok();
      step4Transaction.finish();
      context.read<UpdateDriverLicenseCubit>().deletePicture();
      context.read<GetUserInfoBloc>().add(GetUserInfoLoadingEvent());
      context.read<NewCarStepCubit>().stepForward();
    }
  }

  handleAreaState(BuildContext context, Area? state) {
    if (state != null && areaError) {
      setState(() {
        areaError = false;
      });
    }
  }

  handleLocationState(BuildContext context, List<dynamic> state) {
    if (state[0] != '' && addressError) {
      setState(() {
        addressError = false;
      });
    }
  }
}
