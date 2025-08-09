part of 'get_user_info_bloc.dart';

abstract class GetUserInfoEvent extends Equatable {
  const GetUserInfoEvent();

  @override
  List<Object> get props => [];
}

class GetUserInfoByIdEvent extends GetUserInfoEvent {
  final String id;

  const GetUserInfoByIdEvent(
    this.id,
  );

  @override
  List<Object> get props => [
        id,
      ];
}

class GetUserInfoLoadingEvent extends GetUserInfoEvent {}
