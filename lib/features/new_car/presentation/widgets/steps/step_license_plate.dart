import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:swappy/features/new_car/presentation/cubit/new_car_step_cubit.dart';

import '../../../../../core/enums/new_car_mode.dart';
import '../../../../home/data/models/car_ad_model.dart';
import 'step_license_plate.ui.dart';

class StepLicensePlate extends StatefulWidget {
  final int step;
  final NewCarMode? newCarMode;
  final CarAdModel carAdModel;

  const StepLicensePlate({
    Key? key,
    required this.step,
    required this.newCarMode,
    required this.carAdModel,
  }) : super(key: key);

  @override
  State<StepLicensePlate> createState() => StepLicensePlateController();
}

class StepLicensePlateController extends State<StepLicensePlate> {
  AppLocalizations? locale;

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context);
    return StepLicensePlateWidgetView(this);
  }

  void onNextTap() {
    context.read<NewCarStepCubit>().stepForward();
  }

  Future<bool> onBackPressed() async {
    return true;
  }
}
