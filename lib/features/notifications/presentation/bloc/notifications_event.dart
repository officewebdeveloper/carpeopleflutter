part of 'notifications_bloc.dart';

abstract class NotificationsEvent extends Equatable {
  const NotificationsEvent();

  @override
  List<Object> get props => [];
}

class GetNotificationsEvent extends NotificationsEvent {
  final String userId;

  const GetNotificationsEvent(
    this.userId,
  );

  @override
  List<Object> get props => [
        userId,
      ];
}

class GetNextNotificationsEvent extends NotificationsEvent {
  final String userId;

  const GetNextNotificationsEvent(
    this.userId,
  );

  @override
  List<Object> get props => [
        userId,
      ];
}
