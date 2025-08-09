import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/usescases/post_rate_by_id.dart';

part 'rate_event.dart';
part 'rate_state.dart';

@injectable
class RateBloc extends Bloc<RateEvent, RateState> {
  RateBloc(
    this.postRateById,
  ) : super(RateInitial()) {
    on<PostRateEvent>(
      (event, emit) async {
        emit(RateLoading());
        final failureOrList = await postRateById!.rate(
          event.receiverUserId,
          event.scorerUserId,
          event.comment,
          event.score,
          event.swapId,
        );
        emit(
          failureOrList.fold(
            (failure) => RateError(
              failure: failure,
            ),
            (result) => RateLoaded(result: result),
          ),
        );
      },
    );
  }

  final PostRateById? postRateById;
}
