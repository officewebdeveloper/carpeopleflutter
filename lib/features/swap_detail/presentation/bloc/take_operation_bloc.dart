import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../domain/usescases/post_take_back_by_id.dart';
import '../../domain/usescases/post_take_car_by_id.dart';

part 'take_operation_event.dart';
part 'take_operation_state.dart';

@injectable
class TakeOperationBloc extends Bloc<TakeOperationEvent, TakeOperationState> {
  TakeOperationBloc(
    this.postTakeCarById,
    this.postTakeBackCarById,
  ) : super(TakeOperationInitial()) {
    on<PostTakeEvent>(
      (event, emit) async {
        emit(TakeOperationLoading());
        final failureOrList = await postTakeCarById!.take(
          event.swapId,
          event.userId,
        );
        emit(
          failureOrList.fold(
            (failure) => TakeOperationError(failure: failure),
            (result) => TakeLoaded(result: result),
          ),
        );
      },
    );

    on<PostTakeBackEvent>(
      (event, emit) async {
        emit(TakeOperationLoading());
        final failureOrList =
            await postTakeBackCarById!.takeback(event.swapId, event.userId);
        emit(
          failureOrList.fold(
            (failure) => TakeOperationError(failure: failure),
            (result) => TakeBackLoaded(
              swap: event.swap,
              result: result,
            ),
          ),
        );
      },
    );
  }

  final PostTakeCarById? postTakeCarById;
  final PostTakeBackCarById? postTakeBackCarById;
}
