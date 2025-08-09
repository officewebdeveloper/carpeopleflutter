import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/swap_dates.dart';
import '../../domain/usescases/get_swap_busy_dates_by_ad_ids.dart';

part 'swap_dates_event.dart';
part 'swap_dates_state.dart';

@injectable
class SwapDatesBloc extends Bloc<SwapDatesEvent, SwapDatesState> {
  SwapDatesBloc(
    this.getSwapBusyDatesByAdIds,
  ) : super(SwapDatesInitial()) {
    on<GetSwapDatesEvent>(
      (event, emit) async {
        emit(SwapDatesLoading());
        final failureOrList = await getSwapBusyDatesByAdIds!.getSwapBusyDates(
          event.senderAdId,
          event.receiverAdId,
        );
        emit(
          failureOrList.fold(
            (failure) => SwapDatesError(failure: failure),
            (result) => SwapDatesLoaded(
              swapDates: result,
            ),
          ),
        );
      },
    );
  }

  final GetSwapBusyDatesByAdIds? getSwapBusyDatesByAdIds;
}
