import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/enums/comment_type.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/time_zone_util.dart';
import '../../../../injectable.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../domain/entities/comment.dart';
import '../../domain/usescases/get_comments_by_id.dart';
import '../../domain/usescases/get_swap_history_by_id.dart';

part 'swap_history_event.dart';
part 'swap_history_state.dart';

@injectable
class SwapHistoryBloc extends Bloc<SwapHistoryEvent, SwapHistoryState> {
  final String _direction = "DESC";
  final List<SwapRequest> _swapHistories = [];
  final List<Comment> _comments = [];
  String get _lastHistoryTime => _swapHistories.isNotEmpty
      ? toServerTime(_swapHistories.last.created?.toUtc())
      : "";
  int _lastPageLength = 0;

  List<SwapRequest> get swapHistories => _swapHistories;
  List<Comment> get comments => _comments;
  bool get hasMore => _lastPageLength >= AppConsts.apiItemLimit;
  SwapHistoryBloc(
    this.getSwapHistoryById,
  ) : super(SwapHistoryInitial()) {
    on<GetSwapHistoryEvent>(
      (event, emit) => _getSwapHistory(event, emit),
    );

    on<GetNextSwapHistoryEvent>(
      (event, emit) => _getNextSwapHistory(event, emit),
      transformer: AppUtil.throttleDroppable(AppConsts.throttleDuration),
    );
  }

  final GetSwapHistoryById? getSwapHistoryById;
  final GetCommentsById getCommentsById = getIt.get<GetCommentsById>();

  _getSwapHistory(
    GetSwapHistoryEvent event,
    Emitter<SwapHistoryState> emit,
  ) async {
    emit(SwapHistoryLoading());
    final failureOrList = await getSwapHistoryById!.getSwapHistory(
      event.userId,
      _direction,
      AppConsts.apiItemLimit,
      null,
      null,
    );
    _swapHistories.clear();
    _comments.clear();
    _lastPageLength = 0;
    Failure? failureO;
    List<SwapRequest>? swapHistories;
    failureOrList.fold(
      (failure) => failureO = failure,
      (result) => swapHistories = result,
    );

    if (failureO != null) {
      emit(
        SwapHistoryError(
          failure: failureO!,
        ),
      );
    } else {
      final failureOrResult = await getCommentsById.getComments(
        event.userId,
        CommentType.sent,
      );

      emit(
        failureOrResult.fold(
          (failure) => SwapHistoryError(
            failure: failure,
          ),
          (result) {
            _swapHistories.addAll(swapHistories ?? []);
            _comments.addAll(result);
            _lastPageLength = swapHistories?.length ?? 0;
            return SwapHistoryLoaded(
              swapHistories: swapHistories,
              userRates: result,
            );
          },
        ),
      );
    }
  }

  _getNextSwapHistory(
    GetNextSwapHistoryEvent event,
    Emitter<SwapHistoryState> emit,
  ) async {
    emit(SwapHistoryNextLoading());
    final failureOrList = await getSwapHistoryById!.getSwapHistory(
      event.userId,
      _direction,
      AppConsts.apiItemLimit,
      _lastHistoryTime,
      null,
    );
    emit(
      failureOrList.fold(
        (failure) => SwapHistoryError(failure: failure),
        (result) {
          _swapHistories.addAll(result);
          _lastPageLength = result.length;
          return SwapHistoryLoaded(
            swapHistories: result,
            userRates: _comments,
          );
        },
      ),
    );
  }
}
