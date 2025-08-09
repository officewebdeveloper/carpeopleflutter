part of 'other_user_info_bloc.dart';

abstract class OtherUserInfoState extends Equatable {
  const OtherUserInfoState();

  @override
  List<Object> get props => [];
}

class OtherUserInfoInitial extends OtherUserInfoState {}

class OtherUserInfoLoading extends OtherUserInfoState {}

class OtherUserInfoLoaded extends OtherUserInfoState {
  final User user;

  const OtherUserInfoLoaded({required this.user});

  @override
  List<Object> get props => [user];
}

class OtherUserInfoError extends OtherUserInfoState {
  final Failure failure;

  const OtherUserInfoError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
