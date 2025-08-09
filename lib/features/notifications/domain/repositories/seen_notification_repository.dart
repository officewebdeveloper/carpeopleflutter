import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

abstract class SeenNotificationRepository {
  Future<Either<Failure, String>> setSeenNotification(String? notificationId);
}
