part of 'edit_user_info_bloc.dart';

abstract class EditUserInfoState extends Equatable {
  const EditUserInfoState();

  @override
  List<Object> get props => [];
}

class EditUserInfoInitial extends EditUserInfoState {}

class EditUserInfoLoading extends EditUserInfoState {}

class EditUserInfoLoaded extends EditUserInfoState {
  final User user;

  const EditUserInfoLoaded({required this.user});

  @override
  List<Object> get props => [user];
}

class EditUserInfoError extends EditUserInfoState {
  final Failure failure;

  const EditUserInfoError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
