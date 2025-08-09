import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/seen_notification_repository.dart';

@injectable
class SeenNotificationById {
  final SeenNotificationRepository? repository;

  SeenNotificationById(this.repository);
  Future<Either<Failure, String>> setSeenNotification(
      String? notificationId) async {
    return await repository!.setSeenNotification(notificationId);
  }
}
