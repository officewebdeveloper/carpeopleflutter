import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/time_zone_util.dart';
import '../../domain/entities/swap_request.dart';
import '../../domain/usescases/get_get_swap_requests.dart';

part 'get_swap_requests_event.dart';
part 'get_swap_requests_state.dart';

@injectable
class GetSwapRequestsBloc
    extends Bloc<GetSwapRequestsEvent, GetSwapRequestsState> {
  final String _direction = "DESC";
  final List<SwapRequest> _swapRequests = [];
  String get _lastSwapRequestTime => _swapRequests.isNotEmpty
      ? toServerTime(_swapRequests.last.created?.toUtc())
      : "";
  int _lastPageLength = 0;

  List<SwapRequest> get swapRequests => _swapRequests;
  bool get hasMore => _lastPageLength >= AppConsts.apiItemLimit;
  GetSwapRequestsBloc(
    this.getGetSwapRequests,
  ) : super(GetSwapRequestsInitial()) {
    on<GetGetSwapRequestsEvent>(
      (event, emit) => _getRequests(event, emit),
    );

    on<GetNextSwapRequestsEvent>(
      (event, emit) => _getNextRequests(event, emit),
      transformer: AppUtil.throttleDroppable(AppConsts.throttleDuration),
    );
  }

  final GetGetSwapRequests? getGetSwapRequests;

  _getRequests(
    GetGetSwapRequestsEvent event,
    Emitter<GetSwapRequestsState> emit,
  ) async {
    emit(GetSwapRequestsLoading());
    final failureOrList = await getGetSwapRequests!.getData(
      event.userId,
      _direction,
      AppConsts.apiItemLimit,
      null,
    );
    _swapRequests.clear();
    _lastPageLength = 0;
    emit(
      failureOrList.fold(
        (failure) => GetSwapRequestsError(failure: failure),
        (swapRequestResult) {
          _swapRequests.addAll(swapRequestResult);
          _lastPageLength = swapRequestResult.length;
          return GetSwapRequestsLoaded(swapRequests: swapRequestResult);
        },
      ),
    );
  }

  _getNextRequests(
    GetNextSwapRequestsEvent event,
    Emitter<GetSwapRequestsState> emit,
  ) async {
    emit(GetNextSwapRequestsLoading());
    final failureOrList = await getGetSwapRequests!.getData(
      event.userId,
      _direction,
      AppConsts.apiItemLimit,
      _lastSwapRequestTime,
    );
    emit(
      failureOrList.fold(
        (failure) => GetSwapRequestsError(failure: failure),
        (swapRequestResult) {
          _swapRequests.addAll(swapRequestResult);
          _lastPageLength = swapRequestResult.length;
          return GetSwapRequestsLoaded(swapRequests: swapRequestResult);
        },
      ),
    );
  }
}
