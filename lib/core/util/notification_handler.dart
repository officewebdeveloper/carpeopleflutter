import '../../features/notifications/domain/usescases/seen_notification_by_id.dart';
import '../../injectable.dart';

class NotificationHandler {
  late SeenNotificationById _seenNotificationById;

  NotificationHandler() {
    _seenNotificationById = getIt.get<SeenNotificationById>();
  }

  Future<void> setSeenNotification(String? notificationId) async {
    final failureOrResult =
        await _seenNotificationById.setSeenNotification(notificationId);

    failureOrResult.fold(
      (failure) {
        //debugPrint("Notification Update Failure: " +
        //    (failure as ServerFailure).errorMessage);
      },
      (result) {
        //debugPrint("Notification seen updated");
      },
    );
  }
}
