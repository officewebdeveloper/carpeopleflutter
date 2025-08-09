import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/time_zone_util.dart';
import '../../domain/entities/swap_request.dart';
import '../../domain/usescases/get_swap_live_by_id.dart';

part 'swap_live_event.dart';
part 'swap_live_state.dart';

@injectable
class SwapLiveBloc extends Bloc<SwapLiveEvent, SwapLiveState> {
  final String _direction = "DESC";
  final List<SwapRequest> _swapLive = [];
  String get _lastSwapLiveTime =>
      _swapLive.isNotEmpty ? toServerTime(_swapLive.last.created?.toUtc()) : "";
  int _lastPageLength = 0;

  List<SwapRequest> get swapLive => _swapLive;
  bool get hasMore => _lastPageLength >= AppConsts.apiItemLimit;
  SwapLiveBloc(
    this._getSwapLive,
  ) : super(SwapLiveInitial()) {
    on<GetSwapLiveEvent>(
      (event, emit) => getSwapLiveList(event, emit),
    );

    on<GetNextSwapLiveEvent>(
      (event, emit) => getNextSwapLiveList(event, emit),
      transformer: AppUtil.throttleDroppable(AppConsts.throttleDuration),
    );
  }

  final GetSwapLiveById? _getSwapLive;

  getSwapLiveList(GetSwapLiveEvent event, Emitter<SwapLiveState> emit) async {
    emit(SwapLiveLoading());
    final failureOrList = await _getSwapLive!.getSwapLive(
      event.userId,
      _direction,
      AppConsts.apiItemLimit,
      null,
    );
    _swapLive.clear();
    _lastPageLength = 0;
    emit(
      failureOrList.fold(
        (failure) => SwapLiveError(failure: failure),
        (swapRequestResult) {
          _swapLive.addAll(swapRequestResult);
          _lastPageLength = swapRequestResult.length;
          return SwapLiveLoaded(swapLive: swapRequestResult);
        },
      ),
    );
  }

  getNextSwapLiveList(
    GetNextSwapLiveEvent event,
    Emitter<SwapLiveState> emit,
  ) async {
    emit(SwapLiveNextLoading());
    final failureOrList = await _getSwapLive!.getSwapLive(
      event.userId,
      _direction,
      AppConsts.apiItemLimit,
      _lastSwapLiveTime,
    );
    emit(
      failureOrList.fold(
        (failure) => SwapLiveError(failure: failure),
        (swapRequestResult) {
          _swapLive.addAll(swapRequestResult);
          _lastPageLength = swapRequestResult.length;
          return SwapLiveLoaded(swapLive: swapRequestResult);
        },
      ),
    );
  }
}
