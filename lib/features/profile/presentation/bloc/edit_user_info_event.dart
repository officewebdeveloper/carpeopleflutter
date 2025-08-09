part of 'edit_user_info_bloc.dart';

abstract class EditUserInfoEvent extends Equatable {
  const EditUserInfoEvent();

  @override
  List<Object> get props => [];
}

class PutEditUserInfoEvent extends EditUserInfoEvent {
  final String id;
  final String bio;
  final String email;
  final String fullName;
  final String phoneNumber;
  final bool callAllowed;
  final String iAmOnSwappyFor;
  final String rules;
  final String favoriteCars;

  const PutEditUserInfoEvent(
    this.id,
    this.bio,
    this.email,
    this.fullName,
    this.phoneNumber,
    this.callAllowed,
    this.iAmOnSwappyFor,
    this.rules,
    this.favoriteCars,
  );

  @override
  List<Object> get props => [
        id,
        bio,
        email,
        fullName,
        phoneNumber,
        callAllowed,
        iAmOnSwappyFor,
        rules,
        favoriteCars,
      ];
}
