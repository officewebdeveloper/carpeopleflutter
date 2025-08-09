import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/usescases/post_cancel_extend_time_by_id.dart';
import '../../domain/usescases/post_confirm_extend_time_by_id.dart';
import '../../domain/usescases/post_extend_time_by_id.dart';

part 'time_operation_event.dart';
part 'time_operation_state.dart';

@injectable
class TimeOperationBloc extends Bloc<TimeOperationEvent, TimeOperationState> {
  TimeOperationBloc(
    this.postExtendTimeById,
    this.postConfirmExtendTimeById,
    this.postCancelExtendTimeById,
  ) : super(TimeOperationInitial()) {
    on<PostExtendTimeEvent>(
      (event, emit) async {
        emit(TimeOperationLoading());
        final failureOrList = await postExtendTimeById!.sendExtendTimeRequest(
          event.userId,
          event.requestData,
        );
        emit(
          failureOrList.fold(
            (failure) => TimeOperationError(failure: failure),
            (timeOperationResult) =>
                ExtendTimeLoaded(timeOperation: timeOperationResult),
          ),
        );
      },
    );

    on<PostConfirmExtendTimeEvent>(
      (event, emit) async {
        emit(TimeOperationLoading());
        final failureOrList =
            await postConfirmExtendTimeById!.confirmExtendTime(
          event.extendTimeId,
          event.swapId,
          event.confirmation,
        );
        emit(failureOrList.fold(
          (failure) => TimeOperationError(failure: failure),
          (result) => ConfirmExtendTimeLoaded(
            isConfirmed: event.confirmation,
            fullName: event.fullName,
          ),
        ));
      },
    );

    on<DeleteCancelExtendTimeEvent>(
      (event, emit) async {
        emit(TimeOperationLoading());
        final failureOrList = await postCancelExtendTimeById!.cancelExtendTime(
          event.extendTimeId,
        );
        emit(
          failureOrList.fold(
            (failure) => TimeOperationError(failure: failure),
            (cancelExtendTimeResult) => CancelExtendTimeLoaded(
              timeOperation: cancelExtendTimeResult,
            ),
          ),
        );
      },
    );
  }

  final PostExtendTimeById? postExtendTimeById;
  final PostConfirmExtendTimeById? postConfirmExtendTimeById;
  final PostCancelExtendTimeById? postCancelExtendTimeById;
}
