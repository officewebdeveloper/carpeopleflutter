import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/time_zone_util.dart';
import '../../../../injectable.dart';
import '../../domain/entities/comment.dart';
import '../../domain/usescases/get_comments_by_id.dart';

part 'comments_bloc.freezed.dart';
part 'comments_event.dart';
part 'comments_state.dart';

class CommentsBloc extends Bloc<CommentsEvent, CommentsState> {
  final GetCommentsById _getCommentsById = getIt.get<GetCommentsById>();

  final List<Comment> _comments = [];
  String get _lastCommentTime =>
      _comments.isNotEmpty ? toServerTime(_comments.last.created?.toUtc()) : "";
  int _lastPageLength = 0;

  List<Comment> get comments => _comments;
  bool get hasMore => _lastPageLength >= AppConsts.smallItemsPaginationSize;

  CommentsBloc() : super(const _Initial()) {
    on<_GetComments>((event, emit) => _mapLoadComments(event, emit));
    on<_GetNextComments>(
      (event, emit) => _mapLoadNextComments(event, emit),
      transformer: AppUtil.throttleDroppable(AppConsts.throttleDuration),
    );
  }

  _mapLoadComments(_GetComments event, Emitter<CommentsState> emit) async {
    emit(const _Loading());

    _comments.clear();
    _lastPageLength = 0;

    final failureOrResult = await _getCommentsById.getCommentsPaginated(
      event.userId,
      null,
      AppConsts.smallItemsPaginationSize,
    );

    emit(
      failureOrResult.fold(
        (failure) => _Error(failure),
        (result) {
          _lastPageLength = result.length;
          _comments.addAll(result);
          return const _Loaded();
        },
      ),
    );
  }

  FutureOr<void> _mapLoadNextComments(
    _GetNextComments event,
    Emitter<CommentsState> emit,
  ) async {
    emit(const _LoadingNext());
    final failureOrResult = await _getCommentsById.getCommentsPaginated(
      event.userId,
      _lastCommentTime,
      AppConsts.smallItemsPaginationSize,
    );

    emit(
      failureOrResult.fold(
        (failure) => _Error(failure),
        (result) {
          _lastPageLength = result.length;
          _comments.addAll(result);
          return const _Loaded();
        },
      ),
    );
  }
}
