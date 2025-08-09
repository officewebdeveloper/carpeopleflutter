import 'package:bloc/bloc.dart';

import '../../../home/domain/entities/car_ad.dart';
import '../../data/models/swap_request_step_model.dart';

class SwapRequestStepCubit extends Cubit<SwapReqStepModel> {
  SwapRequestStepCubit()
      : super(SwapReqStepModel(
          step: 1,
          senderAd: null,
          receiverAd: null,
          fromToDate: FromTo(
            from: DateTime.now(),
            id: null,
            to: DateTime.now(),
          ),
          calcSwap: null,
        ));

  void changeStep(SwapReqStepModel data) {
    emit(data);
  }

  void refreshStep() {
    emit(SwapReqStepModel(
      step: 1,
      senderAd: null,
      receiverAd: null,
      fromToDate: FromTo(
        from: DateTime.now(),
        id: null,
        to: DateTime.now(),
      ),
      calcSwap: null,
    ));
  }
}
