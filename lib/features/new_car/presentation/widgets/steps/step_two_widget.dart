import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../../../core/enums/new_car_mode.dart';
import '../../../../../core/enums/select_car_model_type.dart';
import '../../../../../core/util/app_util.dart';
import '../../../../../core/util/car_detail_util.dart';
import '../../../../../core/util/currency_format.dart';
import '../../../../../core/util/get_storage_controller.dart';
import '../../../../home/domain/entities/car_ad.dart';
import '../../../data/models/car_detail_error.dart';
import '../../../domain/entities/car_brand.dart';
import '../../../domain/entities/car_model.dart';
import '../../bloc/new_add_blocs/send_car_details_bloc.dart';
import '../../cubit/car_details/car_detail_color_cubit.dart';
import '../../cubit/car_details/car_detail_cylinders_cubit.dart';
import '../../cubit/car_details/car_detail_fuel_cubit.dart';
import '../../cubit/car_details/car_detail_interior_color_cubit.dart';
import '../../cubit/car_details/car_detail_kilometer_cubit.dart';
import '../../cubit/car_details/car_detail_seats_cubit.dart';
import '../../cubit/car_details/car_detail_type_cubit.dart';
import '../../cubit/car_details/car_detail_year_cubit.dart';
import '../../cubit/new_car_step_cubit.dart';
import '../../cubit/selected_car_brand_cubit.dart';
import '../../cubit/selected_car_model_cubit.dart';
import '../../pages/select_brand_page.dart';
import 'step_two_widget.ui.dart';

bool isInitialLoadSecondStep = true;

class StepTwoWidget extends StatefulWidget {
  final int step;
  final NewCarMode? newCarMode;
  final CarAd carAdModel;
  final ISentrySpan transaction;

  const StepTwoWidget({
    Key? key,
    required this.step,
    required this.newCarMode,
    required this.carAdModel,
    required this.transaction,
  }) : super(key: key);

  @override
  StepTwoWidgetController createState() => StepTwoWidgetController();
}

class StepTwoWidgetController extends State<StepTwoWidget> {
  List<String> carYearList = [];
  String? carType;
  String? carBrandStr;
  String? carModel;
  String? carColor;
  String? carInteriorColor;
  String? carFuelStr;
  String? carCyllinders;
  String? carSeatsStr;
  String? carYearStr;
  String? carKilometerStr;

  List<String>? carTypes;
  List<String>? cylinders;
  List<String>? carColors;
  List<String>? carSeats;
  List<String>? carKilometerList;
  List<String>? carFuel;

  CarDetailError carDetailError = CarDetailError();
  final GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();

  late SendCarDetailsBloc sendCarDetailsBloc;
  late GetStorageController controller;
  AppLocalizations? locale;

  late ISentrySpan step2Transaction;

