import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../../core/enums/new_car_mode.dart';
import '../../../../injectable.dart';
import '../../../home/data/models/car_ad_model.dart';
import '../bloc/new_add_blocs/delete_file_bloc.dart';
import '../bloc/new_add_blocs/send_about_car_bloc.dart';
import '../bloc/new_add_blocs/send_availability_dates_bloc.dart';
import '../bloc/new_add_blocs/send_car_details_bloc.dart';
import '../bloc/new_add_blocs/send_swap_details_bloc.dart';
import '../bloc/new_add_blocs/upload_ad_file_bloc.dart';
import 'steps/step_five_widget.dart';
import 'steps/step_fourth_widget.dart';
import 'steps/step_license_plate.dart';
import 'steps/step_one_widget.dart';
import 'steps/step_three_widget.dart';
import 'steps/step_two_widget.dart';

class NewCarStepWidget extends StatelessWidget {
  const NewCarStepWidget({
    Key? key,
    required this.step,
    required this.newCarMode,
    required this.carAdModel,
    required this.transaction,
  }) : super(key: key);

  final int step;
  final NewCarMode? newCarMode;
  final CarAdModel carAdModel;
  final ISentrySpan transaction;

  @override
  Widget build(BuildContext context) {
    switch (step) {
      case 1:
        return StepLicensePlate(
          step: step,
          newCarMode: newCarMode,
          carAdModel: carAdModel,
        );
      case 2:
        return MultiBlocProvider(
          providers: [
            BlocProvider<UploadAdFileBloc>(
              create: (context) => getIt.get<UploadAdFileBloc>(),
            ),
            BlocProvider<DeleteFileBloc>(
              create: (context) => getIt.get<DeleteFileBloc>(),
            ),
          ],
          child: StepOneWidget(
            step: step,
            newCarMode: newCarMode,
            carAdModel: carAdModel,
            transaction: transaction,
          ),
        );
      case 3:
        return BlocProvider<SendCarDetailsBloc>(
          create: (context) => getIt.get<SendCarDetailsBloc>(),
          child: StepTwoWidget(
            step: step,
            newCarMode: newCarMode,
            carAdModel: carAdModel,
            transaction: transaction,
          ),
        );
      case 4:
        return BlocProvider<SendAvailabilityDatesBloc>(
          create: (context) => getIt.get<SendAvailabilityDatesBloc>(),
          child: StepThreeWidget(
            step: step,
            newCarMode: newCarMode,
            carAdModel: carAdModel,
            transaction: transaction,
          ),
        );
      case 5:
        return BlocProvider<SendSwapDetailsBloc>(
          create: (context) => getIt.get<SendSwapDetailsBloc>(),
          child: StepFourWidget(
            step: step,
            newCarMode: newCarMode,
            carAdModel: carAdModel,
            transaction: transaction,
          ),
        );
      case 6:
        return BlocProvider<SendAboutCarBloc>(
          create: (context) => getIt.get<SendAboutCarBloc>(),
          child: StepFiveWidget(
            step: step,
            newCarMode: newCarMode,
            carAdModel: carAdModel,
            transaction: transaction,
          ),
        );
      default:
        return Container();
    }
  }
}
