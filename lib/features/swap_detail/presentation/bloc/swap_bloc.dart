import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../domain/usescases/get_swap_by_id.dart';

part 'swap_event.dart';
part 'swap_state.dart';

@injectable
class SwapBloc extends Bloc<SwapEvent, SwapState> {
  SwapBloc(
    this.getSwapById,
  ) : super(SwapInitial()) {
    on<GetSwapEvent>(
      (event, emit) async {
        emit(SwapLoading());
        final failureOrList = await getSwapById!.getSwap(
          event.swapId,
        );
        emit(
          failureOrList.fold(
            (failure) => SwapError(failure: failure),
            (result) => SwapLoaded(swap: result),
          ),
        );
      },
    );
  }

  final GetSwapById? getSwapById;
}
