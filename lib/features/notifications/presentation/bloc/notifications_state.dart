part of 'notifications_bloc.dart';

abstract class NotificationsState extends Equatable {
  const NotificationsState();

  @override
  List<Object> get props => [];
}

class NotificationsInitial extends NotificationsState {}

class NotificationsLoading extends NotificationsState {}

class NotificationsNextLoading extends NotificationsState {}

class NotificationsLoaded extends NotificationsState {
  final List<AppNotification> notifications;

  const NotificationsLoaded({
    required this.notifications,
  });

  @override
  List<Object> get props => [
        notifications,
      ];
}

class NotificationsError extends NotificationsState {
  final Failure failure;

  const NotificationsError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
