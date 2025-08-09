import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/time_zone_util.dart';
import '../../domain/entities/app_notification.dart';
import '../../domain/usescases/get_notifications_by_id.dart';

part 'notifications_event.dart';
part 'notifications_state.dart';

@injectable
class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  final String _direction = "DESC";
  final List<AppNotification> _notifications = [];
  String get _lastNotificationTime => _notifications.isNotEmpty
      ? toServerTime(_notifications.last.created?.toUtc())
      : "";
  int _lastPageLength = 0;

  List<AppNotification> get notifications => _notifications;
  bool get hasMore => _lastPageLength >= AppConsts.smallItemsPaginationSize;
  NotificationsBloc(
    this.getNotificationsById,
  ) : super(NotificationsInitial()) {
    on<GetNotificationsEvent>(
      (event, emit) => _getNotifications(event, emit),
    );

    on<GetNextNotificationsEvent>(
      (event, emit) => _getNextNotifications(event, emit),
      transformer: AppUtil.throttleDroppable(AppConsts.throttleDuration),
    );
  }

  final GetNotificationsById? getNotificationsById;

  _getNotifications(
    GetNotificationsEvent event,
    Emitter<NotificationsState> emit,
  ) async {
    emit(NotificationsLoading());
    final failureOrList = await getNotificationsById!.getNotifications(
      event.userId,
      _direction,
      null,
      AppConsts.smallItemsPaginationSize,
    );
    _notifications.clear();
    _lastPageLength = 0;
    emit(
      failureOrList.fold(
        (failure) => NotificationsError(failure: failure),
        (result) {
          _notifications.addAll(result);
          _lastPageLength = result.length;
          return NotificationsLoaded(notifications: result);
        },
      ),
    );
  }

  _getNextNotifications(
    GetNextNotificationsEvent event,
    Emitter<NotificationsState> emit,
  ) async {
    emit(NotificationsNextLoading());
    final failureOrList = await getNotificationsById!.getNotifications(
      event.userId,
      _direction,
      _lastNotificationTime,
      AppConsts.smallItemsPaginationSize,
    );
    emit(
      failureOrList.fold(
        (failure) => NotificationsError(failure: failure),
        (result) {
          _notifications.addAll(result);
          _lastPageLength = result.length;
          return NotificationsLoaded(notifications: result);
        },
      ),
    );
  }
}
