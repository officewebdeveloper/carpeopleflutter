import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/app_notification.dart';
import '../../domain/repositories/notifications_repository.dart';
import '../datasources/notifications_remote_datasource.dart';

@LazySingleton(as: NotificationRepository)
class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationsRemoteDatasource? datasource;

  NotificationRepositoryImpl({
    required this.datasource,
  });
  @override
  Future<Either<Failure, List<AppNotification>>> getNotifications(
    String userId,
    String direction,
    String? sinceTimestamp,
    int limit,
  ) async =>
      await http.repositoryHandler<List<AppNotification>>(
        result: () async => await datasource!.getNotifications(
          userId,
          direction,
          sinceTimestamp,
          limit,
        ),
      );
}
