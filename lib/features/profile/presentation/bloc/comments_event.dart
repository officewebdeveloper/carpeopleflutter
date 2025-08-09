part of 'comments_bloc.dart';

@freezed
class CommentsEvent with _$CommentsEvent {
  const factory CommentsEvent.getComments(String userId) = _GetComments;
  const factory CommentsEvent.getNextComments(String userId) = _GetNextComments;
}
