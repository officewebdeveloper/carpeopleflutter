import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../injectable.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../domain/entities/calc_swap.dart';
import '../../domain/entities/swap_request.dart';
import '../../domain/usescases/calc_swap_by_id.dart';
import '../../domain/usescases/post_send_swap_request.dart';
import '../../domain/usescases/post_update_car_condition_by_id.dart';

part 'send_swap_request_event.dart';
part 'send_swap_request_state.dart';

@injectable
class SendSwapRequestBloc
    extends Bloc<SendSwapRequestEvent, SendSwapRequestState> {
  SendSwapRequestBloc(
    this.postSendSwapRequest,
    this.calcSwapById,
  ) : super(SendSwapRequestInitial()) {
    on<PostSendSwapRequestEvent>(
      (event, emit) async {
        emit(SendSwapRequestLoading());
        final failureOrList = await postSendSwapRequest!.getData(
          event.userId,
          event.swapReqData,
        );
        emit(
          failureOrList.fold(
            (failure) => SendSwapRequestError(failure: failure),
            (swapRequestResult) =>
                SendSwapRequestLoaded(swapRequest: swapRequestResult),
          ),
        );
      },
    );

    on<PostCalcSwapRequestEvent>(
      (event, emit) async {
        emit(SendSwapRequestLoading());
        final failureOrList = await calcSwapById!.calculateSwap(
          event.senderAdId,
          event.receiverAdId,
          event.from,
          event.to,
        );
        emit(
          failureOrList.fold(
            (failure) => CalcSwapRequestError(failure: failure),
            (calcSwapResult) => CalcSwapRequestLoaded(
              calcSwap: calcSwapResult,
            ),
          ),
        );
      },
    );

    on<PostUpdateCarConditionEvent>(
      (event, emit) async {
        emit(SendSwapRequestLoading());
        final failureOrList = await updateCarConditionById.updateCarCondition(
          event.adId,
          event.upData,
        );
        emit(
          failureOrList.fold(
            (failure) => UpdateCarConditionError(failure: failure),
            (result) => UpdateCarConditionLoaded(
              carAd: result,
            ),
          ),
        );
      },
    );
  }

  final PostSendSwapRequest? postSendSwapRequest;
  final CalcSwapById? calcSwapById;
  final PostUpdateCarConditionById updateCarConditionById =
      getIt.get<PostUpdateCarConditionById>();
}
