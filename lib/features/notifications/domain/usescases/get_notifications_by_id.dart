import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/app_notification.dart';
import '../repositories/notifications_repository.dart';

@injectable
class GetNotificationsById {
  final NotificationRepository? repository;

  GetNotificationsById(this.repository);

  Future<Either<Failure, List<AppNotification>>> getNotifications(
    String userId,
    String direction,
    String? sinceTimestamp,
    int limit,
  ) async {
    return await repository!.getNotifications(
      userId,
      direction,
      sinceTimestamp,
      limit,
    );
  }
}
