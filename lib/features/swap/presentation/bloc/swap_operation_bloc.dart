import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/usescases/delete_cancel_swap_request.dart';
import '../../domain/usescases/post_confirm_swap_request.dart';

part 'swap_operation_event.dart';
part 'swap_operation_state.dart';

@injectable
class SwapOperationBloc extends Bloc<SwapOperationEvent, SwapOperationState> {
  SwapOperationBloc(
    this.postConfirmSwapRequest,
    this.deleteCancelSwapRequest,
  ) : super(SwapOperationInitial()) {
    on<PostConfirmSwapOperationEvent>(
      (event, emit) async {
        emit(SwapOperationLoading());
        final failureOrList = await postConfirmSwapRequest!.getData(
          event.swapId,
          event.isAccepted,
        );
        emit(
          failureOrList.fold(
            (failure) => SwapOperationError(failure: failure),
            (swapRequestResult) => ConfirmSwapOperationLoaded(
              isAccepted: event.isAccepted,
              userName: event.userName,
            ),
          ),
        );
      },
    );

    on<DeleteCancelSwapOperationEvent>(
      (event, emit) async {
        emit(SwapOperationLoading());
        final failureOrList = await deleteCancelSwapRequest!.getData(
          event.swapId,
        );
        emit(
          failureOrList.fold(
            (failure) => SwapOperationError(failure: failure),
            (cancelResult) =>
                CancelSwapOperationLoaded(username: event.username),
          ),
        );
      },
    );
  }

  final PostConfirmSwapRequest? postConfirmSwapRequest;
  final DeleteCancelSwapRequest? deleteCancelSwapRequest;
}
