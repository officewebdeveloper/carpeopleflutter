part of 'complete_user_signup_bloc.dart';

abstract class CompleteUserSignupEvent extends Equatable {
  const CompleteUserSignupEvent();

  @override
  List<Object> get props => [];
}

class PostCompleteUserSignUpEvent extends CompleteUserSignupEvent {
  final String id;
  final String fullName;
  final String phoneNumber;

  const PostCompleteUserSignUpEvent(
    this.id,
    this.fullName,
    this.phoneNumber,
  );

  @override
  List<Object> get props => [
        id,
        fullName,
        phoneNumber,
      ];
}
