part of 'get_user_info_bloc.dart';

abstract class GetUserInfoState extends Equatable {
  const GetUserInfoState();

  @override
  List<Object> get props => [];
}

class GetUserInfoInitial extends GetUserInfoState {}

class GetUserInfoLoading extends GetUserInfoState {}

class GetUserInfoLoaded extends GetUserInfoState {
  final User user;

  const GetUserInfoLoaded({required this.user});

  @override
  List<Object> get props => [user];
}

class GetUserInfoError extends GetUserInfoState {
  final Failure failure;

  const GetUserInfoError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
