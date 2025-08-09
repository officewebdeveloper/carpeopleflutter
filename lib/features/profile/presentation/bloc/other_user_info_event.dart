part of 'other_user_info_bloc.dart';

abstract class OtherUserInfoEvent extends Equatable {
  const OtherUserInfoEvent();

  @override
  List<Object?> get props => [];
}

class OtherUserInfoByIdEvent extends OtherUserInfoEvent {
  final String? id;

  const OtherUserInfoByIdEvent(
    this.id,
  );

  @override
  List<Object?> get props => [
        id,
      ];
}
