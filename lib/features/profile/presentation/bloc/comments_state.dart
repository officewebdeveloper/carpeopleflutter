part of 'comments_bloc.dart';

@freezed
class CommentsState with _$CommentsState {
  const factory CommentsState.initial() = _Initial;
  const factory CommentsState.loading() = _Loading;
  const factory CommentsState.loadingNext() = _LoadingNext;
  const factory CommentsState.loaded() = _Loaded;
  const factory CommentsState.error(Failure failure) = _Error;
}
