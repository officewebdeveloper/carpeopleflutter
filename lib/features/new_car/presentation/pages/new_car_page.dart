import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../../core/enums/new_car_mode.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../home/presentation/bloc/car_ad_bloc.dart';
import '../../../my_ads/presentation/bloc/my_ads_bloc.dart';
import '../../../my_ads/presentation/bloc/my_ads_list_bloc.dart';
import '../cubit/media_cubits/back_picture_cubit.dart';
import '../cubit/media_cubits/back_seat_picture_cubit.dart';
import '../cubit/media_cubits/car_video_cubit.dart';
import '../cubit/media_cubits/front_picture_cubit.dart';
import '../cubit/media_cubits/front_seat_picture_cubit.dart';
import '../cubit/media_cubits/left_side_picture_cubit.dart';
import '../cubit/media_cubits/main_picture_cubit.dart';
import '../cubit/media_cubits/right_side_picture_cubit.dart';
import '../cubit/media_cubits/wheel_picture_cubit.dart';
import '../cubit/new_car_step_cubit.dart';
import '../widgets/steps/step_five_widget.dart';
import '../widgets/steps/step_fourth_widget.dart';
import '../widgets/steps/step_one_widget.dart';
import '../widgets/steps/step_three_widget.dart';
import '../widgets/steps/step_two_widget.dart';
import 'new_car_page.ui.dart';

class NewCarPage extends StatefulWidget {
  static const String routeName = '/newCarPage';

  const NewCarPage({Key? key}) : super(key: key);

  @override
  NewCarPageController createState() => NewCarPageController();
}

class NewCarPageController extends State<NewCarPage> {
  NewCarMode? newCarMode;
  CarAdBloc? carAdBloc;
  GetStorageController? controller;
  final ISentrySpan transaction = Sentry.startTransaction(
    "addNewCar()",
    "loadInitialData",
  );

  @override
  void initState() {
    super.initState();
    isInitialLoadFirstStep = true;
    isInitialLoadSecondStep = true;
    isInitialLoadThirdStep = true;
    isInitialLoadFourthStep = true;
    isInitialLoadFifthStep = true;
    Future.delayed(Duration.zero, () {
      BlocProvider.of<NewCarStepCubit>(context, listen: false).setStep(1);
    });
  }

  @override
  void dispose() {
    clearFiles();
    isInitialLoadFirstStep = true;
    isInitialLoadSecondStep = true;
    isInitialLoadThirdStep = true;
    isInitialLoadFourthStep = true;
    isInitialLoadFifthStep = true;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    newCarMode = ModalRoute.of(context)!.settings.arguments as NewCarMode?;
    carAdBloc = BlocProvider.of<CarAdBloc>(context, listen: false);
    controller = Get.put(GetStorageController());
    _initComponent(context, carAdBloc!, controller!);

    return NewCarPageView(this);
  }

  void _initComponent(
    BuildContext context,
    CarAdBloc carAdBloc,
    GetStorageController controller,
  ) {
    if (newCarMode == NewCarMode.completeAd ||
        newCarMode == NewCarMode.editAd) {
      carAdBloc.add(
        GetCarAdEvent(
          controller.getAdTrackId,
          null,
          controller.getUserId,
        ),
      );
    }
  }

  void carAdHandler(BuildContext context, CarAdState state) {
    if (state is CarAdError) {
      AppUtil.showFailureToast(context, state.failure);
    }

    if (state is CarAdLoaded) {
      if (newCarMode == NewCarMode.completeAd) {
        context.read<NewCarStepCubit>().setStep(
              state.carAd.lastCompleteStep! + 2 as int,
            );
      }
      if (newCarMode == NewCarMode.editAd) {
        context.read<NewCarStepCubit>().setStep(2);
      }
    }
  }

  void clearFiles() {
    try {
      context.read<MainPictureCubit>().clearLastImage();
      context.read<FrontPictureCubit>().clearLastImage();
      context.read<BackPictureCubit>().clearLastImage();
      context.read<RightSidePictureCubit>().clearLastImage();
      context.read<LeftSidePictureCubit>().clearLastImage();
      context.read<FrontSeatPictureCubit>().clearLastImage();
      context.read<BackSeatPictureCubit>().clearLastImage();
      context.read<WheelPictureCubit>().clearLastImage();
      context.read<CarVideoCubit>().clearVideoFiles();
    } catch (e) {
      // Failed
    }
  }

  Future<bool> onBackPressed() async {
    if (context.read<NewCarStepCubit>().state != 1) {
      context.read<NewCarStepCubit>().stepBackward();
      return false;
    } else {
      if (!transaction.finished) {
        transaction.status = const SpanStatus.aborted();
        transaction.finish();
      }
      isInitialLoadFirstStep = true;
      isInitialLoadSecondStep = true;
      isInitialLoadThirdStep = true;
      isInitialLoadFourthStep = true;
      isInitialLoadFifthStep = true;
      context.read<MyAdsListBloc>().add(
            GetMyAdsListEvent(controller!.getUserId),
          );
      context.read<MyAdsBloc>().add(
            GetMyAdsEvent(controller!.getUserId),
          );
      return true;
    }
  }
}
