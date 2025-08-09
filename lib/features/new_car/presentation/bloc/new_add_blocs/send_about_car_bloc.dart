import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/util/get_storage_controller.dart';
import '../../../../../injectable.dart';
import '../../../../home/domain/entities/car_ad.dart';
import '../../../../my_ads/domain/usescases/get_my_ads_list.dart';
import '../../../domain/entities/step_check.dart';
import '../../../domain/usescases/post_about_car.dart';

part 'send_about_car_event.dart';
part 'send_about_car_state.dart';

@injectable
class SendAboutCarBloc extends Bloc<SendAboutCarEvent, SendAboutCarState> {
  final GetMyAdsList? getMyAdsList = getIt.get<GetMyAdsList>();
  SendAboutCarBloc(
    this.postAboutCar,
  ) : super(SendAboutCarInitial()) {
    on<PostSendAboutCarEvent>(
      (event, emit) async {
        emit(SendAboutCarLoading());
        final failureOrResult = await postAboutCar!.getData(
          event.trackId,
          event.extraDetails,
        );
        Failure? failureObj;
        StepCheck? result;

        failureOrResult.fold(
          (failure) => failureObj = failure,
          (stepCheckResult) => result = stepCheckResult,
        );

        if (failureObj != null) {
          emit(SendAboutCarError(failure: failureObj!));
        } else {
          final failureOrList =
              await getMyAdsList!.getData(controller.getUserId);

          emit(
            failureOrList.fold(
              (failure) => SendAboutCarLoaded(
                stepCheck: result ?? const StepCheck(),
                myAds: null,
              ),
              (myAds) => SendAboutCarLoaded(
                stepCheck: result ?? const StepCheck(),
                myAds: myAds,
              ),
            ),
          );
        }
      },
    );
  }

  final PostAboutCar? postAboutCar;
}
