part of 'complete_user_signup_bloc.dart';

abstract class CompleteUserSignupState extends Equatable {
  const CompleteUserSignupState();

  @override
  List<Object> get props => [];
}

class CompleteUserSignupInitial extends CompleteUserSignupState {}

class CompleteUserSignupLoading extends CompleteUserSignupState {}

class CompleteUserSignupLoaded extends CompleteUserSignupState {
  final User user;

  const CompleteUserSignupLoaded({required this.user});

  @override
  List<Object> get props => [user];
}

class CompleteUserSignupError extends CompleteUserSignupState {
  final Failure failure;

  const CompleteUserSignupError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