  @override
  void initState() {
    super.initState();
    step2Transaction = widget.transaction.startChild("step2");
  }

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context);
    controller = Get.put(GetStorageController());
    sendCarDetailsBloc = BlocProvider.of<SendCarDetailsBloc>(
      context,
      listen: false,
    );

    _initData(context, locale);

    _initComponent(locale!);
    return StepTwoWidgetView(this);
  }

  void updateCarSeats(String csState) {
    carSeatsStr = csState == carSeats![0] ? null : csState;
  }

  void updateCarCylinders(String ccsState) {
    carCyllinders = ccsState == cylinders![0] ? null : ccsState;
  }

  void updateCarFuel(String cfState) {
    carFuelStr = cfState == carFuel![0] ? null : cfState;
  }

  void updateCarKilometer(String state) {
    if (state == carKilometerList![0]) {
      carKilometerStr = null;
    } else {
      if (state == '300,000+') {
        carKilometerStr = '300,001';
      } else {
        carKilometerStr = state;
      }
    }
  }

  void updateCarYear(String state) {
    carYearStr = state == carYearList[0] ? null : state;
  }

  void updateCarColor(String state) {
    carColor = state == carColors![0] ? null : state;
  }

  void onCarBrandTap() {
    Navigator.of(context).pushNamed(
      SelectBrandPage.routeName,
      arguments: SelectCarModelType.selectBrand,
    );
  }

  void updateCarBrand(CarBrand carBrandResult) {
    if (carBrandResult.name == null ||
        (carBrandResult.name != null && carBrandResult.name!.isEmpty)) {
      carBrandStr == null;
    } else {
      carBrandStr = carBrandResult.name;
    }
  }

  void onCarModelTap() {
    final brand = context.read<SelectedCarBrandCubit>().carBrand;
    if (brand.name == '' || brand.id == null || brand.id == '1') {
      AppUtil.showToast(
        locale!.selectCarBrandFirst,
      );
    } else {
      Navigator.of(context).pushNamed(
        SelectBrandPage.routeName,
        arguments: SelectCarModelType.selectModel,
      );
    }
  }

  void updateCarModel(CarModel carModelItem) {
    if (carModelItem.model == null ||
        carModelItem.model == "" ||
        carModelItem.model == locale!.modelDetail) {
      carModel = null;
    } else {
      carModel = carModelItem.id;
    }
  }

  void updateCarType(String state) {
    if (state == carTypes![0]) {
      carType = null;
    } else {
      carType = state;
    }
  }

  void updateCarInteriorColor(String state) {
    if (state == carColors![0]) {
      carInteriorColor = null;
    } else {
      carInteriorColor = state;
    }
  }

  void _initComponent(AppLocalizations locale) {
    if (carYearList.isNotEmpty) {
      carYearList.clear();
    }

    int nowYear = DateTime.now().year;

    int number = nowYear - 1980;
    int startYear = nowYear + 1;

    carYearList.add(locale.select);

    for (var i = 0; i <= number + 1; i++) {
      carYearList.add(startYear.toString());
      startYear = startYear - 1;
    }

    carTypes = [
      locale.select,
      locale.suvCrossover,
      locale.sedan,
      locale.pickupTruck,
      locale.convertible,
      locale.coupe,
      locale.hatchBack,
      locale.van,
      locale.truck,
      locale.bus,
      locale.other,
    ];

    cylinders = [
      locale.select,
      '4',
      '6',
      '8',
      '12',
      locale.hybrid,
      locale.noneElectric,
    ];

    carColors = [
      locale.select,
      locale.beige,
      locale.black,
      locale.bLue,
      locale.brown,
      locale.burgundy,
      locale.gold,
      locale.green,
      locale.greySilver,
      locale.orange,
      locale.pink,
      locale.purple,
      locale.red,
      locale.tan,
      locale.teal,
      locale.white,
      locale.yellow,
      locale.otherColor,
    ];

    carSeats = [
      locale.select,
      '1',
      '2',
      '3',
      '4',
      '5',
      '6',
      '7',
      '8',
      '+9',
    ];

    carKilometerList = [
      locale.select,
      '5,000',
      '10,000',
      '15,000',
      '20,000',
      '25,000',
      '30,000',
      '35,000',
      '40,000',
      '45,000',
      '50,000',
      '55,000',
      '60,000',
      '65,000',
      '70,000',
      '75,000',
      '80,000',
      '85,000',
      '90,000',
      '95,000',
      '100,000',
      '105,000',
      '110,000',
      '115,000',
      '120,000',
      '125,000',
      '130,000',
      '135,000',
      '140,000',
      '145,000',
      '150,000',
      '155,000',
      '160,000',
      '165,000',
      '170,000',
      '175,000',
      '180,000',
      '185,000',
      '190,000',
      '195,000',
      '200,000',
      '205,000',
      '210,000',
      '215,000',
      '220,000',
      '225,000',
      '230,000',
      '235,000',
      '240,000',
      '245,000',
      '250,000',
      '255,000',
      '260,000',
      '265,000',
      '270,000',
      '275,000',
      '280,000',
      '285,000',
      '290,000',
      '295,000',
      '300,000',
      '+300,000',
    ];

    carFuel = [
      locale.select,
      locale.gasoline,
      locale.hybrid,
      locale.diesel,
      locale.electric,
    ];
  }

  void _initData(BuildContext context, AppLocalizations? locale) {
    if (isInitialLoadSecondStep) {
      if (widget.newCarMode == NewCarMode.completeAd ||
          widget.newCarMode == NewCarMode.editAd) {
        if (widget.carAdModel.car!.type != null) {
          BlocProvider.of<CarDetailTypeCubit>(
            context,
            listen: false,
          ).setSelectedItem(CarDetailUtil.getCarTypeString(
            locale!,
            widget.carAdModel.car!.type!,
          ));
        } else {
          BlocProvider.of<CarDetailTypeCubit>(
            context,
            listen: false,
          ).setSelectedItem(locale!.select);
        }
        if (widget.carAdModel.car!.brandName != null) {
          BlocProvider.of<SelectedCarBrandCubit>(
            context,
            listen: false,
          ).setSelected(CarBrand(
            created: widget.carAdModel.car!.created,
            id: widget.carAdModel.car!.brandId,
            name: widget.carAdModel.car!.brandName,
            updated: widget.carAdModel.car!.updated,
            verified: true,
          ));
        } else {
          BlocProvider.of<SelectedCarBrandCubit>(
            context,
            listen: false,
          ).setSelected(const CarBrand(name: ''));
        }
        if (widget.carAdModel.car!.model != null) {
          BlocProvider.of<SelectedCarModelCubit>(
            context,
            listen: false,
          ).setSelected(CarModel(
            id: '1',
            brandName: widget.carAdModel.car!.brandName,
            model: widget.carAdModel.car!.model,
          ));
        } else {
          BlocProvider.of<SelectedCarModelCubit>(
            context,
            listen: false,
          ).setSelected(const CarModel(model: ''));
        }
        if (widget.carAdModel.car!.cylinders != null) {
          BlocProvider.of<CarDetailCylindersCubit>(
            context,
            listen: false,
          ).setSelectedItem(CarDetailUtil.getCarCylindersString(
            locale,
            widget.carAdModel.car!.cylinders!,
          ));
        } else {
          BlocProvider.of<CarDetailCylindersCubit>(
            context,
            listen: false,
          ).setSelectedItem(locale.select);
        }
        if (widget.carAdModel.seats != null && widget.carAdModel.seats != 0) {
          BlocProvider.of<CarDetailSeatsCubit>(
            context,
            listen: false,
          ).setSelectedItem(
            widget.carAdModel.seats != 9
                ? widget.carAdModel.seats.toString()
                : '+9',
          );
        } else {
          BlocProvider.of<CarDetailSeatsCubit>(
            context,
            listen: false,
          ).setSelectedItem(locale.select);
        }
        if (widget.carAdModel.car!.fuel != null &&
            widget.carAdModel.car?.fuel != 0) {
          BlocProvider.of<CarDetailFuelCubit>(
            context,
            listen: false,
          ).setSelectedItem(CarDetailUtil.getCarFuelString(
              locale, widget.carAdModel.car!.fuel!));
        } else {
          BlocProvider.of<CarDetailFuelCubit>(
            context,
            listen: false,
          ).setSelectedItem(locale.select);
        }
        if (widget.carAdModel.color != null && widget.carAdModel.color != 0) {
          BlocProvider.of<CarDetailColorCubit>(
            context,
            listen: false,
          ).setSelectedItem(CarDetailUtil.getCarColorString(
              locale, widget.carAdModel.color!));
        } else {
          BlocProvider.of<CarDetailColorCubit>(
            context,
            listen: false,
          ).setSelectedItem(locale.select);
        }

        if (widget.carAdModel.interiorColor != null &&
            widget.carAdModel.interiorColor != 0) {
          BlocProvider.of<CarDetailInteriorColorCubit>(
            context,
            listen: false,
          ).setSelectedItem(CarDetailUtil.getCarColorString(
              locale, widget.carAdModel.interiorColor!));
        } else {
          BlocProvider.of<CarDetailInteriorColorCubit>(
            context,
            listen: false,
          ).setSelectedItem(locale.select);
        }

        if (widget.carAdModel.year != null && widget.carAdModel.year != 0) {
          BlocProvider.of<CarDetailYearCubit>(
            context,
            listen: false,
          ).setSelectedItem(widget.carAdModel.year.toString());
        } else {
          BlocProvider.of<CarDetailYearCubit>(
            context,
            listen: false,
          ).setSelectedItem(locale.select);
        }

        if (widget.carAdModel.kilometer != null &&
            widget.carAdModel.kilometer != 0) {
          if (widget.carAdModel.kilometer == 300001) {
            BlocProvider.of<CarDetailKilometerCubit>(
              context,
              listen: false,
            ).setSelectedItem('300,000+');
          } else {
            BlocProvider.of<CarDetailKilometerCubit>(
              context,
              listen: false,
            ).setSelectedItem(formatCurrency(widget.carAdModel.kilometer!));
          }
        } else {
          BlocProvider.of<CarDetailKilometerCubit>(
            context,
            listen: false,
          ).setSelectedItem(locale.select);
        }
      } else {
        BlocProvider.of<CarDetailTypeCubit>(
          context,
          listen: false,
        ).setSelectedItem(locale!.select);
        BlocProvider.of<CarDetailFuelCubit>(
          context,
          listen: false,
        ).setSelectedItem(locale.select);
        BlocProvider.of<CarDetailCylindersCubit>(
          context,
          listen: false,
        ).setSelectedItem(locale.select);
        BlocProvider.of<SelectedCarBrandCubit>(
          context,
          listen: false,
        ).setSelected(const CarBrand(name: ''));
        BlocProvider.of<SelectedCarModelCubit>(
          context,
          listen: false,
        ).setSelected(const CarModel(model: ''));
        BlocProvider.of<CarDetailSeatsCubit>(
          context,
          listen: false,
        ).setSelectedItem(locale.select);
        BlocProvider.of<CarDetailColorCubit>(
          context,
          listen: false,
        ).setSelectedItem(locale.select);
        BlocProvider.of<CarDetailInteriorColorCubit>(
          context,
          listen: false,
        ).setSelectedItem(locale.select);
        BlocProvider.of<CarDetailYearCubit>(
          context,
          listen: false,
        ).setSelectedItem(locale.select);
        BlocProvider.of<CarDetailKilometerCubit>(
          context,
          listen: false,
        ).setSelectedItem(locale.select);
      }

      isInitialLoadSecondStep = false;
    }
  }

  void senderCarDetailHandler(
    BuildContext context,
    SendCarDetailsState state,
  ) {
    if (state is SendCarDetailsLoading) {
      AppUtil.showLoading(context);
    }

    if (state is SendCarDetailsError) {
      Navigator.of(context).pop();
      // print(state.errorMessage);
      final errorMsg = AppUtil.mapFailureToMessage(context, state.failure);
      step2Transaction.status = SpanStatus.fromString(errorMsg);
      AppUtil.showToast(errorMsg);
    }

    if (state is SendCarDetailsLoaded) {
      Navigator.of(context).pop();
      controller.updateLastCompleteStep(state.stepCheck.lastCompleteStep);
      step2Transaction.status = const SpanStatus.ok();
      step2Transaction.finish();
      context.read<NewCarStepCubit>().stepForward();
    }
  }

  bool get areAnyOfFieldsNotSelected =>
      carType == null ||
      carBrandStr == null ||
      carModel == null ||
      carColor == null ||
      carInteriorColor == null ||
      carFuelStr == null ||
      carCyllinders == null ||
      carSeatsStr == null ||
      carYearStr == null ||
      carKilometerStr == null;

  void onNextTap() {
    try {
      formKey.currentState?.save();
      if (formKey.currentState!.validate()) {
        if (areAnyOfFieldsNotSelected) {
          setErrors();
          AppUtil.showToast(locale!.pleaseAddAllRequestedItems);
        } else {
          clearErrors();
          sendDataToBackend();
        }
      } else {
        AppUtil.showToast(locale!.pleaseAddAllRequestedItems);
      }
    } catch (e, s) {
      step2Transaction.throwable = e;
      step2Transaction.status = const SpanStatus.internalError();
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void sendDataToBackend() {
    Map<String, dynamic> carDetailReq = {
      "brand": carBrandStr,
      "brandId": context.read<SelectedCarBrandCubit>().carBrand.id,
      "model": carModel,
      "type": CarDetailUtil.getCarTypeCode(locale!, carType!),
      "color": CarDetailUtil.getCarColorCode(locale!, carColor!),
      "interiorColor":
          CarDetailUtil.getCarColorCode(locale!, carInteriorColor!),
      "cylinders": CarDetailUtil.getCarCylindersCode(locale!, carCyllinders!),
      "fuel": CarDetailUtil.getCarFuelCode(locale!, carFuelStr!),
      "kilometer": int.parse(carKilometerStr!.trim().replaceAll(',', '')),
      "year": int.parse(carYearStr!),
      "seats": carSeatsStr == '+9' ? 9 : int.parse(carSeatsStr!)
    };
    // print(json.encode(carDetailReq));
    sendCarDetailsBloc.add(
      PostSendCarDetailsEvent(
        controller.getAdTrackId,
        carDetailReq,
      ),
    );
  }

  void updateErrors() {
    if (carType != null) {
      carDetailError = carDetailError.copyWith(type: false);
    }

    if (carModel != null) {
      carDetailError = carDetailError.copyWith(model: false);
    }
    if (carColor != null) {
      carDetailError = carDetailError.copyWith(color: false);
    }
    if (carInteriorColor != null) {
      carDetailError = carDetailError.copyWith(interiorColor: false);
    }
    if (carFuelStr != null) {
      carDetailError = carDetailError.copyWith(fuel: false);
    }
    if (carCyllinders != null) {
      carDetailError = carDetailError.copyWith(cylinders: false);
    }
    if (carSeatsStr != null) {
      carDetailError = carDetailError.copyWith(seats: false);
    }
    if (carYearStr != null) {
      carDetailError = carDetailError.copyWith(year: false);
    }
    if (carKilometerStr != null) {
      carDetailError = carDetailError.copyWith(mileage: false);
    }

    setState(() {});
  }

  void setErrors() {
    if (carType == null) {
      carDetailError = carDetailError.copyWith(type: true);
    }
    if (carBrandStr == null) {
      carDetailError = carDetailError.copyWith(brand: true);
    }
    if (carModel == null) {
      carDetailError = carDetailError.copyWith(model: true);
    }
    if (carColor == null) {
      carDetailError = carDetailError.copyWith(color: true);
    }
    if (carInteriorColor == null) {
      carDetailError = carDetailError.copyWith(interiorColor: true);
    }
    if (carFuelStr == null) {
      carDetailError = carDetailError.copyWith(fuel: true);
    }
    if (carCyllinders == null) {
      carDetailError = carDetailError.copyWith(cylinders: true);
    }
    if (carSeatsStr == null) {
      carDetailError = carDetailError.copyWith(seats: true);
    }
    if (carYearStr == null) {
      carDetailError = carDetailError.copyWith(year: true);
    }
    if (carKilometerStr == null) {
      carDetailError = carDetailError.copyWith(mileage: true);
    }

    setState(() {});
  }

  void clearErrors() {
    carDetailError = CarDetailError();
    setState(() {});
  }

  void handleBrandState(BuildContext context, CarBrand state) {
    if (state.name != null && state.name!.isNotEmpty && carDetailError.brand) {
      setState(() {
        carDetailError = carDetailError.copyWith(brand: false);
      });
    }
  }

  void handleModelState(BuildContext context, CarModel state) {
    if (!(state.model == null ||
            state.model == "" ||
            state.model == locale!.modelDetail) &&
        carDetailError.model) {
      setState(() {
        carDetailError = carDetailError.copyWith(model: false);
      });
    }
  }

  void handleTypeState(BuildContext context, String state) {
    if (state != carTypes![0] && carDetailError.type) {
      setState(() {
        carDetailError = carDetailError.copyWith(type: false);
      });
    }
  }

  void handleInteriorColorState(BuildContext context, String state) {
    if (state != carColors![0] && carDetailError.interiorColor) {
      setState(() {
        carDetailError = carDetailError.copyWith(interiorColor: false);
      });
    }
  }

  void handleColorState(BuildContext context, String state) {
    if (state != carColors![0] && carDetailError.color) {
      setState(() {
        carDetailError = carDetailError.copyWith(color: false);
      });
    }
  }

  void handleYearState(BuildContext context, String state) {
    if (state != carYearList[0] && carDetailError.year) {
      setState(() {
        carDetailError = carDetailError.copyWith(year: false);
      });
    }
  }

  void handleMileageState(BuildContext context, String state) {
    if (state != carKilometerList![0] && carDetailError.mileage) {
      setState(() {
        carDetailError = carDetailError.copyWith(mileage: false);
      });
    }
  }

  void handleFuelState(BuildContext context, String state) {
    if (state != carFuel![0] && carDetailError.fuel) {
      setState(() {
        carDetailError = carDetailError.copyWith(fuel: false);
      });
    }
  }

  void handleCylinderState(BuildContext context, String state) {
    if (state != cylinders![0] && carDetailError.cylinders) {
      setState(() {
        carDetailError = carDetailError.copyWith(cylinders: false);
      });
    }
  }

  void handleSeatsState(BuildContext context, String state) {
    if (state != carSeats![0] && carDetailError.seats) {
      setState(() {
        carDetailError = carDetailError.copyWith(seats: false);
      });
    }
  }
}
